# espn_basketball_athlete_helpers.R
# Internal helpers shared by WBB and WNBA athlete endpoint wrappers.
# Each helper accepts league = "wnba" or league = "womens-college-basketball".
# None of these functions are exported.

# ---------------------------------------------------------------------------
# .espn_basketball_athlete_info  (2.1)
# site-v2 /athletes/{athlete_id}
# Returns named list: Bio, Team, Position, Status, College, Draft
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball athlete info
#'
#' Fetches
#' `sports.core.api.espn.com/v2/sports/basketball/leagues/{league}/athletes/{athlete_id}`
#' and returns a named list of tibbles: `Bio`, `Team`, `Position`, `Status`,
#' `College`, `Draft`. The legacy `site.api.espn.com/apis/site/v2/...` path
#' was discontinued and now 404s for both leagues.
#'
#' @param league character. `"wnba"` or `"womens-college-basketball"`.
#' @param athlete_id character or numeric. ESPN athlete identifier.
#' @param ... Unused; absorbed for forward compatibility.
#' @return Named list of data frames.
#' @noRd
.espn_basketball_athlete_info <- function(league, athlete_id, ...) {
  .espn_bball_validate_league(league)
  .args <- list(league = league, athlete_id = athlete_id)

  result <- list()

  url <- paste0(
    "https://sports.core.api.espn.com/v2/sports/basketball/leagues/",
    league,
    "/athletes/",
    athlete_id
  )

  tryCatch(
    expr = .wehoop_with_warnings(".espn_basketball_athlete_info", {
      res <- .retry_request(url)
      check_status(res)
      raw <- res %>% .resp_text() %>% jsonlite::fromJSON(simplifyDataFrame = TRUE)

      ath <- raw[["athlete"]] %||% raw

      # Helper: extract a 1-row data.frame of selected keys from either a
      # data.frame (legacy site.api shape) or a named list (current core.api
      # shape). Skips list-valued fields ($ref siblings, etc.).
      .extract_row <- function(obj, keep) {
        if (is.null(obj)) return(data.frame(stringsAsFactors = FALSE))
        if (is.data.frame(obj)) {
          cols <- intersect(keep, colnames(obj))
          if (length(cols) == 0) return(data.frame(stringsAsFactors = FALSE))
          return(as.data.frame(obj[cols], stringsAsFactors = FALSE))
        }
        if (is.list(obj)) {
          present <- intersect(keep, names(obj))
          scalars <- Filter(function(v) length(v) == 1 && !is.list(v), obj[present])
          if (length(scalars) == 0) return(data.frame(stringsAsFactors = FALSE))
          return(as.data.frame(scalars, stringsAsFactors = FALSE))
        }
        data.frame(stringsAsFactors = FALSE)
      }

      # ---------- Bio ----------
      bio_keep <- c(
        "id", "uid", "guid", "firstName", "lastName", "fullName",
        "displayName", "shortName", "weight", "displayWeight",
        "height", "displayHeight", "age", "dateOfBirth",
        "debutYear", "jersey", "active"
      )
      bio_data <- as.list(.extract_row(ath, bio_keep))
      hs <- ath[["headshot"]]
      if (!is.null(hs)) {
        bio_data[["headshot_href"]] <- if (is.data.frame(hs)) hs[["href"]][[1]] %||% NA_character_
                                       else hs[["href"]] %||% NA_character_
      }
      bp <- ath[["birthPlace"]]
      if (!is.null(bp)) {
        get_bp <- function(k) {
          v <- if (is.data.frame(bp)) bp[[k]][[1]] else bp[[k]]
          v %||% NA_character_
        }
        bio_data[["birth_city"]]    <- get_bp("city")
        bio_data[["birth_state"]]   <- get_bp("state")
        bio_data[["birth_country"]] <- get_bp("country")
      }
      result[["Bio"]] <- data.frame(bio_data, stringsAsFactors = FALSE) %>%
        dplyr::as_tibble() %>%
        janitor::clean_names() %>%
        make_wehoop_data(
          paste0("ESPN ", toupper(league), " Athlete Bio from ESPN.com"),
          Sys.time()
        )

      # ---------- Team ----------
      team_keep <- c("id", "uid", "slug", "abbreviation", "displayName",
                     "shortDisplayName", "name", "location", "color", "$ref")
      team_df <- .extract_row(ath[["team"]], team_keep)
      # Rename "$ref" -> "ref" before clean_names() to avoid problematic glyph
      if ("$ref" %in% colnames(team_df)) {
        names(team_df)[names(team_df) == "$ref"] <- "ref"
      }
      result[["Team"]] <- team_df %>%
        dplyr::as_tibble() %>%
        janitor::clean_names() %>%
        make_wehoop_data(
          paste0("ESPN ", toupper(league), " Athlete Team from ESPN.com"),
          Sys.time()
        )

      # ---------- Position ----------
      pos_keep <- c("id", "name", "displayName", "abbreviation", "leaf")
      result[["Position"]] <- .extract_row(ath[["position"]], pos_keep) %>%
        dplyr::as_tibble() %>%
        janitor::clean_names() %>%
        make_wehoop_data(
          paste0("ESPN ", toupper(league), " Athlete Position from ESPN.com"),
          Sys.time()
        )

      # ---------- Status ----------
      stat_keep <- c("id", "name", "type", "abbreviation")
      result[["Status"]] <- .extract_row(ath[["status"]], stat_keep) %>%
        dplyr::as_tibble() %>%
        janitor::clean_names() %>%
        make_wehoop_data(
          paste0("ESPN ", toupper(league), " Athlete Status from ESPN.com"),
          Sys.time()
        )

      # ---------- College ----------
      coll_keep <- c("id", "mascot", "name", "shortName", "abbrev", "$ref")
      college_df <- .extract_row(ath[["college"]], coll_keep)
      if ("$ref" %in% colnames(college_df)) {
        names(college_df)[names(college_df) == "$ref"] <- "ref"
      }
      result[["College"]] <- college_df %>%
        dplyr::as_tibble() %>%
        janitor::clean_names() %>%
        make_wehoop_data(
          paste0("ESPN ", toupper(league), " Athlete College from ESPN.com"),
          Sys.time()
        )

      # ---------- Draft ----------
      draft_df <- data.frame(stringsAsFactors = FALSE)
      d_obj <- ath[["draft"]]
      if (!is.null(d_obj) && (is.list(d_obj) || is.data.frame(d_obj))) {
        get_d <- function(k) {
          v <- if (is.data.frame(d_obj)) d_obj[[k]][[1]] else d_obj[[k]]
          if (is.null(v) || is.list(v)) NA_character_ else as.character(v)
        }
        draft_df <- data.frame(
          year      = get_d("year"),
          round     = get_d("round"),
          selection = get_d("selection"),
          display_text = get_d("displayText"),
          stringsAsFactors = FALSE
        )
      }
      result[["Draft"]] <- draft_df %>%
        dplyr::as_tibble() %>%
        janitor::clean_names() %>%
        make_wehoop_data(
          paste0("ESPN ", toupper(league), " Athlete Draft from ESPN.com"),
          Sys.time()
        )
    }),
    error = function(e) .report_api_error(
      e,
      hint = paste0("Failed to retrieve ESPN ", league,
                    " athlete info for athlete_id=", athlete_id),
      args = .args
    ),
    finally = {}
  )
  return(result)
}

