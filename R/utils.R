.datatable.aware <- TRUE

#' Progressively
#'
#' This function helps add progress-reporting to any function - given function `f()` and progressor `p()`, it will return a new function that calls `f()` and then (on-exiting) will call `p()` after every iteration.
#'
#' This is inspired by purrr's `safely`, `quietly`, and `possibly` function decorators.
#'
#' @param f a function to add progressr functionality to.
#' @param p a progressor function as created by `progressr::progressor()`
#' @keywords Internal
#'
#' @return a function that does the same as `f` but it calls `p()` after iteration.
#'
progressively <- function(f, p = NULL){
  if (!is.null(p) && !inherits(p, "progressor")) stop("`p` must be a progressor function!")
  if (is.null(p)) p <- function(...) NULL
  force(f)
  
  function(...){
    on.exit(p("loading..."))
    f(...)
  }
  
}

#' @title
#' **Load .csv / .csv.gz file from a remote connection**
#' @description
#' This is a thin wrapper on data.table::fread
#' @param ... passed to data.table::fread
#' @keywords Internal
#' @importFrom data.table fread
csv_from_url <- function(...){
  data.table::fread(...)
}

# Read a sportsdataverse release csv through `.read_release_asset()` (raised
# timeout, retries). Live third-party csv endpoints keep calling
# `csv_from_url()` directly. These are single files (games index, manifests),
# so when every try fails the last error is raised, as before, after the
# warning that names the url.
#
# The file is downloaded first and fread() reads the local copy: a url handed
# to fread() goes through `download.file.method`, and with "curl" an HTTP 503
# body parses as csv and R's `timeout` is ignored. `strict = TRUE` also turns
# a fread() warning (it can stop early on a malformed row and return part of
# the file) into an error, so a caller that trusts the result as complete,
# like the games index in `build_*_db()`, never gets a partial table.
.release_csv_from_url <- function(url, ..., strict = FALSE) {
  tmp <- tempfile(fileext = ".csv")
  on.exit(unlink(tmp), add = TRUE)
  load <- .read_release_asset(url, function(u) {
    .download_url(u, tmp)
    # `file =` so fread() never takes a path with spaces for a shell command.
    if (!strict) return(csv_from_url(file = tmp, ...))
    # Collect the warnings and raise after fread() returns: stopping inside its
    # handler skips fread()'s cleanup, and the next fread() call warns. The error
    # is classed so .read_release_asset() does not retry it (the file is the same
    # on every try).
    warned <- character()
    out <- withCallingHandlers(
      csv_from_url(file = tmp, ...),
      warning = function(w) {
        warned <<- c(warned, conditionMessage(w))
        invokeRestart("muffleWarning")
      }
    )
    if (length(warned)) {
      stop(errorCondition(
        paste0("fread() warned, so the table may be partial: ", paste(warned, collapse = "; ")),
        class = "release_csv_partial", call = NULL
      ))
    }
    out
  })
  if (inherits(load, "try-error")) stop(attr(load, "condition"))
  load
}

# The games index `build_*_db()` trusts as complete before it purges a table.
# Any failure, including a partial read, aborts here, before the purge.
.read_games_index_strict <- function(url) {
  # The error below replaces the "result is incomplete" warning: nothing is returned.
  read <- function() {
    out <- withCallingHandlers(
      .release_csv_from_url(url, strict = TRUE),
      wehoop_read_failed = function(w) invokeRestart("muffleWarning")
    )
    # A header-only index reads without a warning, and would purge every season.
    if (!NROW(out)) stop(errorCondition("the games index has no rows", class = "release_csv_empty", call = NULL))
    out
  }
  tryCatch(read(), error = function(e) {
    cli::cli_abort(c(
      "Could not read the games index {.url {url}}.",
      "i" = "No database table was changed. Try again later."
    ), parent = e, call = NULL, class = "wehoop_games_index_failed")
  })
}

#' @title
#' **Load .rds file from a remote connection**
#' @param url a character url
#' @keywords Internal
#' @return a dataframe as created by [`readRDS()`]
#' @importFrom data.table data.table setDT
#' @import rvest
rds_from_url <- function(url) {
  load <- .read_release_asset(url, .read_rds_url)
  if (inherits(load, "try-error")) return(data.table::data.table())

  data.table::setDT(load)
  return(load)
}

