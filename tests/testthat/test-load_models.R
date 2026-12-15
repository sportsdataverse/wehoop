test_that("load_wnba_player_impact returns a wehoop_data tibble for the most recent season", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()

  df <- load_wnba_player_impact(seasons = most_recent_wnba_stats_season())

  if (length(df) == 0 || nrow(df) == 0) {
    skip("No rows returned at test time -- release may not exist yet")
  }

  expect_s3_class(df, "wehoop_data")
  expect_in(sort(c("player_id", "player_name", "season", "rapm", "bpm", "war")), sort(colnames(df)))
})

test_that("load_wbb_player_value returns a wehoop_data tibble for the most recent season", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()

  df <- load_wbb_player_value(seasons = most_recent_wbb_season())

  if (length(df) == 0 || nrow(df) == 0) {
    skip("No rows returned at test time -- release may not exist yet")
  }

  expect_s3_class(df, "wehoop_data")
  expect_in(sort(c("player_id", "player", "season", "team_id", "box_bpm")), sort(colnames(df)))
})

test_that("load_wbb_ratings returns a wehoop_data tibble for the most recent season", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()

  df <- load_wbb_ratings(seasons = most_recent_wbb_season())

  if (length(df) == 0 || nrow(df) == 0) {
    skip("No rows returned at test time -- release may not exist yet")
  }

  expect_s3_class(df, "wehoop_data")
  expect_in(sort(c("team_id", "season", "adj_o", "adj_d", "adj_em", "rank")), sort(colnames(df)))
})

test_that("load_wnba_player_impact accepts a multi-season vector", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()

  season <- most_recent_wnba_stats_season()
  df <- load_wnba_player_impact(seasons = c(season - 1, season))

  if (length(df) == 0 || nrow(df) == 0) {
    skip("No rows returned at test time -- release may not exist yet")
  }

  expect_s3_class(df, "wehoop_data")
  expect_gte(length(unique(df$season)), 2)
})

test_that("load_wbb_ratings accepts a multi-season vector", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()

  season <- most_recent_wbb_season()
  df <- load_wbb_ratings(seasons = c(season - 1, season))

  if (length(df) == 0 || nrow(df) == 0) {
    skip("No rows returned at test time -- release may not exist yet")
  }

  expect_s3_class(df, "wehoop_data")
  expect_gte(length(unique(df$season)), 2)
})

model_release_base <- "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/"

test_that("the WNBA model loaders read their release assets (offline)", {
  urls <- character()
  local_mocked_bindings(
    rds_from_url = function(url) {
      urls <<- c(urls, url)
      data.table::data.table(season = 2026L)
    },
    .release_asset_exists = function(url) TRUE
  )
  for (f in list(load_wnba_current_impact, load_wnba_shot_value_players,
                 load_wnba_shot_value_teams, load_wnba_playtype_impact)) {
    expect_s3_class(f(seasons = 2026), "wehoop_data")
  }
  expect_equal(urls, paste0(model_release_base, c(
    "wnba_current_impact/wnba_current_impact_2026.rds",
    "wnba_shot_value/wnba_shot_value_players_2026.rds",
    "wnba_shot_value/wnba_shot_value_teams_2026.rds",
    "wnba_playtype_impact/wnba_playtype_impact_matchup_drapm_2026.rds"
  )))
})

test_that("the WNBA model loaders refuse seasons before their first release (offline)", {
  local_mocked_bindings(
    rds_from_url = function(url) stop("no download expected"),
    .release_asset_exists = function(url) TRUE
  )
  expect_error(load_wnba_current_impact(seasons = 2006), "Published seasons: 2007")
  expect_error(load_wnba_shot_value_players(seasons = 1996), "Published seasons: 1997")
  expect_error(load_wnba_shot_value_teams(seasons = 1996), "Published seasons: 1997")
  expect_error(load_wnba_playtype_impact(seasons = 2022), "Published seasons: 2023")
})