# ---------------------------------------------------------------------------
# .espn_basketball_athlete_overview  (2.2)
# web-common-v3 /athletes/{athlete_id}/overview?season={year}
# Returns named list: Statistics, NextGame, Last5Games, Headlines, FantasyOutlook
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball athlete overview
#'
#' Fetches
#' `site.web.api.espn.com/apis/common/v3/sports/basketball/{league}/athletes/{athlete_id}/overview`
#' and returns a named list of tibbles.
#'
#' @param league character.
#' @param athlete_id character or numeric.
#' @param season numeric. Season year.
#' @param ... Unused.
#' @return Named list of data frames.
#' @noRd
.espn_basketball_athlete_overview <- function(league, athlete_id, season, ...) {
  .espn_bball_validate_league(league)
  .args <- list(league = league, athlete_id = athlete_id, season = season)

  result <- list()

  url <- paste0(
    "https://site.web.api.espn.com/apis/common/v3/sports/basketball/",
    league,
    "/athletes/",
    athlete_id,
    "/overview?season=",
    season
  )
  as_part <- function(df, part) {
    dplyr::as_tibble(df) %>%
      janitor::clean_names() %>%
      make_wehoop_data(
        paste0("ESPN ", toupper(league), " Athlete Overview ", part, " from ESPN.com"),
        Sys.time()
      )
  }

  tryCatch(
    expr = .wehoop_with_warnings(".espn_basketball_athlete_overview", {
      res <- .retry_request(url)
      check_status(res)
      raw <- res %>% .resp_text() %>% jsonlite::fromJSON(simplifyDataFrame = TRUE)

      # ---------- Statistics: one row per split (season, career) ----------
      stats_df <- data.frame(stringsAsFactors = FALSE)
      splits <- raw[["statistics"]][["splits"]]
      if (is.data.frame(splits) && nrow(splits) > 0) {
        stats_df <- dplyr::bind_cols(
          dplyr::tibble(split_name = as.character(splits[["displayName"]])),
          .espn_stat_table(raw[["statistics"]][["names"]], splits[["stats"]])
        )
      }
      result[["Statistics"]] <- as_part(stats_df, "Statistics")

      # ---------- NextGame ----------
      next_df <- data.frame(stringsAsFactors = FALSE)
      # the game itself sits under the league it belongs to
      ng_raw <- raw[["nextGame"]][["league"]][["events"]]
      if (is.data.frame(ng_raw) && nrow(ng_raw) > 0) {
        next_df <- dplyr::select(ng_raw, dplyr::any_of(c("id", "date", "name", "shortName")))
      }
      result[["NextGame"]] <- as_part(next_df, "NextGame")

      # ---------- Last5Games: the game log of the most recent games ----------
      last5_df <- data.frame(stringsAsFactors = FALSE)
      recent <- raw[["gameLog"]]
      if (length(recent[["events"]]) > 0) {
        last5_df <- .espn_gamelog_games(recent[["events"]])
        lines <- recent[["statistics"]]
        played <- if (is.data.frame(lines)) lines[["events"]][[1]]
        if (is.data.frame(played) && nrow(played) > 0) {
          last5_df <- dplyr::left_join(
            last5_df,
            dplyr::bind_cols(
              dplyr::tibble(event_id = as.character(played[["eventId"]])),
              .espn_stat_table(lines[["names"]][[1]], played[["stats"]])
            ),
            by = "event_id"
          )
        }
        last5_df <- dplyr::arrange(last5_df, dplyr::desc(.data$game_date))
      }
      result[["Last5Games"]] <- as_part(last5_df, "Last5Games")

      # ---------- Headlines ----------
      hdl_df <- data.frame(stringsAsFactors = FALSE)
      hdl_raw <- raw[["news"]]
      if (is.data.frame(hdl_raw) && nrow(hdl_raw) > 0) {
        hdl_keep <- c("headline", "description", "published", "byline", "type")
        hdl_df <- dplyr::select(hdl_raw, dplyr::any_of(hdl_keep))
      }
      result[["Headlines"]] <- as_part(hdl_df, "Headlines")

      # ---------- FantasyOutlook ----------
      fant_df <- data.frame(stringsAsFactors = FALSE)
      fantasy <- raw[["fantasy"]]
      if (length(fantasy) > 0) {
        fantasy_number <- function(field) {
          suppressWarnings(as.numeric(fantasy[[field]] %||% NA_character_))
        }
        fant_df <- data.frame(
          outlook       = as.character(fantasy[["projection"]] %||% NA_character_),
          draft_rank    = fantasy_number("draftRank"),
          position_rank = fantasy_number("positionRank"),
          percent_owned = fantasy_number("percentOwned"),
          last7_days    = fantasy_number("last7Days"),
          stringsAsFactors = FALSE
        )
      }
      result[["FantasyOutlook"]] <- as_part(fant_df, "FantasyOutlook")
    }),
    error = function(e) .report_api_error(
      e,
      hint = paste0("Failed to retrieve ESPN ", league,
                    " athlete overview for athlete_id=", athlete_id,
                    ", season=", season),
      args = .args
    ),
    finally = {}
  )
  return(result)
}

