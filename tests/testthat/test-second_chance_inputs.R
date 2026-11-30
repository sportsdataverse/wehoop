### Input checks of the second-chance functions (no fixtures, no network).

test_that("a play frame without a column the count reads is refused, naming the column", {
  pbp <- data.frame(game_id = 1L, game_play_number = 1L)
  expect_error(wnba_second_chance_plays(pbp), "period_number")
  expect_error(wbb_team_second_chance_box(pbp), "start_quarter_seconds_remaining or start_period_seconds_remaining")
  expect_error(wnba_player_second_chance_box(pbp), "athlete_id_1")
  expect_error(wnba_team_second_chance_season(data.frame(season = 2024L)), "sc_poss")
  expect_error(wbb_player_second_chance_season(data.frame(season = 2024L)), "athlete_id")
})

test_that("a player box without its id columns is refused", {
  pbp <- data.frame(
    game_id = 1L, game_play_number = 1L, period_number = 1L, start_quarter_seconds_remaining = 600,
    team_id = 1L, type_text = "Jump Shot", text = "A makes a jumper", shooting_play = TRUE,
    scoring_play = TRUE, home_score = 2L, away_score = 0L, home_team_id = 1L, away_team_id = 2L,
    athlete_id_1 = 10L, athlete_id_2 = NA_integer_
  )
  expect_error(wnba_player_second_chance_box(pbp, data.frame(game_id = 1L)), "athlete_id")
  # one made shot names the offense, but no rebound opens a window: zeros, both sides
  team <- wnba_team_second_chance_box(pbp)
  expect_identical(team$team_id, c(1L, 2L))
  expect_identical(team$sc_poss, c(0L, 0L))
  expect_identical(team$sc_pts, c(0L, 0L))
  expect_identical(nrow(wnba_player_second_chance_box(pbp)), 0L)
})
