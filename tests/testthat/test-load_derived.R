# The derived season tables of wehoop-wbb-data, wehoop-wnba-data and sportsdataverse-data. Every fixture is a slice of
# the released season-2026 .rds (fixtures/derived/README.md).

.derived <- list(
  load_wbb_rolling_windows = "espn_womens_college_basketball_rolling_windows/rolling_windows_%d.rds",
  load_ncaa_wbb_metric_curves = "ncaa_wbb_metric_curves/metric_curves_%d.rds",
  load_ncaa_wbb_blended_rating = "ncaa_wbb_blended_rating/ncaa_wbb_blended_rating_%d.rds",
  load_wbb_adjusted_breakdowns = "wbb_adjusted_breakdowns/wbb_adjusted_breakdowns_%d.rds",
  load_wbb_percentiles = "espn_womens_college_basketball_percentiles/percentiles_%d.rds",
  load_wnba_percentiles = "espn_wnba_percentiles/percentiles_%d.rds"
)
.derived_floor <- c(
  load_wbb_rolling_windows = 2004, load_ncaa_wbb_metric_curves = 2019,
  load_ncaa_wbb_blended_rating = 2013, load_wbb_adjusted_breakdowns = 2017,
  load_wbb_percentiles = 2004, load_wnba_percentiles = 2004
)
.released <- function(fn) {
  readRDS(test_path("fixtures", "derived", paste0(dirname(.derived[[fn]]), ".rds")))
}

test_that("each derived loader reads its asset and returns integer ids", {
  for (fn in names(.derived)) {
    released <- .released(fn)
    urls <- character()
    local_mocked_bindings(
      rds_from_url = function(url) {
        urls <<- c(urls, url)
        data.table::copy(released)
      },
      .release_asset_exists = function(url) TRUE
    )
    out <- getFromNamespace(fn, "wehoop")(2026)
    expect_s3_class(out, "wehoop_data")
    expect_identical(sub(".*/download/", "", urls), sprintf(.derived[[fn]], 2026), info = fn)
    expect_identical(names(out), names(released), info = fn)
    expect_identical(nrow(out), nrow(released), info = fn)

    ids <- intersect(c("entity_id", "player_id", "team_id"), names(released))
    for (id in ids) {
      expect_type(out[[id]], "integer")
      expect_identical(out[[id]], as.integer(released[[id]]), info = paste(fn, id))
    }
    rest <- setdiff(names(released), ids)
    expect_identical(lapply(out, identity)[rest], lapply(released, identity)[rest], info = fn)
  }
})

test_that("percentiles are 99 rungs, each column rising with the percentile", {
  for (fn in c("load_wbb_percentiles", "load_wnba_percentiles")) {
    released <- .released(fn)
    expect_equal(released$pctile, (1:99) / 100, info = fn)
    for (col in setdiff(names(released), c("season", "pctile"))) {
      v <- released[[col]][!is.na(released[[col]])]
      expect_false(is.unsorted(v), info = paste(fn, col))
    }
  }
})

test_that("season floors match the first season each tag publishes", {
  local_mocked_bindings(
    rds_from_url = function(url) stop("no download expected"),
    .release_asset_exists = function(url) TRUE
  )
  for (fn in names(.derived_floor)) {
    floor <- .derived_floor[[fn]]
    expect_error(getFromNamespace(fn, "wehoop")(floor - 1),
                 paste0("Published seasons: ", floor), info = fn)
  }
})

test_that("the first published season is accepted", {
  for (fn in names(.derived_floor)) {
    released <- .released(fn)
    local_mocked_bindings(
      rds_from_url = function(url) data.table::copy(released),
      .release_asset_exists = function(url) TRUE
    )
    out <- getFromNamespace(fn, "wehoop")(.derived_floor[[fn]])
    expect_identical(nrow(out), nrow(released), info = fn)
  }
})

test_that("no readable release leaves the database alone", {
  skip_if_not_installed("RSQLite")
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  withr::defer(DBI::dbDisconnect(con))
  local_mocked_bindings(
    rds_from_url = function(url) data.table::data.table(),
    .release_asset_exists = function(url) TRUE
  )
  for (fn in names(.derived)) {
    expect_null(getFromNamespace(fn, "wehoop")(2026, dbConnection = con, tablename = "t"))
  }
  expect_identical(DBI::dbListTables(con), character())
})

# The opponent-adjustment ledger is published as Parquet only.
.ledger <- function() {
  skip_if_not_installed("arrow")
  file <- test_path("fixtures", "derived", "wbb_team_adjustment_ledger.parquet")
  as.data.frame(arrow::read_parquet(file))
}

test_that("load_wbb_team_adjustment_ledger() reads its asset, columns and types as documented", {
  released <- .ledger()
  urls <- character()
  local_mocked_bindings(
    parquet_from_url = function(url) {
      urls <<- c(urls, url)
      data.table::as.data.table(released)
    },
    .release_asset_exists = function(url) TRUE
  )
  out <- load_wbb_team_adjustment_ledger(2026)
  expect_s3_class(out, "wehoop_data")
  expect_identical(sub(".*/download/", "", urls), "wbb_team_adjustment_ledger/wbb_team_adjustment_ledger_2026.parquet")
  expect_identical(names(out), names(released))
  expect_identical(nrow(out), nrow(released))

  ids <- c("game_id", "team_id", "opp_team_id")
  for (id in ids) expect_identical(out[[id]], as.integer(released[[id]]), info = id)
  rest <- setdiff(names(released), ids)
  expect_identical(lapply(out, identity)[rest], lapply(released, identity)[rest])
})

