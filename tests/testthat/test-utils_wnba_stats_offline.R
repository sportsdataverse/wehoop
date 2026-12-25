# Offline tests for the pure helpers in R/utils_wnba_stats.R. Nothing here reaches
# stats.wnba.com: the one request is answered by a mocked httr2 response.

test_that("endpoint builders and header sets", {
  skip_on_cran()
  expect_equal(wnba_endpoint("leaguegamelog"), "https://stats.wnba.com/stats/leaguegamelog")
  expect_equal(wnba_live_endpoint("playbyplay/playbyplay_1.json"),
               "https://cdn.wnba.com/static/json/liveData/playbyplay/playbyplay_1.json")
  h <- wnba_headers_params(origin = "https://example.com")
  expect_equal(h[["Origin"]], "https://example.com")
  expect_equal(.wnba_cdn_headers()[["Origin"]], "https://www.wnba.com")
  expect_true("User-Agent" %in% names(.ncaa_headers("https://example.com")))
})

test_that("pad_id zero-pads to 10 digits", {
  skip_on_cran()
  expect_equal(pad_id(22200034), "0022200034")
  expect_equal(pad_id(1022200034), "1022200034")
})

test_that("wnba_stats_map_result_sets reads both resultSets and resultSet", {
  skip_on_cran()
  rs <- list(name = c("A", "B"),
             headers = list(c("x", "y"), "z"),
             rowSet = list(matrix(c("1", "2", "3", "4"), 2), matrix("5", 1)))
  out <- wnba_stats_map_result_sets(list(resultSets = rs))
  expect_named(out, c("A", "B"))
  expect_equal(colnames(out$A), c("x", "y"))
  expect_equal(nrow(out$A), 2)
  out2 <- wnba_stats_map_result_sets(list(resultSet = rs))
  expect_equal(out2$B$z, "5")
})

test_that("wnba_stats_map_result_sets keeps a headers-only set's columns", {
  skip_on_cran()
  resp <- jsonlite::fromJSON('{"resultSet": {"name": "A", "headers": ["x", "y"], "rowSet": []}}')
  out <- wnba_stats_map_result_sets(resp)
  expect_named(out, "A")
  expect_equal(colnames(out$A), c("x", "y"))
  expect_equal(nrow(out$A), 0L)
  expect_type(out$A$x, "character")
  expect_equal(wnba_stats_map_result_sets(jsonlite::fromJSON("{}")), list())
})

test_that("wnba_stats_map_result_sets renames STATS_VALUE only when STAT_VALUE is absent", {
  skip_on_cran()
  resp <- jsonlite::fromJSON(paste0(
    '{"resultSets": [',
    '{"name": "A", "headers": ["STAT", "STAT_VALUE", "STATS_VALUE"], "rowSet": [["PTS", 30, 31]]},',
    '{"name": "B", "headers": ["STATS_VALUE"], "rowSet": []}]}'
  ))
  out <- wnba_stats_map_result_sets(resp)
  expect_equal(colnames(out$A), c("STAT", "STAT_VALUE", "STATS_VALUE"))
  expect_equal(out$A$STATS_VALUE, "31")
  expect_equal(colnames(out$B), "STAT_VALUE")
})

test_that("resultSet wrappers keep the columns of a headers-only set", {
  skip_on_cran()
  httr2::local_mocked_responses(function(req) {
    httr2::response(status_code = 200L, headers = list(`Content-Type` = "application/json"),
                    body = charToRaw('{"resultSet":{"name":"A","headers":["X","Y"],"rowSet":[]}}'))
  })
  want <- list(A = dplyr::tibble(X = character(), Y = character()))
  expect_identical(wnba_leagueleaders(season = "2024"), want)
  expect_identical(wnba_playerestimatedmetrics(season = "2024"), want)
  expect_identical(wnba_teamestimatedmetrics(season = "2024"), want)
})