#' @title
#' **Load .parquet file from a remote connection**
#' @description
#' Sibling of [`rds_from_url()`] for release assets published as parquet
#' (e.g. the `wnba_stats_leaguedash` / `nba_stats_leaguedash` cube tags).
#' 404-safe: an unpublished asset returns an empty `data.table` + a warning,
#' matching `rds_from_url()`'s contract, instead of raising.
#' @param url a character url
#' @keywords Internal
#' @return a dataframe as created by [`arrow::read_parquet()`]
#' @importFrom data.table data.table setDT
parquet_from_url <- function(url) {
  tmp <- tempfile(fileext = ".parquet")
  on.exit(unlink(tmp), add = TRUE)
  # The parquet read is inside the retry: a truncated download fails to parse.
  load <- .read_release_asset(url, function(u) {
    .download_url(u, tmp)
    arrow::read_parquet(tmp)
  })
  if (inherits(load, "try-error")) return(data.table::data.table())

  data.table::setDT(load)
  return(load)
}

# Read one release asset with `read(url)`, retrying a failed read.
#
# A slow asset used to hit R's default 60 s `timeout`, and the loader dropped
# that season from a multi-season load with a vague warning. The timeout is
# raised to at least 150 s for the read (a larger user setting is kept), and a
# failed read is tried again after 1 s and 2 s. A 404 and a partial strict csv
# read (class `release_csv_partial`) are not retried. Warnings
# from a read that then succeeds are passed on. When every try fails, it warns
# that the file is missing from the result and returns the `try-error`.
.read_release_asset <- function(url, read, tries = 3L) {
  old <- options(timeout = max(150, getOption("timeout", 60)))
  on.exit(options(old), add = TRUE)
  for (i in seq_len(tries)) {
    warns <- list()
    out <- withCallingHandlers(
      try(read(url), silent = TRUE),
      warning = function(w) {
        warns[[length(warns) + 1L]] <<- w
        invokeRestart("muffleWarning")
      }
    )
    if (!inherits(out, "try-error")) {
      for (w in warns) warning(w)
      return(out)
    }
    why <- unique(c(conditionMessage(attr(out, "condition")),
                    vapply(warns, conditionMessage, character(1))))
    if (i == tries || inherits(attr(out, "condition"), "release_csv_partial") ||
        any(grepl("HTTP status was '404", why, fixed = TRUE))) break
    Sys.sleep(i)
  }
  why <- paste(why, collapse = "; ")
  cli::cli_warn(c(
    "Failed to read {.url {url}} after {i} attempt{?s}.",
    "!" = "The result is incomplete: it is missing this file.",
    "x" = "{why}"
  ), class = "wehoop_read_failed", reason = why)
  out
}

.read_rds_url <- function(url) {
  con <- url(url)
  on.exit(close(con))
  readRDS(con)
}

# libcurl, whatever `download.file.method` says: it errors on an HTTP error
# status and honors `timeout`; the "curl" method does neither.
.download_url <- function(url, dest) {
  status <- utils::download.file(url, dest, mode = "wb", method = "libcurl", quiet = TRUE)
  if (status != 0L || !file.exists(dest) || file.size(dest) == 0) {
    stop("Download failed (status ", status, ") or the file is empty.", call. = FALSE)
  }
  invisible(dest)
}

# Read a release `.rds` asset, or its `.parquet` sibling when the season was
# published as parquet only (a few WBB and WNBA seasons; needs arrow).
rds_or_parquet_from_url <- function(url) {
  # One warning per failed season, carrying each failed read's reason.
  why <- NULL
  quietly <- function(expr) withCallingHandlers(expr, warning = function(w) {
    if (inherits(w, "wehoop_read_failed")) why <<- c(why, w$reason)
    invokeRestart("muffleWarning")
  })
  out <- quietly(rds_from_url(url))
  if (ncol(out) == 0 && is_installed("arrow")) {
    out <- quietly(parquet_from_url(sub("\\.rds$", ".parquet", url)))
  }
  if (ncol(out) == 0) {
    cli::cli_warn(c(
      paste0("Failed to read {.url {url}} (or its .parquet sibling",
             if (!is_installed("arrow")) ", which needs the arrow package", ")."),
      "!" = "The result is incomplete: it is missing this file.",
      "x" = if (!is.null(why)) "{paste(why, collapse = '; ')}"
    ))
  }
  out
}