# ---------------------------------------------------------------------------
# .espn_basketball_athlete_stats  (2.3)
# web-common-v3 /athletes/{athlete_id}/stats?season={year}
# Returns named list per category: General, Offensive, Defensive, Rebounding,
#   Shooting, Misc
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball athlete stats
#'
#' Fetches
#' `site.web.api.espn.com/apis/common/v3/sports/basketball/{league}/athletes/{athlete_id}/stats`
#' and returns a single wide tibble: one row per (athlete_id, season, team)
#' with the per-category stats spread across prefixed columns
#' (`avg_*` season averages, `tot_*` season totals, `misc_*` miscellaneous
#' totals). ESPN supplies each category's positional stat keys in a parallel
#' `names` array, which we use to label the stat values.
#'
#' @param league character.
#' @param athlete_id character or numeric.
#' @param season numeric.
#' @param ... Unused.
#' @return A wide `wehoop_data` tibble (one row per athlete-season-team).
#' @noRd
.espn_basketball_athlete_stats <- function(league, athlete_id, season, ...) {
  .espn_bball_validate_league(league)
  .args <- list(league = league, athlete_id = athlete_id, season = season)

  desc <- paste0("ESPN ", toupper(league), " Athlete Stats from ESPN.com")
  result <- data.frame() %>%
    dplyr::as_tibble() %>%
    make_wehoop_data(desc, Sys.time())

  url <- paste0(
    "https://site.web.api.espn.com/apis/common/v3/sports/basketball/",
    league, "/athletes/", athlete_id, "/stats?season=", season
  )

  # Short, stable column prefixes per ESPN category name. Unknown categories
  # fall back to a cleaned version of their own name.
  prefix_for <- function(nm) {
    switch(tolower(nm),
      "averages"      = "avg",
      "totals"        = "tot",
      "miscellaneous" = "misc",
      janitor::make_clean_names(nm))
  }

  tryCatch(
    expr = .wehoop_with_warnings(".espn_basketball_athlete_stats", {
      res <- .retry_request(url)
      check_status(res)
      raw <- res %>% .resp_text() %>% jsonlite::fromJSON(simplifyDataFrame = TRUE)

      cats <- raw[["categories"]] %||% raw[["statCategories"]]
      if (is.null(cats) || !is.data.frame(cats) || nrow(cats) == 0) {
        return(result)
      }

      per_cat <- list()
      for (i in seq_len(nrow(cats))) {
        cat_name   <- as.character(cats[["name"]][[i]] %||% paste0("category", i))
        pfx        <- prefix_for(cat_name)
        stat_keys  <- cats[["names"]][[i]] %||% character(0)
        st         <- cats[["statistics"]][[i]]
        if (is.null(st) || !is.data.frame(st) || nrow(st) == 0) next

        # `stats` holds one character vector per row, in the order of `stat_keys`
        vals <- st[["stats"]]
        if (is.null(vals)) next
        stat_df <- .espn_stat_table(stat_keys, vals)
        if (ncol(stat_df) == 0) next
        names(stat_df) <- paste0(pfx, "_", names(stat_df))

        # Flatten the row-level meta (season is a nested {year, displayName}).
        season_col <- st[["season"]]
        season_yr  <- if (is.data.frame(season_col)) season_col[["year"]]
                      else suppressWarnings(as.integer(season_col))
        meta <- dplyr::tibble(
          season       = as.integer(season_yr %||% NA_integer_),
          team_id      = as.character(st[["teamId"]] %||% st[["team_id"]] %||% NA),
          team_slug    = as.character(st[["teamSlug"]] %||% st[["team_slug"]] %||% NA)
        )
        per_cat[[length(per_cat) + 1L]] <- dplyr::bind_cols(meta, stat_df)
      }

      if (length(per_cat) == 0L) return(result)

      # Merge categories on the shared (season, team) grain.
      join_keys <- c("season", "team_id", "team_slug")
      wide <- Reduce(function(a, b) {
        dplyr::full_join(a, b, by = intersect(join_keys, intersect(names(a), names(b))))
      }, per_cat)

      result <- wide %>%
        dplyr::mutate(athlete_id = as.character(athlete_id)) %>%
        dplyr::relocate(dplyr::any_of(c("athlete_id", "season", "team_id", "team_slug"))) %>%
        dplyr::arrange(dplyr::across(dplyr::any_of("season"))) %>%
        make_wehoop_data(desc, Sys.time())
    }),
    error = function(e) .report_api_error(
      e,
      hint = paste0("Failed to retrieve ESPN ", league,
                    " athlete stats for athlete_id=", athlete_id,
                    ", season=", season),
      args = .args
    ),
    finally = {}
  )
  return(result)
}

