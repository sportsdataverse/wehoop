# The clock columns of `wnba_pbp(version = "v2")` on real saved rows (game
# 1022600128). Offline: see fixtures/wnba_stats_http/README.md.

test_that("the v2 clock columns count down with the game clock", {
  local_http_fixtures(dir = "wnba_stats_http")
  x <- suppressMessages(wnba_pbp(game_id = "1022600128", version = "v2", on_court = FALSE))
  x <- as.data.frame(x)
  expect_gt(nrow(x), 0)

  clock <- strsplit(as.character(x$time_quarter), ":", fixed = TRUE)
  left <- vapply(clock, function(p) as.numeric(p[1]) + as.numeric(p[2]) / 60, numeric(1))
  period <- as.numeric(x$period)
  expect_true(all(period == 1))
  expect_equal(x$minute_game, round(10 - left, 2))
  expect_equal(x$time_remaining, round(30 + left, 2))
  expect_equal(range(x$time_remaining + x$minute_game), c(40, 40))
  # 9:44 left in the first quarter
  row <- which(x$time_quarter == "9:44")[1]
  expect_equal(x$time_remaining[row], 39.73)
  expect_equal(x$minute_game[row], 0.27)
})