# ESPN ids are integer in the box score and schedule releases, but a few assets
# publish some as character (WNBA game_rosters / officials game_id, rosters
# athlete_id, the WNBA crosswalk wnba_* ids). Cast them back so joins line up.
# A value that is not a whole number (anything but NA or "") warns.
.ids_as_integer <- function(df, cols) {
  for (k in intersect(cols, names(df))) {
    x <- df[[k]]
    if (is.integer(x)) next
    out <- suppressWarnings(as.integer(x))
    # as.integer() truncates "1.5" / 2.5 without a warning; treat those as lost too.
    out[!is.na(out) & suppressWarnings(as.numeric(x)) != out] <- NA_integer_
    lost <- is.na(out) & !is.na(x) & !(as.character(x) %in% "")
    if (any(lost)) {
      cli::cli_warn(c(
        "Column {.field {k}}: {sum(lost)} value{?s} could not be read as an integer id and became {.val NA}.",
        "i" = "First: {.val {utils::head(unique(as.character(x[lost])), 3)}}."
      ))
    }
    data.table::set(df, j = k, value = out)
  }
  df
}

# Add to an existing database table the columns of `df` it lacks, so appending a
# release file that gained a column does not fail ("Columns not found"). Rows
# already stored read NA there. A table that does not exist yet is left to
# `DBI::dbWriteTable()`.
.db_add_missing_columns <- function(conn, tablename, df) {
  if (!DBI::dbExistsTable(conn, tablename)) {
    return(invisible(character()))
  }
  new <- setdiff(colnames(df), DBI::dbListFields(conn, tablename))
  for (col in new) {
    DBI::dbExecute(conn, paste(
      "ALTER TABLE", DBI::dbQuoteIdentifier(conn, tablename),
      "ADD COLUMN", DBI::dbQuoteIdentifier(conn, col), DBI::dbDataType(conn, df[[col]])
    ))
  }
  invisible(new)
}

# TRUE unless the release asset answers 404 (a network failure counts as TRUE,
# so the loader goes on and reports the failed read as before).
.release_asset_exists <- function(url) {
  status <- tryCatch(
    httr2::request(url) |>
      httr2::req_method("HEAD") |>
      httr2::req_timeout(15) |>
      httr2::req_error(is_error = function(resp) FALSE) |>
      httr2::req_perform() |>
      httr2::resp_status(),
    error = function(e) NA_integer_
  )
  !identical(as.integer(status), 404L)
}

# Validate `seasons` for a release loader against the seasons its release tag
# publishes (`first`..`last` minus `gaps`, read off the release assets);
# `seasons = TRUE` expands to every published season.
#
# The newest season's file appears only once its first games are published
# (WBB: October to November). When the loader was called with its default
# season (`default = missing(seasons)`) and `url_for(last)` answers 404 (and,
# with `parquet = TRUE`, so does its `.parquet` sibling), the loader falls back
# to the newest published season with a message. An explicit request for that
# season is kept as asked, so the read warns and returns an empty frame.
.loader_seasons <- function(seasons, first, last, gaps = NULL, fn, url_for = NULL,
                            default = FALSE, parquet = FALSE) {
  force(default)
  last <- as.integer(last)
  avail <- setdiff(first:last, gaps)
  newest_missing <- local({
    ans <- NULL
    function() {
      if (is.null(ans)) {
        ans <<- !is.null(url_for) && last %in% avail &&
          !.release_asset_exists(url_for(last)) &&
          !(parquet && .release_asset_exists(sub("\\.rds$", ".parquet", url_for(last))))
      }
      ans
    }
  })
  if (isTRUE(seasons)) {
    if (newest_missing()) avail <- setdiff(avail, last)
    return(avail)
  }
  if (!is.numeric(seasons) || length(seasons) == 0 || anyNA(seasons) || !all(seasons %in% avail)) {
    shown <- if (newest_missing()) setdiff(avail, last) else avail
    brk <- c(0, which(diff(shown) != 1), length(shown))
    ranges <- vapply(seq_len(length(brk) - 1), function(i) {
      a <- shown[brk[i] + 1]
      b <- shown[brk[i + 1]]
      if (a == b) as.character(a) else paste0(a, "-", b)
    }, character(1))
    cli::cli_abort(c(
      "{.fn {fn}}: {.arg seasons} must be seasons published to the release.",
      "i" = "Published seasons: {paste(ranges, collapse = ', ')}.",
      "x" = "You requested: {paste(seasons, collapse = ', ')}."
    ))
  }
  if (isTRUE(default) && length(seasons) == 1 && seasons == last && newest_missing()) {
    prev <- avail[avail < last]
    if (length(prev) > 0) {
      prev <- max(prev)
      cli::cli_inform(c("i" = "{.fn {fn}}: season {last} is not published yet; loading {prev} instead."))
      seasons <- prev
    }
  }
  seasons
}

