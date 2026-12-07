test_that("WNBA Shot Quality Leaders", {
  skip_wnba_stats_test()

  x <- wnba_shotqualityleaders(season = 2025)

  if (length(x) == 0 || is.null(x[[1]]) || !is.data.frame(x[[1]]) || nrow(x[[1]]) == 0) {
    fail("No rows returned from endpoint at test time")
    return(invisible(NULL))
  }

  cols_x1 <- c(
    "playerid", "playername", "teamid", "teamabbreviation",
    "avgshotquality", "avgmadeshotquality", "avgmissedshotquality",
    "avgshotquality2pt", "avgshotquality3pt", "fgm", "fga", "fgpct",
    "fgpctaboveexpected", "fg3pct", "fg3pctaboveexpected",
    "avgdefenderpressurescore", "avgshotquality_rank"
  )

  expect_named(x, "ShotQualityLeaders")
  expect_in(sort(cols_x1), sort(colnames(x[[1]])))
  expect_s3_class(x[[1]], "data.frame")
  expect_type(x[[1]]$playerid, "character")

  Sys.sleep(3)

  y <- wnba_shotqualityleaders(season = 2025, team_id = x[[1]]$teamid[[1]])
  expect_true(nrow(y[[1]]) > 0)
  expect_true(all(y[[1]]$teamid == x[[1]]$teamid[[1]]))

  Sys.sleep(3)
})

test_that("wnba_shotqualityleaders parses the shots array and sends TeamID", {
  skip_on_cran()
  seen <- NULL
  httr2::local_mocked_responses(function(req) {
    seen <<- req$url
    httr2::response(
      status_code = 200L, headers = list(`Content-Type` = "application/json"),
      body = charToRaw(paste0(
        '{"params":{"leagueId":"10"},"shots":[',
        '{"PLAYERID":1,"PLAYERNAME":"A","AVGSHOTQUALITY":0.44,"FG2M_RANK":12},',
        '{"PLAYERID":2,"PLAYERNAME":"B","AVGSHOTQUALITY":0.43,"FG2M_RANK":2}]}'
      )))
  })
  x <- wnba_shotqualityleaders(season = 2025)
  expect_named(x, "ShotQualityLeaders")
  expect_equal(colnames(x$ShotQualityLeaders),
               c("playerid", "playername", "avgshotquality", "fg2m_rank"))
  expect_equal(x$ShotQualityLeaders$avgshotquality, c("0.44", "0.43"))
  expect_match(seen, "shotqualityleaders?", fixed = TRUE)
  expect_match(seen, "TeamID=0")
  expect_match(seen, "Season=2025")
})

test_that("wnba_shotqualityleaders returns an empty tibble when there are no rows", {
  skip_on_cran()
  httr2::local_mocked_responses(function(req) {
    httr2::response(status_code = 200L, headers = list(`Content-Type` = "application/json"),
                    body = charToRaw('{"params":{},"shots":[]}'))
  })
  expect_identical(wnba_shotqualityleaders(season = 2025),
                   list(ShotQualityLeaders = dplyr::tibble()))
})
