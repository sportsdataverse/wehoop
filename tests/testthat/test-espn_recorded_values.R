# Values, not only shapes: the ESPN parsers against what the recorded payloads say
# (fixtures/http). Each of these came back as rows of NA until 3.1.0.

recorded_json <- function(url) {
  hit <- http_fixture_index("http")[[url]]
  path <- testthat::test_path("fixtures", "http", hit$file)
  jsonlite::fromJSON(rawToChar(memDecompress(readBin(path, "raw", file.size(path)), "gzip")), simplifyVector = FALSE)
}

test_that("espn_wnba_injuries() has a row per injured player", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_injuries(season = 2020))
  raw <- recorded_json("https://site.api.espn.com/apis/site/v2/sports/basketball/wnba/injuries")
  players <- unlist(lapply(raw$injuries, function(team) lapply(team$injuries, function(i) c(team$id, i$athlete$displayName))),
                    recursive = FALSE)
  expect_identical(x$team_id, vapply(players, `[[`, "", 1L))
  expect_identical(x$athlete_name, vapply(players, `[[`, "", 2L))
  expect_false(anyNA(x[c("athlete_id", "status", "date", "type")]))
  expect_true(all(grepl("^[0-9]+$", x$athlete_id)))
  # the feed is today's report, so it is labelled with its own season, not the one asked for
  expect_identical(unique(x$season), as.integer(raw$season$year))
})

test_that("espn_wnba_team_schedule() reads the opponent, the site and the score", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_team_schedule(team_id = "17", season = 2025))
  # LV @ NY, 2025-05-17: Liberty 92, Aces 78
  expect_identical(c(x$opponent_abbrev[1], x$opponent_id[1]), c("NY", "9"))
  expect_identical(c(x$home_away[1], x$team_score[1], x$opponent_score[1]), c("away", "78", "92"))
  expect_false(x$winner[1])
  expect_identical(c(x$season_type[1], x$season[1]), c(2L, 2025L))
  expect_identical(x$broadcast[1], "ABC, ESPN+, Disney+, WNBA League Pass")
  # WSH @ LV: a home win
  expect_identical(c(x$home_away[3], x$team_score[3], x$opponent_score[3]), c("home", "75", "72"))
  expect_true(x$winner[3])
})

test_that("ids are read from ESPN's links when a list holds links only", {
  skip_on_cran()
  local_http_fixtures()
  expect_identical(suppressMessages(espn_wnba_seasons())$season[1:2], c(2027L, 2026L))
  expect_false(anyNA(suppressMessages(espn_wnba_venues())$venue_id))
  expect_false(anyNA(suppressMessages(espn_wnba_coaches(season = 2025))$coach_id))
  awards <- suppressMessages(espn_wnba_player_awards(athlete_id = "3149391"))
  expect_identical(c(awards$season[1], awards$award_id[1]), c("2026", "237"))
  prob <- suppressMessages(espn_wnba_game_probabilities(event_id = "401736171", limit = 50))
  expect_identical(prob$play_id[1], "4017361714")
  expect_identical(.espn_ref_id(NULL, "venues"), NA_character_)
})

test_that("espn_wnba_game_odds() reads each side's money line, opening and closing", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_game_odds(event_id = "401736171"))
  expect_identical(c(x$home_money_line, x$away_money_line), c(-500L, 550L, 360L, -1400L))
  expect_identical(c(x$home_team_odds_open, x$away_team_odds_open), c(-700, -700, 450, 450))
  # the live line has no close
  expect_identical(c(x$home_team_odds_close, x$away_team_odds_close), c(-500, NA, 360, NA))
})

test_that("espn_wnba_player_overview() finds the next game", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_player_overview(athlete_id = "3149391", season = 2024))$NextGame
  expect_identical(x$name, "Golden State Valkyries at Las Vegas Aces")
})
