.wnba_headers <-
  function(url = "https://stats.wnba.com/stats/leaguegamelog?Counter=1000&Season=2019-20&Direction=DESC&LeagueID=00&PlayerOrTeam=P&SeasonType=Regular%20Season&Sorter=DATE",
           params = list(),
           ...,
           origin = "https://stats.wnba.com",
           referer = "https://www.wnba.com/") {

    headers <- c(
      `Host` = 'stats.wnba.com',
      `User-Agent` = 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_10_5) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/45.0.2454.101 Safari/537.36',
      `Accept` = 'application/json, text/plain, */*',
      `Accept-Language` = 'en-US,en;q=0.5',
      `Accept-Encoding` = 'gzip, deflate, br',
      `x-nba-stats-origin` = 'stats',
      `x-nba-stats-token` = 'true',
      `Connection` = 'keep-alive',
      `Origin` = origin,
      `Referer` = referer,
      `Pragma` = 'no-cache',
      `Cache-Control` = 'no-cache'
    )

    res <- .retry_request(url, params = params, headers = headers)
    .wehoop_stop_for_http_status(res)

    json <- res %>%
      .resp_text() %>%
      jsonlite::fromJSON(simplifyVector = TRUE)

    return(json)
  }

wnba_headers_params <- function(
    origin = "https://stats.wnba.com",
    referer="https://www.wnba.com/"){
  headers <- c(
    `Host` = 'stats.wnba.com',
    `User-Agent` = 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_10_5) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/45.0.2454.101 Safari/537.36',
    `Accept` = 'application/json, text/plain, */*',
    `Accept-Language` = 'en-US,en;q=0.5',
    `Accept-Encoding` = 'gzip, deflate, br',
    `x-nba-stats-origin` = 'stats',
    `x-nba-stats-token` = 'true',
    `Connection` = 'keep-alive',
    `Origin` = origin,
    `Referer` = referer,
    `Pragma` = 'no-cache',
    `Cache-Control` = 'no-cache'
  )
  return(headers)
}

#' @title
#' **Retry http request with optional proxy**
#' @description
#' This is a thin wrapper on `httr2::req_retry()` via the internal
#' `.retry_request()` helper. It applies the WNBA Stats API headers (origin,
#' referer, x-nba-stats-* tokens) and decodes the JSON response.
#' @param url Request url
#' @param params list of params
#' @param origin Origin url
#' @param referer Referer url
#' @param proxy Optional proxy config. `NULL` (default) lets libcurl honor
#'   the standard `http_proxy` / `https_proxy` / `no_proxy` environment
#'   variables. A single URL string (e.g. `"http://host:port"`) is forwarded
#'   to `httr2::req_proxy(url = proxy)`. A named list is spread as keyword
#'   args into `httr2::req_proxy()` (`url`, `port`, `username`, `password`,
#'   `auth`) for full control over authenticated proxies.
#' @param ... currently unused (preserved for backwards compatibility).
#' @keywords internal
request_with_proxy <- function(url,
                               params = list(),
                               origin = "https://stats.wnba.com",
                               referer = "https://www.wnba.com/",
                               proxy = NULL,
                               ...){
  headers <- c(
    `Host` = 'stats.wnba.com',
    `User-Agent` = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:72.0) Gecko/20100101 Firefox/72.0',
    `Accept` = 'application/json, text/plain, */*',
    `Accept-Language` = 'en-US,en;q=0.5',
    `Accept-Encoding` = 'gzip, deflate, br',
    `x-nba-stats-origin` = 'stats',
    `x-nba-stats-token` = 'true',
    `Connection` = 'keep-alive',
    `Origin` = origin,
    `Referer` = referer,
    `Pragma` = 'no-cache',
    `Cache-Control` = 'no-cache'
  )

  resp <- .retry_request(url, params = params, headers = headers, proxy = proxy)
  .wehoop_stop_for_http_status(resp)

  json <- resp %>%
    .resp_text() %>%
    jsonlite::fromJSON()

  return(json)
}