test_that("wnba_playerprofilev2 parses the retired-player layout (captured 2026-11-30)", {
  skip_on_cran()
  # SeasonHighs, CareerHighs (first 2 rows) and NextGame from
  # playerprofilev2?LeagueID=10&PerMode=Totals&PlayerID=203400. SeasonHighs comes
  # in the older layout (no GAME_ID, STATS_VALUE) and NextGame has no rows.
  body <- readBin(testthat::test_path("fixtures", "wnba_stats", "playerprofilev2_203400.json"),
                  "raw", n = 1e5)
  httr2::local_mocked_responses(function(req) {
    httr2::response(status_code = 200L, headers = list(`Content-Type` = "application/json"),
                    body = body)
  })
  x <- wnba_playerprofilev2(player_id = "203400")
  expect_named(x, c("SeasonHighs", "CareerHighs", "NextGame"))
  expect_true("STAT_VALUE" %in% colnames(x$SeasonHighs))
  expect_false("STATS_VALUE" %in% colnames(x$SeasonHighs))
  expect_equal(colnames(x$CareerHighs)[9], "STAT_VALUE")
  expect_equal(x$CareerHighs$STAT_VALUE, c("26", "7"))
  expect_equal(nrow(x$NextGame), 0L)
  expect_equal(colnames(x$NextGame), c(
    "GAME_ID", "GAME_DATE", "GAME_TIME", "LOCATION", "PLAYER_TEAM_ID",
    "PLAYER_TEAM_CITY", "PLAYER_TEAM_NICKNAME", "PLAYER_TEAM_ABBREVIATION",
    "VS_TEAM_ID", "VS_TEAM_CITY", "VS_TEAM_NICKNAME", "VS_TEAM_ABBREVIATION"
  ))
})

test_that("request_with_proxy and .wnba_headers send the stats headers and parse JSON", {
  skip_on_cran()
  seen <- NULL
  httr2::local_mocked_responses(function(req) {
    seen <<- req
    httr2::response(status_code = 200L, headers = list(`Content-Type` = "application/json"),
                    body = charToRaw('{"resultSets": []}'))
  })
  out <- request_with_proxy("https://stats.wnba.com/stats/x", params = list(a = 1))
  expect_true("resultSets" %in% names(out))
  expect_equal(seen$headers$`x-nba-stats-token`, "true")
  out <- .wnba_headers("https://stats.wnba.com/stats/y")
  expect_true("resultSets" %in% names(out))
})

test_that("wnba_data_pbp is defunct", {
  skip_on_cran()
  expect_error(wnba_data_pbp(), "wnba_pbp")
})

# The shot-location endpoints ship two header rows (zone, then stat). The player
# set has six identity columns and the team set two, so the names must follow the
# header's own length: a fixed length gave an empty team set a column the API never
# sends. The headers are a saved response's; only its rows are removed.
test_that("shot-location wrappers give an empty set the columns of a filled one", {
  skip_on_cran()
  skip_if_no_fixtures("wnba_stats_http")
  index <- http_fixture_index("wnba_stats_http")
  replay <- function(endpoint, empty, call) {
    entry <- index[[grep(paste0("/", endpoint, "?"), names(index), fixed = TRUE)[1]]]
    file <- test_path("fixtures", "wnba_stats_http", entry$file)
    body <- jsonlite::parse_json(rawToChar(memDecompress(readBin(file, "raw", file.size(file)), "gzip")))
    if (empty) body$resultSets$rowSet <- list()
    body <- charToRaw(as.character(jsonlite::toJSON(body, auto_unbox = TRUE, null = "null")))
    httr2::local_mocked_responses(function(req) {
      httr2::response(status_code = 200L, url = req$url,
                      headers = list(`Content-Type` = "application/json"), body = body)
    })
    call()$ShotLocations
  }
  wrappers <- list(
    leaguedashplayershotlocations = wnba_leaguedashplayershotlocations,
    leaguedashteamshotlocations = wnba_leaguedashteamshotlocations
  )
  n_id <- c(leaguedashplayershotlocations = 6L, leaguedashteamshotlocations = 2L)
  for (endpoint in names(wrappers)) {
    call <- function() wrappers[[endpoint]](season = "2023")
    filled <- replay(endpoint, empty = FALSE, call)
    empty <- replay(endpoint, empty = TRUE, call)
    expect_gt(nrow(filled), 0)
    expect_equal(nrow(empty), 0)
    expect_identical(names(empty), names(filled))
    # every column after the ids is a zone's FGM, FGA and FG_PCT
    expect_match(names(filled)[-seq_len(n_id[[endpoint]])], "_(FGM|FGA|FG_PCT)$")
  }
})
