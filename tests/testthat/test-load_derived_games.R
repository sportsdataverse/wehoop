# The basketball tables sportsdataverse-data builds itself (data-raw/basketball_derived) and the
# lineup tables of wehoop-wnba-stats-data (wnba_game_*). Every fixture is three rows of a
# season-2026 file (fixtures/derived/README.md).

.games <- list(
  load_wnba_official_seasons = "espn_wnba_official_seasons/official_seasons_%d.rds",
  load_wnba_game_team_splits = "espn_wnba_game_team_splits/game_team_splits_%d.rds",
  load_wnba_game_player_splits = "espn_wnba_game_player_splits/game_player_splits_%d.rds",
  load_wnba_shot_lineups = "wnba_shot_lineups/shot_lineups_%d.rds",
  load_wnba_game_on_off = "wnba_game_on_off/wnba_game_on_off_%d.rds",
  load_wnba_game_stints = "wnba_game_stints/wnba_game_stints_%d.rds",
  load_wnba_game_units = "wnba_game_units/wnba_game_units_%d.rds",
  load_wbb_official_seasons = "espn_womens_college_basketball_official_seasons/official_seasons_%d.rds",
  load_wbb_game_team_splits = "espn_womens_college_basketball_game_team_splits/game_team_splits_%d.rds",
  load_wbb_game_player_splits = "espn_womens_college_basketball_game_player_splits/game_player_splits_%d.rds"
)
.games_released <- function(fn) {
  readRDS(test_path("fixtures", "derived", paste0(dirname(.games[[fn]]), ".rds")))
}
.games_floor <- c(
  load_wnba_official_seasons = 2013,
  load_wnba_game_team_splits = 2007,
  load_wnba_game_player_splits = 2007,
  load_wnba_shot_lineups = 1997,
  load_wnba_game_on_off = 1997,
  load_wnba_game_stints = 1997,
  load_wnba_game_units = 1997,
  load_wbb_official_seasons = 2020,
  load_wbb_game_team_splits = 2012,
  load_wbb_game_player_splits = 2012
)

test_that("each loader reads its asset with its columns and types", {
  for (fn in names(.games)) {
    released <- .games_released(fn)
    urls <- character()
    local_mocked_bindings(
      rds_from_url = function(url) {
        urls <<- c(urls, url)
        data.table::as.data.table(released)
      },
      .release_asset_exists = function(url) TRUE
    )
    out <- getFromNamespace(fn, "wehoop")(2026)
    expect_s3_class(out, "wehoop_data")
    expect_identical(sub(".*/download/", "", urls), sprintf(.games[[fn]], 2026), info = fn)
    expect_identical(nrow(out), 3L, info = fn)
    expect_identical(lapply(out, identity), lapply(released, identity), info = fn)
  }
})

test_that("only published seasons are accepted", {
  local_mocked_bindings(
    rds_from_url = function(url) stop("no download expected"),
    .release_asset_exists = function(url) TRUE
  )
  for (fn in names(.games_floor)) {
    floor <- .games_floor[[fn]]
    expect_error(getFromNamespace(fn, "wehoop")(floor - 1),
                 paste0("Published seasons: ", floor), info = fn)
  }
  expect_error(load_wbb_game_team_splits(2015), "You requested: 2015")
  expect_error(load_wbb_game_player_splits(2015), "You requested: 2015")
})
