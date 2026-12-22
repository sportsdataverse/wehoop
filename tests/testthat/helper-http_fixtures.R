# Offline replay of saved HTTP responses for the test-*_offline.R files.
#
# Each fixture directory holds one gzipped body per URL and an index.json that lists
# them. Inside a test, every httr2 request is answered from that index and nothing
# reaches the network.
#
# * fixtures/http: recorded by data-raw/http_fixtures/record_fixtures.R. A URL that was
#   never recorded gets a 404.
# * fixtures/wnba_stats_http: stats.wnba.com responses filed by
#   data-raw/http_fixtures/import_wnba_stats.R. A URL without a saved response also
#   fails the test by name, because the wrappers turn a 404 into an empty result.

http_fixture_index <- local({
  index <- list()
  function(dir = "http") {
    if (is.null(index[[dir]])) {
      index[[dir]] <<- jsonlite::read_json(testthat::test_path("fixtures", dir, "index.json"))
    }
    index[[dir]]
  }
})

local_http_fixtures <- function(env = parent.frame(), dir = "http") {
  # the fixture directories are .Rbuildignore'd (tarball size), so the built package skips these.
  skip_if_no_fixtures(dir)
  testthat::skip_if_not(
    exists("local_mocked_responses", envir = asNamespace("httr2")),
    "httr2 >= 1.1.0 is needed to replay recorded responses"
  )
  # replays test parsing; a soft-deprecated wrapper's lifecycle warning is noise here
  withr::local_options(lifecycle_verbosity = "quiet", .local_envir = env)
  index <- http_fixture_index(dir)
  path <- testthat::test_path("fixtures", dir)
  missed <- character()
  if (dir != "http") {
    withr::defer(
      if (length(missed)) stop("No saved response for: ", paste(unique(missed), collapse = ", "), call. = FALSE),
      envir = env
    )
  }
  httr2::local_mocked_responses(function(req) {
    hit <- index[[req$url]]
    if (is.null(hit)) {
      missed <<- c(missed, req$url)
      return(httr2::response(status_code = 404L, url = req$url))
    }
    file <- file.path(path, hit$file)
    httr2::response(
      status_code = hit$status, url = req$url,
      headers = list(`Content-Type` = hit$type),
      body = memDecompress(readBin(file, "raw", file.size(file)), "gzip")
    )
  }, env = env)
}

expect_recorded_data <- function(x) {
  testthat::expect_false(is.null(x))
  if (is.data.frame(x)) {
    testthat::expect_gt(nrow(x), 0)
  } else {
    testthat::expect_gt(length(x), 0)
  }
}
