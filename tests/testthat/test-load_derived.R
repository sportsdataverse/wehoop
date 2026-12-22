# The derived season tables of wehoop-wbb-data and wehoop-wnba-data. Every fixture is a slice of
# the released season-2026 .rds (fixtures/derived_tables/README.md).

.derived <- list(
  load_wbb_rolling_windows = "espn_womens_college_basketball_rolling_windows/rolling_windows_%d.rds",
  load_ncaa_wbb_metric_curves = "ncaa_wbb_metric_curves/metric_curves_%d.rds",
  load_wbb_percentiles = "espn_womens_college_basketball_percentiles/percentiles_%d.rds",
  load_wnba_percentiles = "espn_wnba_percentiles/percentiles_%d.rds"
)
.derived_floor <- c(
  load_wbb_rolling_windows = 2004, load_ncaa_wbb_metric_curves = 2019,
  load_wbb_percentiles = 2004, load_wnba_percentiles = 2004
)
.released <- function(fn) {
  readRDS(test_path("fixtures", "derived_tables", sprintf(.derived[[fn]], 2026)))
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

    ids <- intersect(c("entity_id", "team_id"), names(released))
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