# The function `message_completed` to create the green "...completed" message
# only exists to hide the option `in_builder` in dots
message_completed <- function(x, in_builder = FALSE) {
  if (!in_builder) {
    cli::cli_alert_success("{.field {x}}")
  } else if (in_builder) {
    cli::cli_alert_success("{x}")
  }
}
user_message <- function(x, type) {
  if (type == "done") {
    cli::cli_alert_success("{my_time()} | {x}")
  } else if (type == "todo") {
    cli::cli_ul("{my_time()} | {x}")
  } else if (type == "info") {
    cli::cli_alert_info("{my_time()} | {x}")
  } else if (type == "oops") {
    cli::cli_alert_danger("{my_time()} | {x}")
  }
}

# check if a package is installed
is_installed <- function(pkg) requireNamespace(pkg, quietly = TRUE)

# Parse an ESPN UTC timestamp whose trailing "Z" is already stripped
# ("2024-10-22T23:30") to a POSIXct shown in America/New_York.
.espn_utc_to_et <- function(x) {
  t <- as.POSIXct(x, format = "%Y-%m-%dT%H:%M", tz = "UTC")
  attr(t, "tzone") <- "America/New_York"
  t
}

# Parse an "MM/DD/YYYY" string (stats.nba.com / stats.wnba.com) to a Date.
.parse_mdy <- function(x) as.Date(x, format = "%m/%d/%Y")

# custom mode function from https://stackoverflow.com/questions/2547402/is-there-a-built-in-function-for-finding-the-mode/8189441
custom_mode <- function(x, na.rm = TRUE) {
  if (na.rm) {
    x <- x[!is.na(x)]
  }
  ux <- unique(x)
  return(ux[which.max(tabulate(match(x, ux)))])
}


#' Most Recent Women's College Basketball Season
#'
#' Returns the most recent women's college basketball season year as an
#' integer based on the current system date. The NCAA WBB season spans two
#' calendar years; this helper rolls over to the next season starting in
#' October. For example, calls made on 2025-11-15 return `2026`, while
#' calls made on 2025-03-15 return `2025`.
#'
#' @return An integer giving the season-ending year (e.g. `2025` for the
#'   2024-25 season).
#' @examples
#' most_recent_wbb_season()
#' @export
most_recent_wbb_season <- function() {
  today <- as.POSIXlt(Sys.Date())
  as.integer(today$year + 1900L + (today$mon >= 9L))
}

#' Most Recent WNBA Season
#'
#' Returns the most recent WNBA season year as an integer based on the
#' current system date. The WNBA season runs from May through October
#' within a single calendar year; this helper rolls forward to the new
#' season starting in May.
#'
#' @return An integer giving the WNBA season year (e.g. `2025`).
#' @examples
#' most_recent_wnba_season()
#' @export
most_recent_wnba_season <- function() {
  today <- as.POSIXlt(Sys.Date())
  as.integer(today$year + 1900L - (today$mon < 4L))
}

#' Most Recent WNBA Stats API Season
#'
#' Returns the most recent WNBA Stats API season year as an integer. This
#' is a thin wrapper around [most_recent_wnba_season()] kept as a separate
#' helper for naming symmetry with the `wnba_stats_*` family of loaders
#' (mirrors the `most_recent_*_season()` convention used elsewhere in the
#' package). The WNBA Stats API and ESPN's WNBA endpoints share the same
#' calendar-year season identifier, so the returned value is identical
#' to `most_recent_wnba_season()`.
#'
#' @return An integer giving the WNBA season year (e.g. `2025`).
#' @examples
#' most_recent_wnba_stats_season()
#' @export
most_recent_wnba_stats_season <- function() {
  most_recent_wnba_season()
}

my_time <- function() strftime(Sys.time(), format = "%H:%M:%S")