# Browser headers for the WNBA CDN wrappers (wnba_live_pbp, wnba_live_boxscore,
# wnba_schedule, wnba_todays_scoreboard), mirroring hoopR's .nba_cdn_headers().
# Probed 2026-09-29 from a residential IP (Windows R 4.6.1) on cdn.wnba.com and
# cdn.nba.com, over HTTP/2 and HTTP/1.1:
# - No browser headers: 403 "Access Denied" on both hosts and protocols.
# - The previous five-header set (a Chrome/120 User-Agent, Accept,
#   Accept-Language, Origin, Referer): the JSON over HTTP/2 only. Over HTTP/1.1
#   cdn.nba.com answered 403 and cdn.wnba.com a 200 HTML page, not the JSON.
# - This set, which adds the client hints (sec-ch-*) and fetch metadata
#   (Sec-Fetch-*): the JSON on both hosts over both protocols.
# Chrome 140. To move to another version, copy the WHOLE sec-ch-ua value from a
# real Chrome of the User-Agent's major version: Chromium derives the
# placeholder brand and the brand order from the major version.
.wnba_cdn_headers <- function() {
  c(
    `sec-ch-ua` = '"Chromium";v="140", "Not=A?Brand";v="24", "Google Chrome";v="140"',
    `sec-ch-ua-mobile` = "?0",
    `sec-ch-ua-platform` = '"Windows"',
    `User-Agent` = paste0(
      "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 ",
      "(KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36"),
    `Accept` = "application/json, text/plain, */*",
    `Origin` = "https://www.wnba.com",
    `Sec-Fetch-Site` = "same-site",
    `Sec-Fetch-Mode` = "cors",
    `Sec-Fetch-Dest` = "empty",
    `Referer` = "https://www.wnba.com/",
    `Accept-Language` = "en-US,en;q=0.9"
  )
}

wnba_live_endpoint <- function(endpoint){
  base_url = paste0("https://cdn.wnba.com/static/json/liveData/", endpoint)
  return(base_url)
}

wnba_endpoint <- function(endpoint){
  all_endpoints = c(
    'alltimeleadersgrids',
    'assistleaders',
    'assisttracker',
    'boxscoreadvancedv2',
    'boxscoreadvancedv3',
    'boxscoredefensive',
    'boxscorefourfactorsv2',
    'boxscorefourfactorsv3',
    'boxscorematchups',
    'boxscorematchupsv3',
    'boxscoremiscv2',
    'boxscoremiscv3',
    'boxscoreplayertrackv2',
    'boxscoreplayertrackv3',
    'boxscorescoringv2',
    'boxscorescoringv3',
    'boxscoresimilarityscore',
    'boxscoresummaryv2',
    'boxscoresummaryv3',
    'boxscoretraditionalv2',
    'boxscoretraditionalv3',
    'boxscoreusagev2',
    'boxscoreusagev3',
    'commonallplayers',
    'commonplayerinfo',
    'commonplayoffseries',
    'commonteamroster',
    'commonteamyears',
    'cumestatsplayer',
    'cumestatsplayergames',
    'cumestatsteam',
    'cumestatsteamgames',
    'defensehub',
    'draftboard',
    'draftcombinedrillresults',
    'draftcombinenonstationaryshooting',
    'draftcombineplayeranthro',
    'draftcombinespotshooting',
    'draftcombinestats',
    'drafthistory',
    'fantasywidget',
    'franchisehistory',
    'franchiseleaders',
    'franchiseplayers',
    'gamerotation',
    'glalumboxscoresimilarityscore',
    'gravityleaders',
    'homepageleaders',
    'homepagev2',
    'infographicfanduelplayer',
    'leaderstiles',
    'leaguedashlineups',
    'leaguedashplayerbiostats',
    'leaguedashplayerclutch',
    'leaguedashplayerptshot',
    'leaguedashplayershotlocations',
    'leaguedashplayerstats',
    'leaguedashptdefend',
    'leaguedashptstats',
    'leaguedashptteamdefend',
    'leaguedashteamclutch',
    'leaguedashoppptshot',
    'leaguedashteamptshot',
    'leaguedashteamshotlocations',
    'leaguedashteamstats',
    'leaguegamefinder',
    'leaguegamelog',
    'leagueleaders',
    'leaguelineupviz',
    'leagueplayerondetails',
    'leagueseasonmatchups',
    'leaguestandings',
    'leaguestandingsv3',
    'matchupsrollup',
    'playbyplay',
    'playbyplayv2',
    'playbyplayv3',
    'playerawards',
    'playercareerbycollege',
    'playercareerbycollegerollup',
    'playercareerstats',
    'playercompare',
    'playerdashptpass',
    'playerdashptreb',
    'playerdashptshotdefend',
    'playerdashptshots',
    'playerdashboardbyclutch',
    'playerdashboardbygamesplits',
    'playerdashboardbygeneralsplits',
    'playerdashboardbylastngames',
    'playerdashboardbyopponent',
    'playerdashboardbyshootingsplits',
    'playerdashboardbyteamperformance',
    'playerdashboardbyyearoveryear',
    'playerestimatedmetrics',
    'playerfantasyprofile',
    'playerfantasyprofilebargraph',
    'playergamelog',
    'playergamelogs',
    'playergamestreakfinder',
    'playernextngames',
    'playerprofilev2',
    'playervsplayer',
    'playoffpicture',
    'scoreboard',
    'scoreboardv2',
    'shotchartdetail',
    'shotchartleaguewide',
    'shotchartlineupdetail',
    'shotqualityleaders',
    'synergyplaytypes',
    'teamandplayersvsplayers',
    'teamdashlineups',
    'teamdashptpass',
    'teamdashptreb',
    'teamdashptshots',
    'teamdashboardbyclutch',
    'teamdashboardbygamesplits',
    'teamdashboardbygeneralsplits',
    'teamdashboardbylastngames',
    'teamdashboardbyopponent',
    'teamdashboardbyshootingsplits',
    'teamdashboardbyteamperformance',
    'teamdashboardbyyearoveryear',
    'teamdetails',
    'teamestimatedmetrics',
    'teamgamelog',
    'teamgamelogs',
    'teamgamestreakfinder',
    'teamhistoricalleaders',
    'teaminfocommon',
    'teamplayerdashboard',
    'teamplayeronoffdetails',
    'teamplayeronoffsummary',
    'teamvsplayer',
    'teamyearbyyearstats',
    'videodetails',
    'videoevents',
    'videostatus',
    'winprobabilitypbp'
  )
  base_url = paste0("https://stats.wnba.com/stats/", endpoint)
  return(base_url)
}