# ---------------------------------------------------------------------------
# .espn_basketball_athlete_gamelog  (2.4)
# web-common-v3 /athletes/{athlete_id}/gamelog?season={year}
# Returns single tibble (one row per game)
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball athlete gamelog
#'
#' Fetches
#' `site.web.api.espn.com/apis/common/v3/sports/basketball/{league}/athletes/{athlete_id}/gamelog`
#' and returns a single tidy tibble (one row per game).
#'
#' @param league character.
#' @param athlete_id character or numeric.
#' @param season numeric.
#' @param ... Unused.
#' @return A tibble.
#' @noRd
.espn_basketball_athlete_gamelog <- function(league, athlete_id, season, ...) {
  .espn_bball_validate_league(league)
  .args <- list(league = league, athlete_id = athlete_id, season = season)

  desc <- paste0("ESPN ", toupper(league), " Athlete Gamelog from ESPN.com")
  result <- dplyr::as_tibble(data.frame())

  url <- paste0(
    "https://site.web.api.espn.com/apis/common/v3/sports/basketball/",
    league,
    "/athletes/",
    athlete_id,
    "/gamelog?season=",
    season
  )

  tryCatch(
    expr = .wehoop_with_warnings(".espn_basketball_athlete_gamelog", {
      res <- .retry_request(url)
      check_status(res)
      raw <- res %>% .resp_text() %>% jsonlite::fromJSON(simplifyDataFrame = TRUE)

      # `events` describes each game; the player's line in it sits under
      # `seasonTypes`, in the order of the top-level `names`.
      if (length(raw[["events"]]) > 0) {
        result <- .espn_gamelog_games(raw[["events"]]) %>%
          dplyr::left_join(
            .espn_gamelog_stats(raw[["seasonTypes"]], raw[["names"]]),
            by = "event_id"
          ) %>%
          make_wehoop_data(desc, Sys.time())
      }
    }),
    error = function(e) .report_api_error(
      e,
      hint = paste0("Failed to retrieve ESPN ", league,
                    " athlete gamelog for athlete_id=", athlete_id,
                    ", season=", season),
      args = .args
    ),
    finally = {}
  )
  result <- .echo_identity(result, athlete_id = athlete_id, season = season)
  return(result)
}

