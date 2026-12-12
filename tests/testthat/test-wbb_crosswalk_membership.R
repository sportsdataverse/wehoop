test_that("WBB Division I membership follows the season and counts distinct games", {
  # Shrink the 2025-26 / 2026-27 boundary to two core teams in each season.
  # The schedule stays the same in this fixture so it cannot supply the boundary.
  group_response <- function(url, params = list(), ...) {
    page <- if (grepl("[?&]page=2(&|$)", url) || identical(params$page, 2L)) 2L else 1L
    if (grepl("/groups/50/children", url, fixed = TRUE)) {
      id <- "20"
      count <- 1L
      resource <- "groups"
    } else if (grepl("/groups/50/teams", url, fixed = TRUE)) {
      season <- sub(".*/seasons/([0-9]+)/.*", "\\1", url)
      core <- switch(season, "2003" = c("2598", "328"), "2026" = c("2385", "2598"),
                     "2027" = c("2385", "2697"), stop("Unexpected season"))
      id <- core[page]
      count <- 2L
      resource <- "teams"
    } else {
      stop("Unexpected request: ", url)
    }
    ref <- paste0(sub("/types/2/groups/50/.*", "", url), "/", resource, "/", id, "?lang=en")
    payload <- list(count = count, pageIndex = page, pageCount = count,
                    items = list(list(`$ref` = ref)))
    httr2::response(200L, url = url, headers = list(`Content-Type` = "application/json"),
                    body = charToRaw(jsonlite::toJSON(payload, auto_unbox = TRUE)))
  }

  schools <- c("88" = "Southern Indiana", "9009" = "Nine Game College",
               "2385" = "Mercyhurst", "2598" = "Saint Francis", "2697" = "West Florida")
  # Integer ids, as load_wbb_schedule() returns them.
  side <- function(ids, conferences, prefix) {
    ids <- as.integer(ids)
    conferences <- as.integer(conferences)
    locations <- unname(schools[as.character(ids)])
    columns <- data.frame(id = ids, conference_id = conferences, location = locations,
                          name = "Mascots", display_name = paste(locations, "Mascots"),
                          short_display_name = locations, abbreviation = paste0("T", ids))
    names(columns) <- paste(prefix, names(columns), sep = "_")
    columns
  }
  # Southern Indiana has 5 home and 5 away games in conference 20.
  # Its opponent has only 9 qualifying games, even with a duplicate scoreboard row.
  home <- side(c(rep(c("88", "9009"), 5), "2385", "2697"), c(rep("20", 9), "99", NA, NA), "home")
  away <- side(c(rep(c("9009", "88"), 5), "2598", "2385"), c(rep("20", 10), NA, NA), "away")
  schedule <- data.frame(game_id = seq_len(12L), home, away)
  # A row with no game id would give Nine Game College a tenth game if counted.
  schedule <- rbind(schedule, schedule[1L, ], transform(schedule[1L, ], game_id = NA))

  local_mocked_bindings(
    .retry_request = group_response,
    load_wbb_schedule = function(seasons, ...) {
      games <- if (seasons == 2003L) schedule[11L, ] else schedule
      transform(games, season = seasons)
    },
    .espn_basketball_team_season_profile = function(league, team_id, season, ...) {
      expect_identical(team_id, "328")
      expect_identical(season, 2003L)
      data.frame(id = "328", abbreviation = "USU", display_name = "Utah State Aggies",
                 short_display_name = "Utah State", location = "Utah State", name = "Aggies")
    },
    # The reference alone lists Nine Game College in 2026, as it lists Dayton
    # in 2024, whose schedule rows carry no conference id. It leaves Southern
    # Indiana out of 2027, so only its ten games can admit it that season.
    .bb_conference_map = function(league, season) {
      ids <- switch(as.character(season), "2003" = character(), "2026" = c("88", "9009"), "2027" = "2385")
      data.frame(team_id = ids, conference_name = rep("Ohio Valley Conference", length(ids)))
    },
    .bb_torvik_teams = function(...) data.frame(team = character(), conf = character()),
    # Today's ESPN list renames Southern Indiana (with no mascot and a blank
    # short name, so the season's stay); Saint Francis is no longer on it.
    .bb_espn_current_teams = function(sport) {
      data.frame(team_id = "88", abbreviation = "USI", display_name = "Southern Indiana Screaming Eagles",
                 short_name = "", team = "Southern Indiana", mascot = NA_character_)
    }
  )
  before <- wbb_team_crosswalk(2026L, fox = data.frame())
  after <- wbb_team_crosswalk(2027L, fox = data.frame())
  expect_equal(sort(before$espn_team_id), c(88L, 2385L, 2598L, 9009L))
  expect_equal(sort(after$espn_team_id), c(88L, 2385L, 2697L))
  expect_equal(unique(before$season), 2026L)
  expect_equal(unique(after$season), 2027L)
  indiana <- before[before$espn_team_id == 88L, ]
  expect_equal(indiana$espn_location, "Southern Indiana")
  expect_equal(indiana$espn_display_name, "Southern Indiana Screaming Eagles")
  expect_equal(indiana$espn_mascot, "Mascots")
  expect_equal(indiana$espn_short_name, "Southern Indiana")
  expect_equal(before$espn_display_name[before$espn_team_id == 2598L], "Saint Francis Mascots")
  expect_equal(indiana$espn_conference, "Ohio Valley Conference")

  # Utah State is in ESPN's 2003 group but absent from the 2003 schedule.
  historical <- wbb_team_crosswalk(2003L, fox = data.frame())
  expect_equal(sort(historical$espn_team_id), c(328L, 2598L))
  expect_equal(historical$espn_display_name[historical$espn_team_id == 328L], "Utah State Aggies")

  # A season whose schedule is not published yet fails loudly.
  local_mocked_bindings(load_wbb_schedule = function(seasons, ...) schedule[0L, ])
  expect_error(wbb_team_crosswalk(2027L, fox = data.frame()),
               regexp = "empty WBB schedule", class = "crosswalk_source_error")
})
