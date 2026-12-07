test_that("WNBA Gravity Leaders", {
  skip_wnba_stats_test()

  x <- wnba_gravityleaders(season = 2025)

  if (length(x) == 0 || is.null(x[[1]]) || !is.data.frame(x[[1]]) || nrow(x[[1]]) == 0) {
    fail("No rows returned from endpoint at test time")
    return(invisible(NULL))
  }

  cols_x1 <- c(
    "playerid", "firstname", "lastname", "teamid", "teamabbreviation",
    "frames", "gravityscore", "avggravityscore",
    "onballperimetergravityscore", "offballperimetergravityscore",
    "onballinteriorgravityscore", "offballinteriorgravityscore",
    "gamesplayed", "minutes", "pts", "reb", "ast"
  )

  expect_named(x, "GravityLeaders")
  expect_in(sort(cols_x1), sort(colnames(x[[1]])))
  expect_s3_class(x[[1]], "data.frame")
  expect_type(x[[1]]$playerid, "character")

  Sys.sleep(3)

  y <- wnba_gravityleaders(season = 2025, team_id = x[[1]]$teamid[[1]])
  expect_true(nrow(y[[1]]) > 0)
  expect_true(all(y[[1]]$teamid == x[[1]]$teamid[[1]]))

  Sys.sleep(3)
})

test_that("wnba_gravityleaders parses the leaders array; TeamID only when given", {
  skip_on_cran()
  seen <- character()
  httr2::local_mocked_responses(function(req) {
    seen <<- c(seen, req$url)
    httr2::response(
      status_code = 200L, headers = list(`Content-Type` = "application/json"),
      body = charToRaw(paste0(
        '{"params":{"leagueId":"10"},"leaders":[',
        '{"PLAYERID":1,"TEAMID":1611661321,"GRAVITYSCORE":13.4,"GAMESPLAYED":36}]}'
      )))
  })
  x <- wnba_gravityleaders(season = 2025)
  expect_named(x, "GravityLeaders")
  expect_equal(colnames(x$GravityLeaders),
               c("playerid", "teamid", "gravityscore", "gamesplayed"))
  expect_equal(x$GravityLeaders$teamid, "1611661321")
  wnba_gravityleaders(season = 2025, team_id = "1611661321")
  expect_false(grepl("TeamID", seen[[1]]))
  expect_match(seen[[2]], "TeamID=1611661321")
})

test_that("wnba_gravityleaders returns an empty tibble when there are no rows", {
  skip_on_cran()
  httr2::local_mocked_responses(function(req) {
    httr2::response(status_code = 200L, headers = list(`Content-Type` = "application/json"),
                    body = charToRaw('{"params":{},"leaders":[]}'))
  })
  expect_identical(wnba_gravityleaders(season = 2025),
                   list(GravityLeaders = dplyr::tibble()))
})