# ---------------------------------------------------------------------------
# .espn_basketball_athlete_splits  (2.5)
# web-common-v3 /athletes/{athlete_id}/splits?season={year}
# Returns single tibble (long-format splits)
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball athlete splits
#'
#' Fetches
#' `site.web.api.espn.com/apis/common/v3/sports/basketball/{league}/athletes/{athlete_id}/splits`
#' and returns a single long-format tibble.
#'
#' @param league character.
#' @param athlete_id character or numeric.
#' @param season numeric.
#' @param ... Unused.
#' @return A tibble.
#' @noRd
.espn_basketball_athlete_splits <- function(league, athlete_id, season, ...) {
  .espn_bball_validate_league(league)
  .args <- list(league = league, athlete_id = athlete_id, season = season)

  desc <- paste0("ESPN ", toupper(league), " Athlete Splits from ESPN.com")
  result <- dplyr::as_tibble(data.frame())

  url <- paste0(
    "https://site.web.api.espn.com/apis/common/v3/sports/basketball/",
    league,
    "/athletes/",
    athlete_id,
    "/splits?season=",
    season
  )

  tryCatch(
    expr = .wehoop_with_warnings(".espn_basketball_athlete_splits", {
      res <- .retry_request(url)
      check_status(res)
      raw <- res %>% .resp_text() %>% jsonlite::fromJSON(simplifyDataFrame = TRUE)

      categories <- raw[["splitCategories"]]
      if (is.data.frame(categories) && nrow(categories) > 0) {
        rows <- lapply(seq_len(nrow(categories)), function(i) {
          splits <- categories[["splits"]][[i]]
          if (!is.data.frame(splits) || nrow(splits) == 0) return(NULL)
          dplyr::bind_cols(
            dplyr::tibble(
              category           = as.character(categories[["displayName"]][i]),
              split_name         = as.character(splits[["displayName"]]),
              split_abbreviation = as.character(splits[["abbreviation"]])
            ),
            .espn_stat_table(raw[["names"]], splits[["stats"]])
          )
        })
        result <- dplyr::bind_rows(rows) %>%
          make_wehoop_data(desc, Sys.time())
      }
    }),
    error = function(e) .report_api_error(
      e,
      hint = paste0("Failed to retrieve ESPN ", league,
                    " athlete splits for athlete_id=", athlete_id,
                    ", season=", season),
      args = .args
    ),
    finally = {}
  )
  result <- .echo_identity(result, athlete_id = athlete_id, season = season)
  return(result)
}

