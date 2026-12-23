# load_wnba_stats_shot_quality() (R/load_wnba_stats_extra.R) and
# load_wnba_team_power_index() (R/load_models.R). Offline tests mock the release
# readers onto fixtures/shot_quality_power_index (three real rows of each asset).
# The live test checks the shapes sportsdataverse-py's loaders returned on
# 2026-12-23. `types` has one letter per column: i integer, n numeric,
# c character, D Date, P POSIXct.
.sqpi <- list(
  load_wnba_stats_shot_quality = list(
    asset = "wnba_stats_shot_quality/shot_quality_2026.rds", first = 2025,
    rows = c("2025" = 100, "2026" = 103),
    cols = c(
      "season", "season_type", "player_id", "first_name", "last_name", "player_name",
      "jersey_num", "position", "team_id", "team_city", "team_name", "team_abbreviation",
      "avg_shot_quality", "avg_made_shot_quality", "avg_missed_shot_quality",
      "min_shot_quality_on_make", "avg_shot_quality_2pt", "avg_made_shot_quality_2pt",
      "avg_missed_shot_quality_2pt", "avg_shot_quality_3pt", "avg_made_shot_quality_3pt",
      "avg_missed_shot_quality_3pt", "fg2m", "fg2m_rank", "fg2a", "fg2a_rank", "fg3m",
      "fg3m_rank", "fg3a", "fg3a_rank", "fgm", "fgm_rank", "fga", "fga_rank", "fg_pct",
      "fg_pct_above_expected", "fg3_pct", "fg3_pct_above_expected",
      "avg_defensive_hand_height", "avg_defender_ball_distance", "avg_shooter_speed",
      "avg_rotation_degrees", "avg_defender_pressure_score", "avg_shot_quality_rank",
      "avg_made_shot_quality_rank", "avg_missed_shot_quality_rank",
      "min_shot_quality_on_make_rank", "avg_shot_quality_2pt_rank",
      "avg_made_shot_quality_2pt_rank", "avg_missed_shot_quality_2pt_rank",
      "avg_shot_quality_3pt_rank", "avg_made_shot_quality_3pt_rank",
      "avg_missed_shot_quality_3pt_rank", "fg_pct_rank", "fg_pct_above_expected_rank",
      "fg3_pct_rank", "fg3_pct_above_expected_rank", "avg_defensive_hand_height_rank",
      "avg_defender_ball_distance_rank", "avg_shooter_speed_rank",
      "avg_rotation_degrees_rank", "avg_defender_pressure_score_rank"
    ),
    types = "icicccccicccnnnnnnnnnniiiiiiiiiiiinnnnnnnnniiiiiiiiiiiiiiiiiii"
  ),
  load_wnba_team_power_index = list(
    asset = "espn_wnba_team_power_index/team_power_index_2026.parquet", first = 2023,
    rows = c("2023" = 12, "2024" = 12, "2025" = 13),
    cols = c(
      "as_of_date", "league", "season", "last_updated", "team_id", "team_uid",
      "team_abbreviation", "team_display_name", "team_short_display_name", "team_nickname",
      "bpi", "bpirank", "bpioffense", "bpidefense", "numwins", "numlosses",
      "numwins_projections", "numlosses_projections", "projectedw", "projectedl",
      "chancemakeplayoffs", "projdraftslot", "chancemakeplayoffs_playoffs",
      "chancemakesemifinals", "chancemakefinals", "chancechampion"
    ),
    types = "DciPicccccnnnnnnnnnnnnnnnn"
  )
)

.sqpi_schema <- function(out, fn) {
  key <- c(integer = "i", numeric = "n", character = "c", Date = "D", POSIXct = "P")
  expect_identical(names(out), .sqpi[[fn]]$cols, label = paste(fn, "columns"))
  types <- unname(key[vapply(out, function(x) class(x)[1], "")])
  expect_identical(paste(types, collapse = ""), .sqpi[[fn]]$types, label = paste(fn, "types"))
}

.sqpi_file <- function(url) test_path("fixtures", "shot_quality_power_index", basename(url))