test_that("the WNBA model loaders fall back to the newest published season by default (offline)", {
  newest <- most_recent_wnba_stats_season()
  urls <- character()
  local_mocked_bindings(
    rds_from_url = function(url) {
      urls <<- c(urls, url)
      data.table::data.table(season = as.integer(newest - 1))
    },
    .release_asset_exists = function(url) !grepl(paste0("_", newest, "\\.rds$"), url)
  )
  for (f in list(load_wnba_current_impact, load_wnba_shot_value_players,
                 load_wnba_shot_value_teams, load_wnba_playtype_impact)) {
    expect_message(f(), paste0(newest, " is not published yet; loading ", newest - 1))
  }
  expect_true(all(grepl(paste0("_", newest - 1, "\\.rds$"), urls)))
  expect_length(urls, 4)
})

test_that("the WNBA model loaders return integer ids (offline)", {
  local_mocked_bindings(
    rds_from_url = function(url) data.table::data.table(season = 2026L, player_id = 1628932, team_id = "1611661321"),
    .release_asset_exists = function(url) TRUE
  )
  expect_identical(load_wnba_current_impact(seasons = 2026)$player_id, 1628932L)
  expect_identical(load_wnba_shot_value_players(seasons = 2026)$player_id, 1628932L)
  expect_identical(load_wnba_shot_value_teams(seasons = 2026)$team_id, 1611661321L)
  expect_identical(load_wnba_playtype_impact(seasons = 2026)$player_id, 1628932L)
})

test_that("the WNBA model loaders match sportsdataverse-py (2026 and the first season)", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()

  # Rows per season, columns and classes as sportsdataverse-py's loaders
  # returned them (Int64 -> integer, Float64 -> numeric, String -> character).
  ci <- c(player_id = "integer", as_of = "Date", season = "integer",
          o_current_impact = "numeric", d_current_impact = "numeric", current_impact = "numeric",
          o_prior = "numeric", d_prior = "numeric", off_poss = "integer", def_poss = "integer",
          last_game_date = "Date", o_prior_weight = "numeric", d_prior_weight = "numeric",
          prior_weight = "numeric", o_current_impact_sd = "numeric",
          d_current_impact_sd = "numeric", current_impact_sd = "numeric")
  svp <- c(season = "integer", player_id = "integer", fga = "integer", fgm = "integer",
           points = "numeric", xpoints = "numeric", exp_makes = "numeric",
           points_above_expected = "numeric", raw_above_pct = "numeric", talent_pct = "numeric",
           xev_per_shot = "numeric", league_xev_per_shot = "numeric", selection_quality = "numeric")
  svt <- c(season = "integer", team_id = "integer", team_tricode = "character", fga = "integer",
           fgm = "integer", points = "numeric", xpoints = "numeric",
           points_above_expected = "numeric", fg_pct = "numeric", xev_per_shot = "numeric",
           pps = "numeric")
  pti <- c(season = "integer", player_id = "integer", player_name = "character",
           matchup_drapm = "numeric", matchup_poss = "numeric")
  checks <- list(
    # 2026 (published 2026-12-14) may be republished, so allow 10%; the first
    # seasons are exact.
    list(f = load_wnba_current_impact, season = 2026, n = 5069, tol = TRUE, cols = ci),
    list(f = load_wnba_current_impact, season = 2007, n = 2993, cols = ci),
    list(f = load_wnba_shot_value_players, season = 2026, n = 238, tol = TRUE, cols = svp),
    list(f = load_wnba_shot_value_players, season = 1997, n = 95, cols = svp),
    list(f = load_wnba_shot_value_teams, season = 2026, n = 15, tol = TRUE, cols = svt),
    list(f = load_wnba_shot_value_teams, season = 1997, n = 8, cols = svt),
    list(f = load_wnba_playtype_impact, season = 2026, n = 155, tol = TRUE, cols = pti),
    list(f = load_wnba_playtype_impact, season = 2023, n = 115, cols = pti)
  )
  for (ck in checks) {
    df <- ck$f(seasons = ck$season)
    expect_s3_class(df, "wehoop_data")
    if (isTRUE(ck$tol)) {
      expect_gte(nrow(df), floor(0.9 * ck$n))
      expect_lte(nrow(df), ceiling(1.1 * ck$n))
    } else {
      expect_equal(nrow(df), ck$n)
    }
    expect_equal(ncol(df), length(ck$cols))
    expect_identical(names(df), names(ck$cols))
    expect_identical(vapply(df, function(x) class(x)[1], ""), ck$cols)
    expect_true(all(df$season == ck$season))
  }
})