# ---------------------------------------------------------------------------
# .espn_basketball_athlete_eventlog  (2.6)
# core-v2 /athletes/{athlete_id}/eventlog?season={year}
# Returns single tibble; $ref URLs returned as character columns, not resolved
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball athlete eventlog
#'
#' Fetches
#' `sports.core.api.espn.com/v2/sports/basketball/leagues/{league}/athletes/{athlete_id}/eventlog`
#' and returns a single tidy tibble. Per-event `statistics.$ref` URLs are
#' returned as a character column `statistics_ref` -- they are NOT resolved.
#'
#' @param league character.
#' @param athlete_id character or numeric.
#' @param season numeric.
#' @param ... Unused.
#' @return A tibble.
#' @noRd
.espn_basketball_athlete_eventlog <- function(league, athlete_id, season, ...) {
  .espn_bball_validate_league(league)
  .args <- list(league = league, athlete_id = athlete_id, season = season)

  desc <- paste0("ESPN ", toupper(league), " Athlete Eventlog from ESPN.com")
  result <- dplyr::as_tibble(data.frame())

  # Eventlog is scoped under /seasons/{year}/athletes/{id}/eventlog;
  # the flat /athletes/{id}/eventlog?season= form 404s. Without `limit` ESPN
  # sends the first 25 games only.
  url <- paste0(
    "https://sports.core.api.espn.com/v2/sports/basketball/leagues/",
    league,
    "/seasons/", as.integer(season),
    "/athletes/", athlete_id,
    "/eventlog?limit=1000"
  )

  tryCatch(
    expr = .wehoop_with_warnings(".espn_basketball_athlete_eventlog", {
      res <- .retry_request(url)
      check_status(res)
      raw <- res %>% .resp_text() %>% jsonlite::fromJSON(simplifyDataFrame = TRUE)

      games <- raw[["events"]][["items"]]
      if (is.data.frame(games) && nrow(games) > 0) {
        ref_of <- function(field) {
          as.character(games[[field]][["$ref"]] %||% rep(NA_character_, nrow(games)))
        }
        # a game names its team by id; the links are in a separate object
        team_refs <- vapply(raw[["teams"]], function(team) {
          as.character(team[["team"]][["$ref"]] %||% NA_character_)
        }, character(1))

        result <- dplyr::tibble(
          event_ref       = ref_of("event"),
          competition_ref = ref_of("competition"),
          team_ref        = unname(team_refs[as.character(games[["teamId"]])]),
          statistics_ref  = ref_of("statistics")
        ) %>%
          dplyr::bind_cols(games[vapply(games, is.atomic, logical(1))]) %>%
          janitor::clean_names() %>%
          make_wehoop_data(desc, Sys.time())
      }
    }),
    error = function(e) .report_api_error(
      e,
      hint = paste0("Failed to retrieve ESPN ", league,
                    " athlete eventlog for athlete_id=", athlete_id,
                    ", season=", season),
      args = .args
    ),
    finally = {}
  )
  result <- .echo_identity(result, athlete_id = athlete_id, season = season)
  return(result)
}