# Serve the committed rows and record the urls asked for.
.sqpi_local <- function(env, .env = parent.frame()) {
  local_mocked_bindings(
    .release_asset_exists = function(url) TRUE,
    rds_from_url = function(url) {
      env$urls <- c(env$urls, url)
      data.table::setDT(readRDS(.sqpi_file(url)))
    },
    parquet_from_url = function(url) {
      env$urls <- c(env$urls, url)
      data.table::setDT(arrow::read_parquet(.sqpi_file(url)))
    },
    .env = .env
  )
}

test_that("both loaders read their release asset and return its columns and values (offline)", {
  skip_if_not_installed("arrow")
  env <- new.env()
  .sqpi_local(env)
  for (fn in names(.sqpi)) {
    env$urls <- NULL
    out <- getExportedValue("wehoop", fn)(seasons = 2026)
    expect_identical(sub(".*/releases/download/", "", env$urls), .sqpi[[fn]]$asset)
    expect_s3_class(out, "wehoop_data")
    expect_identical(nrow(out), 3L)
    .sqpi_schema(out, fn)
    file <- .sqpi_file(.sqpi[[fn]]$asset)
    raw <- as.data.frame(if (grepl("rds$", file)) readRDS(file) else arrow::read_parquet(file))
    for (k in names(out)) {
      expect_equal(as.character(out[[k]]), as.character(raw[[k]]), label = paste(fn, k))
    }
  }
})

test_that("power index seasons stack without a column changing type (offline)", {
  skip_if_not_installed("arrow")
  env <- new.env()
  .sqpi_local(env)
  out <- load_wnba_team_power_index(seasons = c(2023, 2026))
  expect_identical(out$season, rep(c(2023L, 2026L), each = 3))
  .sqpi_schema(out, "load_wnba_team_power_index")
})

test_that("the default asks for the latest season and TRUE for every one, once each (offline)", {
  years <- NULL
  read <- function(url) {
    years <<- c(years, as.integer(sub(".*_([0-9]{4})[.][a-z]+$", "\\1", url)))
    data.table::data.table(season = utils::tail(years, 1))
  }
  local_mocked_bindings(rds_from_url = read, parquet_from_url = read,
                        .release_asset_exists = function(url) TRUE)
  latest <- c(load_wnba_stats_shot_quality = most_recent_wnba_stats_season(),
              load_wnba_team_power_index = most_recent_wnba_season())
  for (fn in names(.sqpi)) {
    years <- NULL
    getExportedValue("wehoop", fn)()
    expect_equal(years, latest[[fn]], label = fn)
    years <- NULL
    getExportedValue("wehoop", fn)(seasons = TRUE)
    expect_equal(sort(years), .sqpi[[fn]]$first:latest[[fn]], label = fn)
  }
})

test_that("both loaders refuse seasons before their first release (offline)", {
  local_mocked_bindings(
    rds_from_url = function(url) stop("no download expected"),
    parquet_from_url = function(url) stop("no download expected"),
    .release_asset_exists = function(url) TRUE
  )
  for (fn in names(.sqpi)) {
    first <- .sqpi[[fn]]$first
    expect_error(getExportedValue("wehoop", fn)(seasons = first - 1), paste0("Published seasons: ", first))
  }
})

test_that("the live loaders keep the 2026-12-23 shapes", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()
  skip_if_not_installed("arrow")
  for (fn in names(.sqpi)) {
    m <- .sqpi[[fn]]
    for (s in names(m$rows)) {
      out <- getExportedValue("wehoop", fn)(seasons = as.integer(s))
      expect_identical(dim(out), c(as.integer(m$rows[[s]]), length(m$cols)), label = paste(fn, s))
      expect_identical(unique(out$season), as.integer(s))
      .sqpi_schema(out, fn)
    }
  }
  # From 2026 the power index gains a row per team each day.
  now <- load_wnba_team_power_index(seasons = 2026)
  .sqpi_schema(now, "load_wnba_team_power_index")
  expect_false(anyDuplicated(now[, c("team_id", "as_of_date")]) > 0)
})