test_that("each game's share in the ledger adds up to the team's season rating", {
  released <- .ledger()
  local_mocked_bindings(
    parquet_from_url = function(url) data.table::as.data.table(released),
    .release_asset_exists = function(url) TRUE
  )
  out <- load_wbb_team_adjustment_ledger(2026)
  expect_equal(out$game_adj_em, out$game_adj_o - out$game_adj_d)
  expect_equal(out$weight, 1 / out$games)
  for (d in split(out, out$team_id)) {
    expect_equal(nrow(d), d$games[1])
    expect_equal(sum(d$contribution_o), d$adj_o[1])
    expect_equal(sum(d$contribution_d), d$adj_d[1])
    expect_equal(sum(d$contribution_em), d$adj_em[1])
  }
  # A team with one game has no rating without it.
  expect_identical(is.na(out$loo_influence), out$games == 1L)
})

test_that("load_wbb_team_adjustment_ledger() starts at the first published season", {
  released <- .ledger()
  local_mocked_bindings(
    parquet_from_url = function(url) data.table::as.data.table(released),
    .release_asset_exists = function(url) TRUE
  )
  expect_error(load_wbb_team_adjustment_ledger(2016), "Published seasons: 2017")
  expect_identical(nrow(load_wbb_team_adjustment_ledger(2017)), nrow(released))
})

test_that("load_wbb_team_adjustment_ledger() writes the ledger to a database", {
  skip_if_not_installed("RSQLite")
  released <- .ledger()
  local_mocked_bindings(
    parquet_from_url = function(url) data.table::as.data.table(released),
    .release_asset_exists = function(url) TRUE
  )
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  withr::defer(DBI::dbDisconnect(con))
  load_wbb_team_adjustment_ledger(2026, dbConnection = con, tablename = "ledger")
  expect_identical(DBI::dbReadTable(con, "ledger")$game_id, as.integer(released$game_id))
})

# The coach tables are one file per tag, with every season in it.
.coach_tables <- c(load_wbb_head_coaches = "wbb_head_coaches",
                   load_wbb_assistant_coaches = "wbb_assistant_coaches")

# Their rows are CC BY-SA 4.0, so .Rbuildignore leaves these fixtures out of the
# built package, and the tests that read them skip there.
.coach_fixture <- function(tag) {
  path <- test_path("fixtures", "derived", paste0(tag, ".rds"))
  skip_if_not(file.exists(path), "coach fixtures are not in the built package")
  readRDS(path)
}

test_that("the built package leaves the coach fixtures out", {
  ignore <- test_path("..", "..", ".Rbuildignore")
  skip_if_not(file.exists(ignore), "no .Rbuildignore outside the source tree")
  ignore <- readLines(ignore)
  ignore <- ignore[nzchar(ignore)]
  for (path in paste0("tests/testthat/fixtures/derived/", .coach_tables, ".rds")) {
    dropped <- vapply(ignore, grepl, NA, x = path, perl = TRUE, ignore.case = TRUE)
    expect_true(any(dropped), info = path)
  }
})

test_that("each coach table loader reads its asset and keeps its columns and types", {
  for (fn in names(.coach_tables)) {
    tag <- .coach_tables[[fn]]
    released <- .coach_fixture(tag)
    urls <- character()
    local_mocked_bindings(rds_from_url = function(url) {
      urls <<- c(urls, url)
      data.table::as.data.table(released)
    })
    out <- getFromNamespace(fn, "wehoop")()
    expect_s3_class(out, "wehoop_data")
    expect_identical(sub(".*/download/", "", urls), paste0(tag, "/", tag, ".rds"), info = fn)
    expect_identical(lapply(out, identity), lapply(released, identity), info = fn)
  }
})

test_that("the coach tables hold what their help pages say", {
  head <- .coach_fixture("wbb_head_coaches")
  expect_identical(head$wins + head$losses, head$games)
  undated <- head$basis %in% c("co_head", "unresolved")
  expect_true(any(undated) && !all(undated))
  for (col in c("start_date", "end_date", "first_game_id", "last_game_id")) {
    expect_identical(is.na(head[[col]]), undated, info = col)
  }
  assistants <- .coach_fixture("wbb_assistant_coaches")
  expect_identical(unique(assistants$license), "CC BY-SA 4.0")
  expect_match(assistants$source_url, "^https://en\\.wikipedia\\.org/.*oldid=[0-9]+$")
})

test_that("a coach table goes to a database, and one that cannot be read does not", {
  skip_if_not_installed("RSQLite")
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  withr::defer(DBI::dbDisconnect(con))
  for (fn in names(.coach_tables)) {
    released <- .coach_fixture(.coach_tables[[fn]])
    local_mocked_bindings(rds_from_url = function(url) data.table::data.table())
    expect_null(getFromNamespace(fn, "wehoop")(dbConnection = con, tablename = fn))
    expect_false(DBI::dbExistsTable(con, fn), info = fn)
    local_mocked_bindings(rds_from_url = function(url) data.table::as.data.table(released))
    expect_null(getFromNamespace(fn, "wehoop")(dbConnection = con, tablename = fn))
    expect_identical(DBI::dbReadTable(con, fn)$coach_name, released$coach_name, info = fn)
  }
})

test_that("the college table loaders read the release files (live)", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()
  expect_gt(nrow(load_wbb_adjusted_breakdowns(2026)), 300)
  head <- load_wbb_head_coaches()
  expect_true(all(2011:2026 %in% head$season))
  expect_true(all(2024:2026 %in% load_wbb_assistant_coaches()$season))
})
