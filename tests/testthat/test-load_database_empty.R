# A loader given a database writes a table only when it read a file. With no file
# read there are no columns: dbWriteTable() would stop, or leave an empty table.
test_that("no release loader writes to a database when it read no file", {
  skip_if_not_installed("RSQLite")
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  withr::defer(DBI::dbDisconnect(con))
  nothing <- function(...) data.table::data.table()
  local_mocked_bindings(csv_from_url = nothing, .release_csv_from_url = nothing, rds_from_url = nothing,
                        parquet_from_url = nothing, rds_or_parquet_from_url = nothing,
                        .release_asset_exists = function(url) TRUE)
  ns <- asNamespace("wehoop")
  loaders <- Filter(function(fn) {
    f <- get(fn, envir = ns)
    is.function(f) && "dbConnection" %in% names(formals(f))
  }, grep("^load_", getNamespaceExports(ns), value = TRUE))
  expect_gt(length(loaders), 30)
  for (fn in sort(loaders)) {
    args <- list(dbConnection = con, tablename = fn)
    if (fn == "load_wnba_stats_leaguedash") args$table <- "player_bio"
    said <- tryCatch({
      suppressMessages(suppressWarnings(do.call(get(fn, envir = ns), args)))
      ""
    }, error = conditionMessage)
    expect_identical(said, "", info = fn)
  }
  expect_identical(DBI::dbListTables(con), character())
})