# ---------------------------------------------------------------------------
# .espn_basketball_athlete_awards  (2.7)
# core-v2 /athletes/{athlete_id}/awards
# Returns single tibble; often empty
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball athlete awards
#'
#' Fetches
#' `sports.core.api.espn.com/v2/sports/basketball/leagues/{league}/athletes/{athlete_id}/awards`
#' and returns a single tidy tibble. This endpoint is sparse; many athletes
#' return no data, in which case an empty tibble with canonical columns is
#' returned.
#'
#' @param league character.
#' @param athlete_id character or numeric.
#' @param ... Unused.
#' @return A tibble with columns `season`, `award_id`, `name`, `description`,
#'   `date`, `type`.
#' @noRd
.espn_basketball_athlete_awards <- function(league, athlete_id, ...) {
  .espn_bball_validate_league(league)
  .args <- list(league = league, athlete_id = athlete_id)

  desc <- paste0("ESPN ", toupper(league), " Athlete Awards from ESPN.com")
  result <- dplyr::tibble(
    season      = character(0),
    award_id    = character(0),
    name        = character(0),
    description = character(0),
    date        = character(0),
    type        = character(0),
    ref_url     = character(0)
  ) %>%
    make_wehoop_data(desc, Sys.time())

  # without `limit` ESPN sends the first 25 awards only
  url <- paste0(
    "https://sports.core.api.espn.com/v2/sports/basketball/leagues/",
    league,
    "/athletes/",
    athlete_id,
    "/awards?limit=1000"
  )

  tryCatch(
    expr = .wehoop_with_warnings(".espn_basketball_athlete_awards", {
      res <- .retry_request(url)
      check_status(res)
      raw <- res %>% .resp_text() %>% jsonlite::fromJSON(simplifyDataFrame = TRUE)

      refs <- as.character(raw[["items"]][["$ref"]])
      if (length(refs) > 0) {
        # ESPN lists links only. An award keeps its id from season to season,
        # so one lookup per award, at its most recent season, names them all.
        award_id <- .espn_ref_id(refs, "awards")
        latest <- refs[match(award_id, award_id)]
        found <- .espn_fetch_refs(latest, "award")
        # ESPN's awards carry no date and no type
        result <- dplyr::tibble(
          season      = .espn_ref_id(refs, "seasons"),
          award_id    = award_id,
          name        = .espn_ref_field(found, latest, "name"),
          description = .espn_ref_field(found, latest, "description"),
          date        = NA_character_,
          type        = NA_character_,
          ref_url     = refs
        ) %>%
          make_wehoop_data(desc, Sys.time())
      }
    }),
    error = function(e) .report_api_error(
      e,
      hint = paste0("Failed to retrieve ESPN ", league,
                    " athlete awards for athlete_id=", athlete_id),
      args = .args
    ),
    finally = {}
  )
  return(result)
}