#' Check Status function
#' @param res Response from an httr2 request
#' @keywords Internal
#' @import rvest
#'
check_status <- function(res) {
  .wehoop_stop_for_http_status(res, call = NULL)
}

#' Raise a classed error for a non-2xx response
#'
#' [.retry_request()] turns off httr2's status errors, so a helper that parses
#' the body straight away would read a 401, 403 or 500 error body as data (or
#' fail with a JSON parse error that hides the status). Shared request helpers
#' call this between the request and the parse: a 2xx response is returned
#' unchanged; anything else raises a `wehoop_http_error` (also a
#' `wehoop_fetch_error` and `wehoop_error`) whose message names the status,
#' the host and path, and the `message` (or `error`) field of a JSON error
#' body, and which carries `status` and `url` fields. A wrapper's `error =`
#' handler then reports it with its cause.
#' @param resp An httr2 response.
#' @return `resp`, invisibly, when its status is 2xx.
#' @keywords internal
#' @noRd
.wehoop_stop_for_http_status <- function(resp, call = rlang::caller_env()) {
  status <- httr2::resp_status(resp)
  if (status >= 200L && status < 300L) return(invisible(resp))
  detail <- tryCatch({
    body <- jsonlite::fromJSON(httr2::resp_body_string(resp), simplifyVector = TRUE)
    if (is.list(body)) body$message %||% body$error else NULL
  }, error = function(e) NULL) # ponytail: an HTML or empty error body has no detail to add
  detail <- if (is.character(detail) && length(detail) == 1L && nzchar(detail)) detail else NULL
  if (!is.null(detail)) {
    # the body is the server's text: no control characters, no echoed key, no wall of text
    detail <- gsub("[[:cntrl:]]+", " ", detail)
    detail <- gsub("(api_?key=)[^&[:space:]]+", "\\1<redacted>", detail, ignore.case = TRUE)
    detail <- substr(detail, 1L, 300L)
  }
  desc <- httr2::resp_status_desc(resp)
  url <- sub("\\?.*$", "", resp$url) # the query is not part of the cause
  rlang::abort(
    paste0(
      "HTTP ", status, if (!is.na(desc)) paste0(" ", desc), " from ", url,
      if (!is.null(detail)) paste0(": ", detail)
    ),
    class = c("wehoop_http_error", "wehoop_fetch_error", "wehoop_error"),
    status = status, url = url, call = call
  )
}

# A value fallback that keeps its cause. `expr` is evaluated; on an error the
# fallback value is returned and "<what>: <message>" is added to `log$causes`
# (an environment), so the caller can report every cause once with
# .wehoop_report_fallbacks() instead of dropping them, or flooding per row.
# A wrapper inside `expr` that reports its own failure with .report_api_error()
# and returns its empty result has that cause collected here too, not printed.
.wehoop_fallback <- function(expr, what, log, fallback = NULL) {
  note <- function(e) log$causes <- c(log$causes, paste0(what, ": ", conditionMessage(e)))
  withCallingHandlers(
    tryCatch(expr, error = function(e) {
      note(e)
      fallback
    }),
    wehoop_error_report = function(cnd) {
      note(cnd$error)
      invokeRestart("wehoop_collect_report")
    }
  )
}

# GET an ESPN core-v2 resource and parse its JSON. With `missing_ok = TRUE` a
# 404 is the answer "this does not exist" (a postseason the athlete or league
# has no data for, a provider with no prop bets) and gives NULL quietly; any
# other non-2xx raises a wehoop_http_error for the caller's .wehoop_fallback().
.espn_core_get <- function(url, missing_ok = FALSE) {
  res <- .retry_request(url)
  if (missing_ok && httr2::resp_status(res) == 404L) return(NULL)
  check_status(res)
  jsonlite::fromJSON(.resp_text(res), simplifyVector = FALSE)
}

.wehoop_report_fallbacks <- function(fn, log) {
  n <- length(log$causes)
  if (!n) return(invisible(NULL))
  causes <- unique(log$causes)
  shown <- paste(utils::head(causes, 3L), collapse = "; ")
  if (length(causes) > 3L) shown <- paste0(shown, "; and ", length(causes) - 3L, " more")
  cli::cli_alert_warning("{fn}(): {n} part{?s} failed and {?was/were} left out of the result: {shown}")
  invisible(NULL)
}

