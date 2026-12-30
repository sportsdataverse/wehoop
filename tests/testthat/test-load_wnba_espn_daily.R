# load_wnba_injuries() and load_wnba_coaches() (R/load_wnba_espn_daily.R): Parquet only, one
# snapshot a day. The fixtures are three rows of each season-2026 file (fixtures/derived/README.md).

.daily <- list(
  load_wnba_injuries = c("espn_wnba_injuries", "injuries", "athlete_id"),
  load_wnba_coaches = c("espn_wnba_coaches", "coaches", "coach_id")
)

test_that("the ESPN daily loaders return the released rows, columns and types", {
  skip_if_not_installed("arrow")
  for (fn in names(.daily)) {
    d <- .daily[[fn]]
    file <- test_path("fixtures", "derived", paste0(d[1], ".parquet"))
    released <- as.data.frame(arrow::read_parquet(file))
    urls <- character()
    local_mocked_bindings(
      parquet_from_url = function(url) {
        urls <<- c(urls, url)
        data.table::as.data.table(arrow::read_parquet(file))
      },
      .release_asset_exists = function(url) TRUE
    )
    out <- getFromNamespace(fn, "wehoop")(2026)
    expect_s3_class(out, "wehoop_data")
    expect_identical(sub(".*/download/", "", urls), paste0(d[1], "/", d[2], "_2026.parquet"), info = fn)
    expect_identical(lapply(out, identity), lapply(released, identity), info = fn)
    expect_s3_class(out$as_of_date, "Date")
    # Someone still listed repeats on the next date: rows are per snapshot, not per person.
    expect_identical(out[[d[3]]][1], out[[d[3]]][2], info = fn)
    expect_false(out$as_of_date[1] == out$as_of_date[2], info = fn)
  }
})

test_that("the ESPN daily loaders refuse seasons before the first snapshot", {
  local_mocked_bindings(
    parquet_from_url = function(url) stop("no download expected"),
    .release_asset_exists = function(url) TRUE
  )
  for (fn in names(.daily)) {
    expect_error(getFromNamespace(fn, "wehoop")(2025), "Published seasons: 2026", info = fn)
  }
})