#' Map stats.wnba.com result sets to a named list of tibbles
#'
#' Handles `resultSets` (an array of sets) and `resultSet` (one set object,
#' whose `headers` is a vector and `rowSet` a matrix). `{}` gives `list()`.
#' @param resp A response parsed by `jsonlite::fromJSON()`.
#' @keywords internal
#' @noRd
wnba_stats_map_result_sets <- function(resp) {
  sets <- if ("resultSets" %in% names(resp)) resp$resultSets else resp$resultSet
  if (!is.data.frame(sets) && length(sets$name) == 1L) {
    sets <- list(name = sets$name, headers = list(sets$headers), rowSet = list(sets$rowSet))
  }
  df_list <- purrr::map(seq_along(sets$name), function(x) {
    .wnba_result_set_tibble(sets$rowSet[[x]], sets$headers[[x]])
  })
  names(df_list) <- sets$name
  df_list
}

# Headers the API spells two ways for the same column, mapped to the spelling
# the returns tables document. The `SeasonHighs` / `CareerHighs` sets of
# `playerprofilev2` and `playercareerstats` carry `GAME_ID` + `STAT_VALUE` for a
# player with games that season, and an older layout with no `GAME_ID` and
# `STATS_VALUE` otherwise (e.g. `SeasonHighs` for a retired player).
.wnba_header_aliases <- c(STATS_VALUE = "STAT_VALUE")

#' One result set as a tibble
#'
#' A set with headers but no rows keeps its columns: a 0-row tibble of
#' character columns (the type a filled set parses to) named by `headers`.
#' Alternate header spellings in `.wnba_header_aliases` are renamed to the
#' documented ones, unless the set already sends the documented spelling.
#' @param rows The set's `rowSet`.
#' @param headers The set's column names.
#' @keywords internal
#' @noRd
.wnba_result_set_tibble <- function(rows, headers) {
  headers <- as.character(unlist(headers))
  alias <- headers %in% names(.wnba_header_aliases) &
    !(.wnba_header_aliases[headers] %in% headers)
  headers[alias] <- unname(.wnba_header_aliases[headers[alias]])
  if (length(rows) == 0L) {
    data <- rep(list(character()), length(headers))
    names(data) <- headers
    return(dplyr::as_tibble(data, .name_repair = "minimal"))
  }
  data <- rows %>%
    data.frame(stringsAsFactors = FALSE) %>%
    dplyr::as_tibble()
  colnames(data) <- headers
  data
}


pad_id <- function(id = 1012100001) {
  zeros <- 10 - nchar(id)

  if (zeros == 0) {
    return(as.character(id))
  }

  start <- strrep("0", zeros)
  paste0(start, id)
}


.ncaa_headers <- function(url){
  # `stats.ncaa.org` started blocking the previous Chrome/110 user-agent
  # with HTTP 403. Bumped to a recent Chrome and added the Sec-Fetch-* and
  # Upgrade-Insecure-Requests headers a real browser sends so the request
  # looks like an interactive page load. Also drop the explicit `Host`
  # entry — httr2 sets it from the URL and a duplicate trips some CDNs.
  headers <- c(
    `User-Agent` = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Safari/537.36',
    `Accept` = 'text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,*/*;q=0.8',
    `Accept-Language` = 'en-US,en;q=0.9',
    `Accept-Encoding` = 'gzip, deflate, br',
    `Cache-Control` = 'no-cache',
    `Pragma` = 'no-cache',
    `Upgrade-Insecure-Requests` = '1',
    `Sec-Fetch-Dest` = 'document',
    `Sec-Fetch-Mode` = 'navigate',
    `Sec-Fetch-Site` = 'none',
    `Sec-Fetch-User` = '?1',
    `sec-ch-ua` = '"Chromium";v="130", "Google Chrome";v="130", "Not?A_Brand";v="99"',
    `sec-ch-ua-mobile` = '?0',
    `sec-ch-ua-platform` = '"Windows"'
  )
  return(headers)
}