#' Retry an HTTP request with httr2
#'
#' Internal helper used by `request_with_proxy()` and other wrappers that
#' previously called `httr::RETRY()`. Wraps `httr2` request building, header /
#' query injection, timeout, and retry policy in a single call.
#'
#' @param url Base request URL.
#' @param params Optional named list of query parameters.
#' @param headers Optional named character vector of HTTP headers.
#' @param timeout Request timeout in seconds.
#' @return An `httr2_response` object.
#' @keywords internal
.retry_request <- function(url, params = list(), headers = NULL, timeout = 60,
                           proxy = NULL) {
  .build_request(url, params, headers, timeout, proxy) |> httr2::req_perform()
}

# The request .retry_request() performs, not yet performed, so that several can
# be performed at once (.espn_fetch_refs()).
.build_request <- function(url, params = list(), headers = NULL, timeout = 60,
                           proxy = NULL) {
  req <- httr2::request(url)
  if (length(params) > 0) {
    req <- req |> httr2::req_url_query(!!!params)
  }
  if (!is.null(headers)) {
    req <- req |> httr2::req_headers(!!!as.list(headers))
  }
  # Optional proxy support. Resolution order:
  #   1. `proxy` argument (caller-supplied, highest precedence).
  #   2. `getOption("wehoop.proxy")` (session-level fallback — set once with
  #      `options(wehoop.proxy = ...)` and every call picks it up; needed for
  #      ESPN / NCAA wrappers that don't thread `...` to `.retry_request`).
  #   3. `http_proxy` / `https_proxy` / `no_proxy` env vars (read by libcurl
  #      automatically when the explicit `proxy` is NULL — no code path here).
  #
  # The `proxy` argument accepts:
  #   - a single URL string                         -- e.g. "http://host:port",
  #                                                    passed to
  #                                                    `httr2::req_proxy(url=)`.
  #   - a named list                                -- spread as keyword args
  #                                                    into `httr2::req_proxy()`
  #                                                    for full control
  #                                                    (`url`, `port`,
  #                                                    `username`, `password`,
  #                                                    `auth`).
  if (is.null(proxy)) {
    proxy <- getOption("wehoop.proxy", default = NULL)
  }
  if (!is.null(proxy)) {
    req <- if (is.list(proxy)) {
      do.call(httr2::req_proxy, c(list(req = req), proxy))
    } else {
      httr2::req_proxy(req, url = proxy)
    }
  }
  # Jittered exponential backoff. The fixed 2-second cadence in the default
  # `httr2::req_retry()` synchronizes retries across users hitting the same
  # rate-limited endpoint, which makes Cloudflare's anti-burst rules misfire
  # against the whole user base. `runif(1, 0.5, 1.5)` spreads the wave.
  req |>
    httr2::req_timeout(timeout) |>
    httr2::req_retry(
      max_tries = 3,
      backoff = function(i) stats::runif(1, 0.5, 1.5) * (2 ^ i)
    ) |>
    httr2::req_error(is_error = function(resp) FALSE)
}

#' Extract response body as text
#'
#' Replaces the `httr::content(res, as = "text", encoding = "UTF-8")` pattern.
#'
#' @param resp An `httr2_response` object.
#' @return Character string of response body.
#' @keywords internal
.resp_text <- function(resp) {
  httr2::resp_body_string(resp, encoding = "UTF-8")
}

#' Capture the calling function's formal arguments
#'
#' Returns a named list of the bound formal arguments (excluding `...`) of the
#' calling function, suitable for passing to `.report_api_error()`. Tolerates functions with empty or `...`-only
#' formals (where `names(formals())` is `NULL`), unlike the inline
#' `mget(setdiff(names(formals()), "..."))` pattern that errors with
#' `mget: invalid first argument` for arg-less wrappers.
#'
#' Caller usage:
#'
#' ```r
#' some_wrapper <- function(...) {
#'   .args <- .capture_args()
#'   ...
#' }
#' ```
#'
#' @return Named list. Empty list if the caller has no non-... formals.
#' @keywords internal
.capture_args <- function() {
  parent_fn <- sys.function(sys.parent())
  if (is.null(parent_fn)) return(list())
  fmls <- formals(parent_fn)
  if (length(fmls) == 0L) return(list())
  nms <- setdiff(names(fmls), "...")
  if (length(nms) == 0L) return(list())
  mget(nms, envir = parent.frame(), ifnotfound = list(NULL))
}

