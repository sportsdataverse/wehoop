base <- "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/"

test_that("the new WNBA Stats loaders read their release assets (offline)", {
  urls <- character()
  local_mocked_bindings(
    rds_from_url = function(url) {
      urls <<- c(urls, url)
      data.table::data.table(season = 2026L)
    },
    .release_asset_exists = function(url) TRUE
  )
  for (f in list(load_wnba_stats_game_lineups, load_wnba_stats_metric_curves,
                 load_wnba_stats_rolling_windows, load_wnba_stats_player_boxscores,
                 load_wnba_stats_team_boxscores, load_wnba_stats_team_strength)) {
    expect_s3_class(f(seasons = 2026), "wehoop_data")
  }
  expect_equal(urls, paste0(base, c(
    "wnba_stats_game_lineups/wnba_lineups_2026.rds",
    "wnba_stats_metric_curves/metric_curves_2026.rds",
    "wnba_stats_rolling_windows/rolling_windows_2026.rds",
    "wnba_stats_player_boxscores/player_boxscores_2026.rds",
    "wnba_stats_team_boxscores/team_boxscores_2026.rds",
    "wnba_stats_team_strength/team_strength_2026.rds"
  )))
})

test_that("metric curves and rolling windows return integer WNBA Stats ids (offline)", {
  # The release files publish entity_id / team_id as character; the 2024
  # mock file has no team_id, so rbindlist() fills it with integer NA.
  local_mocked_bindings(
    rds_from_url = function(url) {
      if (grepl("2024", url)) {
        return(data.table::data.table(season = 2024L, entity_id = "1628932"))
      }
      data.table::data.table(
        season = 2025L, entity_id = c(NA, "1627668"), team_id = c(NA, "1611661321")
      )
    },
    .release_asset_exists = function(url) TRUE
  )
  for (f in list(load_wnba_stats_metric_curves, load_wnba_stats_rolling_windows)) {
    out <- f(seasons = 2024:2025)
    expect_type(out$entity_id, "integer")
    expect_type(out$team_id, "integer")
    expect_equal(out$entity_id, c(1628932L, NA, 1627668L))
    expect_equal(out$team_id, c(NA, NA, 1611661321L))
  }
})

test_that("load_wnba_stats_team_strength() returns the released table, columns as documented", {
  # wnba_stats_team_strength/team_strength_2026.rds as released, read 2026-12-22.
  released <- readRDS(test_path("fixtures", "wnba_stats_team_strength", "team_strength_2026.rds"))
  local_mocked_bindings(
    rds_from_url = function(url) data.table::copy(released),
    .release_asset_exists = function(url) TRUE
  )
  out <- load_wnba_stats_team_strength(2026)
  expect_s3_class(out, "wehoop_data")
  expect_identical(lapply(out, identity), lapply(released, identity))
  expect_false(anyDuplicated(out$team_id) > 0)
  expect_equal(out$adj_net_rtg, out$adj_off_rtg - out$adj_def_rtg)
  best <- which.max(out$adj_net_rtg)
  expect_identical(out$adj_net_rtg_rank[best], 1)
})

test_that("load_wnba_stats_gravity() returns the released table (offline)", {
  released <- readRDS(test_path("fixtures", "derived", "wnba_stats_gravity.rds"))
  urls <- character()
  local_mocked_bindings(
    rds_from_url = function(url) {
      urls <<- c(urls, url)
      data.table::copy(data.table::as.data.table(released))
    },
    .release_asset_exists = function(url) TRUE
  )
  out <- load_wnba_stats_gravity(2026)
  expect_identical(urls, paste0(base, "wnba_stats_gravity/gravity_2026.rds"))
  expect_s3_class(out, "wehoop_data")
  expect_identical(lapply(out, identity), lapply(released, identity))
  expect_setequal(out$season_type, c("regular-season", "playoffs"))
  # The four situations' frames add up to the player's frames.
  parts <- rowSums(as.data.frame(out)[grep("ball_.*_frames$", names(out))])
  expect_equal(unname(parts), as.numeric(out$frames))
  expect_error(load_wnba_stats_gravity(seasons = 2024), "Published seasons: 2025")
})

test_that("the box score loaders refuse seasons before their 2026 floor (offline)", {
  local_mocked_bindings(
    rds_from_url = function(url) stop("no download expected"),
    .release_asset_exists = function(url) TRUE
  )
  expect_error(load_wnba_stats_player_boxscores(seasons = 2025), "Published seasons: 2026")
  expect_error(load_wnba_stats_team_boxscores(seasons = 2025), "Published seasons: 2026")
  expect_error(load_wnba_stats_game_lineups(seasons = 1996), "Published seasons: 1997")
  expect_error(load_wnba_stats_team_strength(seasons = 1996), "Published seasons: 1997")
})

test_that("load_wnba_stats_coaches skips the unpublished 2019 season (offline)", {
  urls <- character()
  local_mocked_bindings(rds_from_url = function(url) {
    urls <<- c(urls, url)
    data.table::data.table(season = 2018L)
  })
  expect_warning(out <- load_wnba_stats_coaches(seasons = 2018:2020), "2019")
  expect_s3_class(out, "wehoop_data")
  expect_false(any(grepl("coaches_2019", urls)))
  expect_length(urls, 2)

  urls <- character()
  expect_no_warning(load_wnba_stats_coaches(seasons = TRUE))
  expect_false(any(grepl("coaches_2019", urls)))

  urls <- character()
  expect_warning(out <- load_wnba_stats_coaches(seasons = 2019), "2019")
  expect_equal(nrow(out), 0)
  expect_length(urls, 0)
})

test_that("a loader left with no seasons builds no url and writes nothing (offline)", {
  urls <- character()
  local_mocked_bindings(
    rds_from_url = function(url) { urls <<- c(urls, url); data.table::data.table() },
    .release_asset_exists = function(url) FALSE,
    .loader_seasons = function(...) integer()
  )
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  on.exit(DBI::dbDisconnect(con), add = TRUE)

  expect_s3_class(load_wnba_stats_player_boxscores(seasons = TRUE), "wehoop_data")
  expect_null(load_wnba_stats_team_boxscores(seasons = TRUE, dbConnection = con, tablename = "tb"))
  expect_null(suppressWarnings(load_wnba_stats_coaches(seasons = 2019, dbConnection = con, tablename = "co")))
  expect_length(urls, 0)
  expect_false(any(c("tb", "co") %in% DBI::dbListTables(con)))
})

test_that("the new WNBA Stats loaders return the published tables", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()

  checks <- list(
    list(f = load_wnba_stats_game_lineups, cols = c("game_id", "action_number", "home_player_1", "away_player_5")),
    list(f = load_wnba_stats_metric_curves, cols = c("entity_type", "metric", "x_lo", "x_hi", "rate")),
    list(f = load_wnba_stats_rolling_windows, cols = c("entity_id", "metric", "window_n", "cur", "delta_prev")),
    list(f = load_wnba_stats_player_boxscores, cols = c("game_id", "team_id", "person_id", "points")),
    list(f = load_wnba_stats_team_boxscores, cols = c("game_id", "team_id", "points"))
  )
  for (ck in checks) {
    df <- ck$f(seasons = 2026)
    expect_s3_class(df, "wehoop_data")
    expect_gt(nrow(df), 0)
    expect_in(ck$cols, colnames(df))
  }
})