# ---------------------------------------------------------------------------
# .espn_basketball_athlete_statisticslog  (2.8)
# core-v2 /athletes/{athlete_id}/statisticslog?season={year}
# Returns single tibble
# ---------------------------------------------------------------------------

#' Internal: ESPN basketball athlete statisticslog
#'
#' Fetches
#' `sports.core.api.espn.com/v2/sports/basketball/leagues/{league}/athletes/{athlete_id}/statisticslog`
#' and returns a single tidy tibble.
#'
#' @param league character.
#' @param athlete_id character or numeric.
#' @param season numeric.
#' @param ... Unused.
#' @return A tibble.
#' @noRd
.espn_basketball_athlete_statisticslog <- function(league, athlete_id, season, ...) {
  .espn_bball_validate_league(league)
  .args <- list(league = league, athlete_id = athlete_id, season = season)

  desc <- paste0("ESPN ", toupper(league), " Athlete Statisticslog from ESPN.com")
  result <- dplyr::as_tibble(data.frame())

  # ESPN's core-v2 statisticslog endpoint does NOT accept ?season=YYYY
  # (returns 404). It returns the player's whole career; the season arg is
  # kept on the public wrapper signature for API symmetry only.
  url <- paste0(
    "https://sports.core.api.espn.com/v2/sports/basketball/leagues/",
    league,
    "/athletes/",
    athlete_id,
    "/statisticslog"
  )

  tryCatch(
    expr = .wehoop_with_warnings(".espn_basketball_athlete_statisticslog", {
      res <- .retry_request(url)
      check_status(res)
      raw <- res %>% .resp_text() %>% jsonlite::fromJSON(simplifyDataFrame = TRUE)

      entries <- raw[["entries"]]
      if (is.data.frame(entries) && nrow(entries) > 0) {
        # a season has a "total" line and one line per team played for
        season_id <- .espn_ref_id(entries[["season"]][["$ref"]], "seasons")
        rows <- lapply(seq_len(nrow(entries)), function(i) {
          lines <- entries[["statistics"]][[i]]
          if (!is.data.frame(lines) || nrow(lines) == 0) return(NULL)
          team_ref <- lines[["team"]][["$ref"]] %||% rep(NA_character_, nrow(lines))
          dplyr::tibble(
            season         = as.integer(season_id[i]),
            type           = as.character(lines[["type"]]),
            team_id        = .espn_ref_id(team_ref, "teams"),
            statistics_ref = as.character(lines[["statistics"]][["$ref"]])
          )
        })
        result <- dplyr::bind_rows(rows) %>%
          make_wehoop_data(desc, Sys.time())
      }
    }),
    error = function(e) .report_api_error(
      e,
      hint = paste0("Failed to retrieve ESPN ", league,
                    " athlete statisticslog for athlete_id=", athlete_id,
                    ", season=", season),
      args = .args
    ),
    finally = {}
  )
  result <- .echo_identity(result, athlete_id = athlete_id, season = season)
  return(result)
}