#' Minimal brace-template interpolator
#'
#' Replaces `{expr}` tokens in `template` by evaluating `expr` in `envir`.
#' Used in `.report_api_error()` so callers can
#' write hints like `"No data for {game_id}"` and have `{game_id}` resolve
#' against the function's frame at the call-site.
#'
#' Per-token failures (unbound name, parse error) leave the literal
#' `{expr}` in place rather than erroring, so partial interpolation still
#' produces a useful message.
#'
#' @param template character(1).
#' @param envir environment to evaluate expressions against.
#' @return character(1).
#' @keywords internal
.interp_braces <- function(template, envir = parent.frame()) {
  if (length(template) != 1L || !is.character(template) || is.na(template)) {
    return(as.character(template))
  }
  m <- gregexpr("\\{([^{}]+)\\}", template, perl = TRUE)[[1]]
  if (length(m) == 1L && m[1] == -1L) return(template)
  starts <- as.integer(m)
  lens <- attr(m, "match.length")
  out <- character(0)
  pos <- 1L
  for (i in seq_along(starts)) {
    s <- starts[i]; l <- lens[i]
    if (s > pos) out <- c(out, substr(template, pos, s - 1L))
    expr <- substr(template, s + 1L, s + l - 2L)
    val <- tryCatch(
      paste(as.character(eval(parse(text = expr), envir = envir)), collapse = ""),
      error = function(.e) substr(template, s, s + l - 1L)
    )
    out <- c(out, val)
    pos <- s + l
  }
  if (pos <= nchar(template)) out <- c(out, substr(template, pos, nchar(template)))
  paste(out, collapse = "")
}

#' Report an API-call error with full context
#'
#' Internal helper that standardizes the message every WNBA / ESPN / NCAA
#' wrapper emits inside its `tryCatch(error = ...)` block. Always emits, in
#' order:
#'
#' 1. A timestamped friendly hint (brace-interpolated against the caller env),
#' 2. A dump of the function call's arguments,
#' 3. The actual error message (`conditionMessage(e)`).
#'
#' Functions opt in by capturing their formals once near the top --
#' `.args <- mget(setdiff(names(formals()), "..."))` -- and then calling
#' `.report_api_error(e, hint = "...", args = .args)` from the error handler.
#'
#' @param e error condition (the `e` from `function(e)` in `tryCatch`).
#' @param hint character. A friendly message with optional `{name}` tokens
#'   that resolve against the *caller's* environment (so `{game_id}` etc.
#'   pull from the wrapper's formals). If `NULL`, defaults to "Request
#'   failed".
#' @param args optional named list of caller arguments to dump (typically
#'   `mget(setdiff(names(formals()), "..."))` captured at function entry).
#' @return Invisibly `NULL`. Called for its side effects.
#' @keywords internal
.report_api_error <- function(e, hint = NULL, args = list()) {
  caller_env <- parent.frame()

  # Inside .wehoop_fallback() the cause is collected and reported once by the
  # caller, so a per-date or per-team loop does not print one report per row.
  collected <- withRestarts(
    {
      rlang::signal("", class = "wehoop_error_report", error = e)
      FALSE
    },
    wehoop_collect_report = function() TRUE
  )
  if (collected) return(invisible(NULL))

  hint_text <- if (!is.null(hint)) {
    .interp_braces(hint, envir = caller_env)
  } else {
    "Request failed"
  }

  cli::cli_alert_danger("{Sys.time()}: {hint_text}")

  if (length(args) > 0) {
    args_str <- paste0(
      names(args), " = ",
      vapply(args, function(a) {
        s <- tryCatch(deparse(a, width.cutoff = 60)[1],
                      error = function(...) "<?>")
        if (nchar(s) > 60) paste0(substr(s, 1, 60), "...") else s
      }, character(1)),
      collapse = ", "
    )
    cli::cli_alert_danger("Args: {args_str}")
  }

  cli::cli_alert_danger("Error: {conditionMessage(e)}")
  invisible(NULL)
}

# Evaluate a wrapper's body, re-raising each warning as a classed
# `wehoop_warning` that names the wrapper, and carry on. A
# `tryCatch(warning =)` handler would instead stop the body at the first
# warning and return the empty or half-built frame. `expr` is a promise,
# so its assignments (and a `return()`) land in the caller's frame.
.wehoop_with_warnings <- function(fn, expr) {
  withCallingHandlers(
    expr,
    warning = function(w) {
      if (inherits(w, "wehoop_warning")) return() # already named by an inner wrapper
      msg <- conditionMessage(w)
      # keep the original classes, so suppressWarnings(classes = <original>) still matches
      orig <- setdiff(class(w), c("simpleWarning", "warning", "condition"))
      cli::cli_warn(c("!" = "{fn}(): {msg}"), class = c("wehoop_warning", orig), call = NULL)
      tryInvokeRestart("muffleWarning") # absent for a bare signalCondition()
    }
  )
}

#' @title
#' **Convert a calendar year to a WNBA / NBA season string**
#' @description
#' Returns a season string of the form `YYYY-YY` (e.g. `2024 -> "2024-25"`).
#' WNBA seasons span a single calendar year, but several Stats API endpoints
#' (and several NBA-derived endpoints used in load helpers) accept the
#' two-year season-string form, so this helper is provided for parity with
#' the analogous helper in the `hoopR` package.
#' @param year a four-digit calendar year (numeric or character).
#' @return A character season string, e.g. `"2024-25"`.
#' @keywords Internal
#' @export
year_to_season <- function(year) {
  first_year <- substr(year, 3, 4)
  next_year <- as.numeric(first_year) + 1
  next_year <- dplyr::case_when(
    next_year < 10 & first_year > 0 ~ paste0("0", next_year),
    first_year == 99 ~ "00",
    TRUE ~ as.character(next_year)
  )
  return(paste0(year, "-", next_year))
}

#' @import utils
utils::globalVariables(c("where"))


`%c%` <- function(x,y){
  ifelse(!is.na(x),x,y)
}



# Functions for custom class
# turn a data.frame into a tibble/wehoop_data
make_wehoop_data <- function(df, type, timestamp){
  out <- df %>%
    tidyr::as_tibble()

  class(out) <- c("wehoop_data","tbl_df","tbl","data.frame")
  attr(out,"wehoop_timestamp") <- timestamp
  attr(out,"wehoop_type") <- type
  return(out)
}

# Echo a wrapper's input parameters back onto its returned tibble as
# left-most columns so the result is self-describing (e.g. an athlete
# gamelog carries athlete_id + season on every row). See the
# rectangularization preference + "Returns must be self-describing".
#
# Preserves the wehoop_data class/attributes (dplyr verbs would strip
# them, so we re-wrap via make_wehoop_data). No-ops on a non-data.frame,
# a zero-row tibble (nothing to describe), NULL args, or args whose names
# already exist on the frame (the response value wins).
.echo_identity <- function(df, ...) {
  if (!is.data.frame(df) || nrow(df) == 0L) return(df)
  args <- list(...)
  args <- args[!vapply(args, is.null, logical(1))]
  args <- args[!names(args) %in% names(df)]
  if (length(args) == 0L) return(df)

  ts <- attr(df, "wehoop_timestamp")
  ty <- attr(df, "wehoop_type")
  for (nm in names(args)) df[[nm]] <- args[[nm]]
  df <- df %>% dplyr::relocate(dplyr::any_of(names(args)))
  if (!is.null(ty)) df <- make_wehoop_data(df, ty, ts %||% Sys.time())
  df
}

#' @export
#' @noRd
print.wehoop_data <- function(x,...) {
  cli::cli_rule(left = "{attr(x,'wehoop_type')}",right = "{.emph wehoop {utils::packageVersion('wehoop')}}")
  
  if (!is.null(attr(x,'wehoop_timestamp'))) {
    cli::cli_alert_info(
      "Data updated: {.field {format(attr(x,'wehoop_timestamp'), tz = Sys.timezone(), usetz = TRUE)}}"
    )
  }
  
  NextMethod(print,x)
  invisible(x)
}



# rbindlist but maintain attributes of last file
rbindlist_with_attrs <- function(dflist){
  
  wehoop_timestamp <- attr(dflist[[length(dflist)]], "wehoop_timestamp")
  wehoop_type <- attr(dflist[[length(dflist)]], "wehoop_type")
  out <- data.table::rbindlist(dflist, use.names = TRUE, fill = TRUE)
  attr(out,"wehoop_timestamp") <- wehoop_timestamp
  attr(out,"wehoop_type") <- wehoop_type
  class(out) <- c("wehoop_data","tbl_df","tbl","data.frame")
  out
}
