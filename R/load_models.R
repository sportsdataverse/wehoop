# Model-dataset release loaders, mirroring the wnba_stats_* / ncaa_wbb_*
# loader shape. Backed by the sportsdataverse-py model programs (possession
# engine, player value).
# wnba_player_impact ships csv/parquet/rds -- rds_from_url() is used to match
# the WNBA loader family convention. wbb_player_value / wbb_ratings are
# parquet-only (no csv/rds siblings), so those two use parquet_from_url().

#' @title
#' **Load WNBA player-impact ratings (RAPM / SPM / BPM / DARKO) from the data repo**
#' @rdname load_wbb_player_value
#' @author Saiem Gilani
#' @description Loads season-level WNBA player-impact ratings -- one row per
#'   player, team, season and season type, combining regularized adjusted plus-minus (RAPM),
#'   statistical plus-minus (SPM), box plus-minus (BPM), wins above
#'   replacement (WAR), and a DARKO-style skill/projection pair. Produced by
#'   the sportsdataverse-py NBA/WNBA possession-engine model program; published to the
#'   `wnba_player_impact` release tag as csv/parquet/rds.
#' @param seasons A vector of 4-digit seasons, or `TRUE` for every published
#'   season: 1997 onward for `load_wnba_player_impact()` (WNBA seasons), 2014
#'   onward for `load_wbb_player_value()` and 2009 onward for `load_wbb_ratings()`
#'   (NCAA women's season-ending years, e.g. `2024` for 2023-24), with no gaps.
#'   The upper bound is [most_recent_wnba_stats_season()] /
#'   [most_recent_wbb_season()].
#'   When `seasons` is left at its default and that season's
#'   file is not published yet, the loader reads the newest published season
#'   instead, with a message. An explicit request for an unpublished season
#'   is kept as asked: the read warns and returns an empty frame.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return `load_wnba_player_impact()` returns a `wehoop_data` tibble with one
#'   row per player, team, season and season type (`Regular Season` and
#'   `Playoffs` rows are separate).
#'   Each of the 16 ratings gets an `_n` (sample size), `_rank` and `_pct`
#'   column, computed within each season and season type. The sample gates
#'   are regular-season sized: in the published 1997-2026 files no season has
#'   10 playoff players past a gate, so every playoff `_rank` and `_pct` is
#'   null except `war_rank` and `war_pct`.
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       player_id \tab integer \tab Unique WNBA Stats player identifier. \cr
#'       player_name \tab character \tab Player display name. \cr
#'       team_id \tab integer \tab Unique team identifier. \cr
#'       team_abbreviation \tab character \tab Team abbreviation. \cr
#'       team_name \tab character \tab Full team display name. \cr
#'       teams \tab character \tab Team abbreviation(s) the player appeared for this season. \cr
#'       season \tab integer \tab Season identifier (4-digit year). \cr
#'       season_type \tab character \tab Season portion (e.g. 'Regular Season'). \cr
#'       o_rapm \tab numeric \tab Offensive regularized adjusted plus-minus. \cr
#'       d_rapm \tab numeric \tab Defensive regularized adjusted plus-minus. \cr
#'       rapm \tab numeric \tab Net regularized adjusted plus-minus (o_rapm + d_rapm). \cr
#'       off_poss \tab integer \tab Offensive possessions used in the RAPM fit. \cr
#'       def_poss \tab integer \tab Defensive possessions used in the RAPM fit. \cr
#'       o_adj_rapm \tab numeric \tab Offensive RAPM fitted with a ridge prior toward SPM instead of zero: the previous season's SPM in the regular season, the same season's regular-season SPM in the playoffs. A player with no prior (a first season, or after a gap) is shrunk toward zero. \cr
#'       d_adj_rapm \tab numeric \tab Defensive RAPM fitted with a ridge prior toward SPM instead of zero: the previous season's SPM in the regular season, the same season's regular-season SPM in the playoffs. A player with no prior (a first season, or after a gap) is shrunk toward zero. \cr
#'       adj_rapm \tab numeric \tab Net adjusted RAPM (o_adj_rapm + d_adj_rapm). \cr
#'       ospm \tab numeric \tab Offensive statistical plus-minus (box-score component). \cr
#'       dspm \tab numeric \tab Defensive statistical plus-minus (box-score component). \cr
#'       spm \tab numeric \tab Net statistical plus-minus. \cr
#'       min \tab numeric \tab Minutes played. \cr
#'       gp \tab integer \tab Games played. \cr
#'       obpm \tab numeric \tab Offensive box plus-minus. \cr
#'       dbpm \tab numeric \tab Defensive box plus-minus. \cr
#'       bpm \tab numeric \tab Net box plus-minus. \cr
#'       war \tab numeric \tab Wins above replacement. \cr
#'       boban_filtered_skill \tab numeric \tab DARKO-style filtered skill rating. \cr
#'       boban_projected_rating \tab numeric \tab DARKO-style forward-looking projected rating. \cr
#'       boban_projected_sd \tab numeric \tab Standard deviation of the DARKO-style projected rating. \cr
#'       o_rapm_n \tab integer \tab Possessions o_rapm is measured over (off_poss). Its rank and percentile are set only when it reaches 610, the WNBA sample at which an offensive on-court rating is half signal. \cr
#'       d_rapm_n \tab integer \tab Possessions d_rapm is measured over (def_poss). Its rank and percentile are set only when it reaches 1,200, the WNBA sample at which a defensive on-court rating is half signal. \cr
#'       rapm_n \tab integer \tab Possessions rapm is measured over (off_poss + def_poss). Its rank and percentile are set only when it reaches 1,600, the WNBA sample at which a net on-court rating is half signal. \cr
#'       o_adj_rapm_n \tab integer \tab Possessions o_adj_rapm is measured over (off_poss). Its rank and percentile are set only when it reaches 610, the WNBA sample at which an offensive on-court rating is half signal. \cr
#'       d_adj_rapm_n \tab integer \tab Possessions d_adj_rapm is measured over (def_poss). Its rank and percentile are set only when it reaches 1,200, the WNBA sample at which a defensive on-court rating is half signal. \cr
#'       adj_rapm_n \tab integer \tab Possessions adj_rapm is measured over (off_poss + def_poss). Its rank and percentile are set only when it reaches 1,600, the WNBA sample at which a net on-court rating is half signal. \cr
#'       ospm_n \tab integer \tab Possessions ospm is measured over (off_poss). Its rank and percentile are set only when it reaches 610, the WNBA sample at which an offensive on-court rating is half signal. \cr
#'       dspm_n \tab integer \tab Possessions dspm is measured over (def_poss). Its rank and percentile are set only when it reaches 1,200, the WNBA sample at which a defensive on-court rating is half signal. \cr
#'       spm_n \tab integer \tab Possessions spm is measured over (off_poss + def_poss). Its rank and percentile are set only when it reaches 1,600, the WNBA sample at which a net on-court rating is half signal. \cr
#'       obpm_n \tab integer \tab Possessions obpm is measured over (off_poss). Its rank and percentile are set only when it reaches 610, the WNBA sample at which an offensive on-court rating is half signal. \cr
#'       dbpm_n \tab integer \tab Possessions dbpm is measured over (def_poss). Its rank and percentile are set only when it reaches 1,200, the WNBA sample at which a defensive on-court rating is half signal. \cr
#'       bpm_n \tab integer \tab Possessions bpm is measured over (off_poss + def_poss). Its rank and percentile are set only when it reaches 1,600, the WNBA sample at which a net on-court rating is half signal. \cr
#'       war_n \tab integer \tab Possessions behind war (off_poss + def_poss). war is a count, not a rate, so its rank has no sample gate. \cr
#'       boban_filtered_skill_n \tab integer \tab Possessions behind boban_filtered_skill (off_poss + def_poss this season). A multi-season estimate takes the net gate: its rank and percentile are set only when it reaches 1,600. \cr
#'       boban_projected_rating_n \tab integer \tab Possessions behind boban_projected_rating (off_poss + def_poss this season). A multi-season estimate takes the net gate: its rank and percentile are set only when it reaches 1,600. \cr
#'       boban_projected_sd_n \tab integer \tab Possessions behind boban_projected_sd (off_poss + def_poss this season). A multi-season estimate takes the net gate: its rank and percentile are set only when it reaches 1,600. \cr
#'       o_rapm_rank \tab numeric \tab Rank of o_rapm within the season and season type, 1 = best, ties averaged. Null when o_rapm is null, o_rapm_n is under 610, or fewer than 10 players are ranked. \cr
#'       d_rapm_rank \tab numeric \tab Rank of d_rapm within the season and season type, 1 = best, ties averaged. Null when d_rapm is null, d_rapm_n is under 1,200, or fewer than 10 players are ranked. \cr
#'       rapm_rank \tab numeric \tab Rank of rapm within the season and season type, 1 = best, ties averaged. Null when rapm is null, rapm_n is under 1,600, or fewer than 10 players are ranked. \cr
#'       o_adj_rapm_rank \tab numeric \tab Rank of o_adj_rapm within the season and season type, 1 = best, ties averaged. Null when o_adj_rapm is null, o_adj_rapm_n is under 610, or fewer than 10 players are ranked. \cr
#'       d_adj_rapm_rank \tab numeric \tab Rank of d_adj_rapm within the season and season type, 1 = best, ties averaged. Null when d_adj_rapm is null, d_adj_rapm_n is under 1,200, or fewer than 10 players are ranked. \cr
#'       adj_rapm_rank \tab numeric \tab Rank of adj_rapm within the season and season type, 1 = best, ties averaged. Null when adj_rapm is null, adj_rapm_n is under 1,600, or fewer than 10 players are ranked. \cr
#'       ospm_rank \tab numeric \tab Rank of ospm within the season and season type, 1 = best, ties averaged. Null when ospm is null, ospm_n is under 610, or fewer than 10 players are ranked. \cr
#'       dspm_rank \tab numeric \tab Rank of dspm within the season and season type, 1 = best, ties averaged. Null when dspm is null, dspm_n is under 1,200, or fewer than 10 players are ranked. \cr
#'       spm_rank \tab numeric \tab Rank of spm within the season and season type, 1 = best, ties averaged. Null when spm is null, spm_n is under 1,600, or fewer than 10 players are ranked. \cr
#'       obpm_rank \tab numeric \tab Rank of obpm within the season and season type, 1 = best, ties averaged. Null when obpm is null, obpm_n is under 610, or fewer than 10 players are ranked. \cr
#'       dbpm_rank \tab numeric \tab Rank of dbpm within the season and season type, 1 = best, ties averaged. Null when dbpm is null, dbpm_n is under 1,200, or fewer than 10 players are ranked. \cr
#'       bpm_rank \tab numeric \tab Rank of bpm within the season and season type, 1 = best, ties averaged. Null when bpm is null, bpm_n is under 1,600, or fewer than 10 players are ranked. \cr
#'       war_rank \tab numeric \tab Rank of war within the season and season type, 1 = best, ties averaged. Ungated; null when war is null or fewer than 10 players are ranked. \cr
#'       boban_filtered_skill_rank \tab numeric \tab Rank of boban_filtered_skill within the season and season type, 1 = best, ties averaged. Null when boban_filtered_skill is null, boban_filtered_skill_n is under 1,600, or fewer than 10 players are ranked. \cr
#'       boban_projected_rating_rank \tab numeric \tab Rank of boban_projected_rating within the season and season type, 1 = best, ties averaged. Null when boban_projected_rating is null, boban_projected_rating_n is under 1,600, or fewer than 10 players are ranked. \cr
#'       boban_projected_sd_rank \tab numeric \tab Rank of boban_projected_sd within the season and season type, ascending: 1 = the smallest sd (the most certain projection), ties averaged. Null when boban_projected_sd is null, boban_projected_sd_n is under 1,600, or fewer than 10 players are ranked. \cr
#'       o_rapm_pct \tab numeric \tab Percentile of o_rapm_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       d_rapm_pct \tab numeric \tab Percentile of d_rapm_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       rapm_pct \tab numeric \tab Percentile of rapm_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       o_adj_rapm_pct \tab numeric \tab Percentile of o_adj_rapm_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       d_adj_rapm_pct \tab numeric \tab Percentile of d_adj_rapm_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       adj_rapm_pct \tab numeric \tab Percentile of adj_rapm_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       ospm_pct \tab numeric \tab Percentile of ospm_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       dspm_pct \tab numeric \tab Percentile of dspm_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       spm_pct \tab numeric \tab Percentile of spm_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       obpm_pct \tab numeric \tab Percentile of obpm_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       dbpm_pct \tab numeric \tab Percentile of dbpm_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       bpm_pct \tab numeric \tab Percentile of bpm_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       war_pct \tab numeric \tab Percentile of war_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       boban_filtered_skill_pct \tab numeric \tab Percentile of boban_filtered_skill_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       boban_projected_rating_pct \tab numeric \tab Percentile of boban_projected_rating_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players; null where the rank is. \cr
#'       boban_projected_sd_pct \tab numeric \tab Percentile of boban_projected_sd_rank, 100 x (n + 1 - rank) / (n + 1) over the n ranked players: high means a more certain projection. Null where the rank is. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @source <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_player_impact>
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_player_impact(seasons = most_recent_wnba_stats_season()))
#' }
load_wnba_player_impact <- function(seasons = most_recent_wnba_stats_season(),
                            ...,
                            dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old))
  dots <- rlang::dots_list(...)

  loader <- rds_from_url
  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  url_for <- function(seasons) paste0(
    "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
    "wnba_player_impact/wnba_player_impact_", seasons, ".rds"
  )
  seasons <- .loader_seasons(seasons, 1997, most_recent_wnba_stats_season(),
                             fn = "load_wnba_player_impact", url_for = url_for,
                             default = missing(seasons))

  urls <- url_for(seasons)

  p <- NULL
  if (is_installed("progressr")) p <- progressr::progressor(along = seasons)

  out <- lapply(urls, progressively(loader, p))
  out <- data.table::rbindlist(out, use.names = TRUE, fill = TRUE)
  if (in_db) {
    if (ncol(out)) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("wehoop_data","tbl_df","tbl","data.frame")
  }
  out
}


#' **Load NCAA women's college basketball player-value ratings (box BPM) from the data repo**
#' @name load_wbb_player_value
NULL
#' @title
#' **Load NCAA women's college basketball player-value ratings (box BPM) from the data repo**
#' @rdname load_wbb_player_value
#' @author Saiem Gilani
#' @description Loads season-level NCAA women's college basketball
#'   player-value ratings -- one row per player-team-season, with a
#'   box-score-derived offensive/defensive/net box plus-minus (BPM). Coverage
#'   starts at 2014 (the earliest season with published box-score inputs of
#'   sufficient quality for the model); this tag is parquet-only, with no
#'   csv/rds sibling assets. Produced by the sportsdataverse-py NCAA WBB model program;
#'   published to the `wbb_player_value` release tag.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return `load_wbb_player_value()` returns a `wehoop_data` tibble with one
#'   row per player-team-season.
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       player_id \tab character \tab ESPN athlete identifier (the box score's athlete_id, as a string). \cr
#'       player \tab character \tab Player display name (title-cased). \cr
#'       season \tab integer \tab Season identifier (4-digit season-ending year). \cr
#'       team_id \tab character \tab Unique team identifier. \cr
#'       min \tab numeric \tab Minutes played. \cr
#'       box_obpm \tab numeric \tab Box-score offensive box plus-minus. \cr
#'       box_dbpm \tab numeric \tab Box-score defensive box plus-minus. \cr
#'       box_bpm \tab numeric \tab Box-score net box plus-minus (box_obpm + box_dbpm). \cr
#'       qualified \tab logical \tab TRUE when min is at least 300, the floor where the spread of box_bpm first sits within 2% of its high-minute plateau. An additive flag: no row is dropped. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @source <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wbb_player_value>
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_wbb_player_value(seasons = most_recent_wbb_season()))
#' }
load_wbb_player_value <- function(seasons = most_recent_wbb_season(),
                            ...,
                            dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old))
  dots <- rlang::dots_list(...)

  loader <- parquet_from_url
  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  url_for <- function(seasons) paste0(
    "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
    "wbb_player_value/wbb_player_value_", seasons, ".parquet"
  )
  seasons <- .loader_seasons(seasons, 2014, most_recent_wbb_season(),
                             fn = "load_wbb_player_value", url_for = url_for,
                             default = missing(seasons))

  urls <- url_for(seasons)

  p <- NULL
  if (is_installed("progressr")) p <- progressr::progressor(along = seasons)

  out <- lapply(urls, progressively(loader, p))
  out <- data.table::rbindlist(out, use.names = TRUE, fill = TRUE)
  if (in_db) {
    if (ncol(out)) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("wehoop_data","tbl_df","tbl","data.frame")
  }
  out
}


#' @title
#' **Load NCAA women's college basketball adjusted efficiency team ratings from the data repo**
#' @rdname load_wbb_player_value
#' @author Saiem Gilani
#' @description Loads season-level NCAA women's college basketball team
#'   ratings -- one row per team-season, with adjusted
#'   (opponent-strength-normalized) offensive/defensive efficiency, adjusted
#'   tempo, raw efficiency, and a rank by adj_em over every team in the file
#'   (including non-Division I opponents), solved as an iterative fixed
#'   point. This tag is parquet-only, with no
#'   csv/rds sibling assets. Produced by the sportsdataverse-py NCAA WBB model program;
#'   published to the `wbb_ratings` release tag.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return `load_wbb_ratings()` returns a `wehoop_data` tibble with one row per
#'   team-season.
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       season \tab integer \tab Season identifier (4-digit season-ending year). \cr
#'       team_id \tab character \tab Unique team identifier. \cr
#'       adj_o \tab numeric \tab Adjusted offensive efficiency (points per 100 possessions, opponent-adjusted). \cr
#'       adj_d \tab numeric \tab Adjusted defensive efficiency (points allowed per 100 possessions, opponent-adjusted). \cr
#'       adj_em \tab numeric \tab Adjusted efficiency margin (adj_o minus adj_d). \cr
#'       adj_tempo \tab numeric \tab Adjusted possessions per 40 minutes. \cr
#'       raw_o \tab numeric \tab Unadjusted (raw) offensive efficiency. \cr
#'       raw_d \tab numeric \tab Unadjusted (raw) defensive efficiency. \cr
#'       games \tab integer \tab Games played (season total). \cr
#'       rank \tab integer \tab Rank by adj_em among every team in the file (dense, 1 = best; includes non-Division I opponents). \cr
#'       adj_em_z \tab numeric \tab Z-score of adj_em relative to the season's team distribution. \cr
#'       adj_o_blend \tab numeric \tab Adjusted offensive efficiency with the preseason prior blended in: the same fixed point as adj_o, with each Division I team shrunk toward last season's regressed rating as if it had played prior_games extra games at it. A team new to Division I (or with no rated game last season) is shrunk toward the 23rd percentile of last season's Division I adj_em instead. Non-Division I opponents get no prior; their values move only through their Division I opponents. \cr
#'       adj_d_blend \tab numeric \tab Adjusted defensive efficiency with the preseason prior blended in, on the same basis as adj_o_blend (lower is better). \cr
#'       adj_em_blend \tab numeric \tab adj_o_blend minus adj_d_blend. A team with g games is rated about g / (g + prior_games) on this season. \cr
#'       rank_blend \tab integer \tab Rank by adj_em_blend among every team in the file (dense, 1 = best; includes non-Division I opponents). \cr
#'       prior_games \tab numeric \tab Weight of the preseason prior, in games (3). 0 when the previous season has no ratable games (2009); the blend then equals the unblended rating. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @source <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wbb_ratings>
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_wbb_ratings(seasons = most_recent_wbb_season()))
#' }
load_wbb_ratings <- function(seasons = most_recent_wbb_season(),
                            ...,
                            dbConnection = NULL, tablename = NULL) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old))
  dots <- rlang::dots_list(...)

  loader <- parquet_from_url
  if (!is.null(dbConnection) && !is.null(tablename)) in_db <- TRUE else in_db <- FALSE

  url_for <- function(seasons) paste0(
    "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
    "wbb_ratings/wbb_ratings_", seasons, ".parquet"
  )
  seasons <- .loader_seasons(seasons, 2009, most_recent_wbb_season(),
                             fn = "load_wbb_ratings", url_for = url_for,
                             default = missing(seasons))

  urls <- url_for(seasons)

  p <- NULL
  if (is_installed("progressr")) p <- progressr::progressor(along = seasons)

  out <- lapply(urls, progressively(loader, p))
  out <- data.table::rbindlist(out, use.names = TRUE, fill = TRUE)
  if (in_db) {
    if (ncol(out)) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    out <- NULL
  } else {
    class(out) <- c("wehoop_data","tbl_df","tbl","data.frame")
  }
  out
}


#' **Load women's college basketball game-by-game opponent adjustments**
#' @name load_wbb_team_adjustment_ledger
NULL
#' @title
#' **Load women's college basketball game-by-game opponent adjustments from the data repo**
#' @rdname load_wbb_team_adjustment_ledger
#' @description Loads the `wbb_team_adjustment_ledger` release: how each game adds
#'   up to a team's season rating in [load_wbb_ratings()]. One row per team per
#'   game, with the game's efficiency, the opponent's season rating, the home
#'   edge and the game's own opponent-adjusted offense, defense and margin
#'   (`game_adj_em`). A team's `adj_em` is the mean of its `game_adj_em`.
#'
#'   Two columns answer different questions. `contribution_em` is the game's
#'   share of `adj_em` (a team's shares add up to it). `loo_influence` is how
#'   far the game moved `adj_em`: the rating minus what it would be without
#'   that game.
#'
#'   The season ratings here (`adj_o`, `adj_d`, `adj_em`) leave out the
#'   preseason prior, like the same columns of [load_wbb_ratings()]. The two
#'   agree to about 0.001, except in 2021, when few games linked some
#'   conferences to the rest and they differ by up to 0.25. In the current season
#'   they can also differ when one file was rebuilt after the other. A team with
#'   no schedule link to the other teams is left out of its season. Ids are
#'   integer: `game_id` and `team_id` join [load_wbb_team_box()].
#'   `load_wbb_ratings()` has `team_id` as character.
#'
#'   The files are Parquet, so this function needs the `arrow` package.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2017 (2016-17):
#'   before it ESPN has a team box score for at most a third of the games.
#'   Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per team per game. When both
#'   `dbConnection` and `tablename` are supplied, the rows are appended to that table
#'   and `NULL` is returned instead.
#'
#'    |col_name       |types    |description|
#'    |:--------------|:--------|:----------|
#'    |season         |integer  |Season, as the year it ends in (2025 = 2024-25).|
#'    |game_id        |integer  |ESPN game id.|
#'    |date           |Date     |Calendar day the game was played (ESPN's `game_date`).|
#'    |team_id        |integer  |ESPN id of the team this row describes.|
#'    |opp_team_id    |integer  |ESPN id of its opponent.|
#'    |is_home        |logical  |`TRUE` when the team is the home side.|
#'    |neutral_site   |logical  |`TRUE` for a neutral-site game (no home edge).|
#'    |poss           |numeric  |Possessions in the game (box-score estimate averaged over both teams).|
#'    |off_eff        |numeric  |Points scored per 100 possessions in the game.|
#'    |def_eff        |numeric  |Points allowed per 100 possessions in the game.|
#'    |league_avg     |numeric  |The season's mean `off_eff` over every game row, the ratings' baseline.|
#'    |home_term      |numeric  |Home edge on the net rating for this row: positive at home, the same amount negative away, 0 at a neutral site. Half of it goes to the offense term and half to the defense term.|
#'    |opp_adj_o      |numeric  |The opponent's season adjusted offensive efficiency (`adj_o`).|
#'    |opp_adj_d      |numeric  |The opponent's season adjusted defensive efficiency (`adj_d`).|
#'    |opp_adj_em     |numeric  |The opponent's season adjusted efficiency margin (`adj_em`).|
#'    |game_adj_o     |numeric  |The game's adjusted offense: off_eff - (opp_adj_d - league_avg) - home_term / 2. The team's `adj_o` is the mean of these over its games.|
#'    |game_adj_d     |numeric  |The game's adjusted defense: def_eff - (opp_adj_o - league_avg) + home_term / 2. The team's `adj_d` is the mean of these over its games.|
#'    |game_adj_em    |numeric  |The game's adjusted margin: game_adj_o - game_adj_d, the same as (off_eff - def_eff) + opp_adj_em - home_term.|
#'    |games          |integer  |The team's rated games in the season.|
#'    |weight         |numeric  |The game's weight in the team's season rating: 1 / games.|
#'    |contribution_o |numeric  |game_adj_o * weight: the game's share of `adj_o`. A team's shares add up to it.|
#'    |contribution_d |numeric  |game_adj_d * weight: the game's share of `adj_d`. A team's shares add up to it.|
#'    |contribution_em|numeric  |game_adj_em * weight: the game's share of `adj_em`. A team's shares add up to it. How far the game moved the rating is `loo_influence`.|
#'    |adj_o          |numeric  |The team's season adjusted offensive efficiency, without the preseason prior.|
#'    |adj_d          |numeric  |The team's season adjusted defensive efficiency, without the preseason prior (lower is better).|
#'    |adj_em         |numeric  |adj_o - adj_d: the team's season adjusted efficiency margin.|
#'    |loo_influence  |numeric  |How far the game moved the team's `adj_em`: `adj_em` minus what it would be if the game had not been played. `NA` for a team whose only game it is.|
#'    |team           |character|The team's display name.|
#'    |opponent       |character|The opponent's display name.|
#'
#' @source The `wbb_team_adjustment_ledger` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wbb_team_adjustment_ledger>, published by <https://github.com/sportsdataverse/wehoop-wbb-data>.
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_wbb_team_adjustment_ledger(seasons = most_recent_wbb_season()))
#' }
load_wbb_team_adjustment_ledger <- function(seasons = most_recent_wbb_season(), ...,
                                            dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "wbb_team_adjustment_ledger", "wbb_team_adjustment_ledger", 2017,
    fn = "load_wbb_team_adjustment_ledger", default = missing(seasons),
    last = most_recent_wbb_season(), id_cols = c("game_id", "team_id", "opp_team_id"),
    ext = "parquet", dbConnection = dbConnection, tablename = tablename, ...
  )
}



# The four loaders below read the sportsdataverse-py WNBA model releases with
# .load_wnba_stats_release() (R/load_wnba_stats_extra.R), named as in
# sportsdataverse-py. The .rds assets already carry integer ids and Date
# columns; id_cols keeps the ids integer if a rebuild ever writes them as
# double or character.

#' @title
#' **Load WNBA current player impact (weekly, Kalman-filtered) from the data repo**
#' @author Saiem Gilani
#' @description Loads the `wnba_current_impact` release: each WNBA player's
#'   current offensive, defensive and net impact per 100 possessions entering
#'   each `as_of` date (weekly, plus the day after the season's last game),
#'   from a box-score prior and the regular-season games played before that
#'   date. Filter to one `as_of` for a point-in-time table, and never use a row
#'   whose `as_of` is after the decision date. A season lists the players whose
#'   last game is within 365 days of `as_of`; only regular-season games count.
#'   Produced by the sportsdataverse-py WNBA current-impact model.
#' @param seasons A vector of 4-digit years associated with given WNBA seasons,
#'   or `TRUE` for every published season. Published coverage runs 2007 through
#'   [most_recent_wnba_stats_season()], with no gaps. (Min: 2007)
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return `load_wnba_current_impact()` returns a `wehoop_data` tibble with one
#'   row per player per `as_of` date.
#'   When both `dbConnection` and `tablename` are supplied, the rows are
#'   appended to that table and `NULL` is returned instead.
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       player_id \tab integer \tab WNBA stats person id. \cr
#'       as_of \tab Date \tab The rating date: only games dated strictly before it are used. \cr
#'       season \tab integer \tab Season of the as_of dates (calendar year). \cr
#'       o_current_impact \tab numeric \tab Expected offensive impact per 100 on as_of: o_prior plus the Kalman-filtered offensive deviation from it. \cr
#'       d_current_impact \tab numeric \tab Expected defensive impact per 100 on as_of (positive = good defense): d_prior plus the filtered defensive deviation. \cr
#'       current_impact \tab numeric \tab o_current_impact + d_current_impact. \cr
#'       o_prior \tab numeric \tab The offensive box prior in force on as_of (the latest prior date on or before it), per 100. \cr
#'       d_prior \tab numeric \tab The defensive box prior in force on as_of, per 100 (positive = good defense). \cr
#'       off_poss \tab integer \tab Offensive possessions this season before as_of (0 for a player carried from an earlier season who has not played in this one). \cr
#'       def_poss \tab integer \tab Defensive possessions this season before as_of. \cr
#'       last_game_date \tab Date \tab Date of the player's last game before as_of in the input. \cr
#'       o_prior_weight \tab numeric \tab Prior weight of o_current_impact (0-1): the offensive deviation's posterior variance over its variance with no game updates. Equals the box prior's weight in the estimate while the prior is fixed and no shock falls between the player's games, and sits above it with shocks. Near 1 for a player with few games; falls as the player's games (this season's and carried earlier ones) accumulate, and a season, team-change or drift shock raises it. \cr
#'       d_prior_weight \tab numeric \tab Prior weight of d_current_impact (0-1): the same variance ratio for the defensive deviation. \cr
#'       prior_weight \tab numeric \tab Prior weight of current_impact (0-1): the net (offense + defense) deviation's posterior variance over its no-update variance. \cr
#'       o_current_impact_sd \tab numeric \tab Posterior SD of o_current_impact (per 100): the filter's own uncertainty, taking the box prior as known and the fitted shock SDs and points variance as true, so a floor on the error rather than a resampled interval. Falls as the player's games accumulate. \cr
#'       d_current_impact_sd \tab numeric \tab Posterior SD of d_current_impact (per 100), as o_current_impact_sd. \cr
#'       current_impact_sd \tab numeric \tab Posterior SD of current_impact (per 100): the net deviation's, with the offense-defense covariance. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @source <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_current_impact>
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_current_impact(seasons = most_recent_wnba_stats_season()))
#' }
load_wnba_current_impact <- function(seasons = most_recent_wnba_stats_season(),
                                     ...,
                                     dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(seasons, "wnba_current_impact", "wnba_current_impact", 2007,
                           fn = "load_wnba_current_impact", default = missing(seasons),
                           id_cols = "player_id",
                           dbConnection = dbConnection, tablename = tablename, ...)
}


#' @title
#' **Load WNBA player shot value (points above the zone model) from the data repo**
#' @author Saiem Gilani
#' @description Loads the player table of the `wnba_shot_value` release: one
#'   row per shooter per season, with the field-goal points scored above the
#'   zone model's expectation and the quality of the shooter's shot selection.
#'   Every regular-season shooter with 1 or more attempts is listed (no
#'   minimum). The team table of the same release is
#'   [load_wnba_shot_value_teams()]. Produced by the sportsdataverse-py WNBA
#'   shot-value model.
#' @details The expectation is a zone model only, so the league's expected
#'   field-goal rate equals its observed rate by construction. Through 2010
#'   a fifth to a third of shots have no location (0, 0) and form one "Unlocated"
#'   zone, which flattens that era's `xev_per_shot` and `selection_quality`.
#'   Every value is a point estimate, with no standard error.
#' @param seasons A vector of 4-digit years associated with given WNBA seasons,
#'   or `TRUE` for every published season. Published coverage runs 1997 through
#'   [most_recent_wnba_stats_season()], with no gaps. (Min: 1997)
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return `load_wnba_shot_value_players()` returns a `wehoop_data` tibble with
#'   one row per shooter per season.
#'   When both `dbConnection` and `tablename` are supplied, the rows are
#'   appended to that table and `NULL` is returned instead.
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       season \tab integer \tab WNBA season (calendar year; 2026 = the 2026 season). \cr
#'       player_id \tab integer \tab WNBA stats person id of the shooter (no name column: the shots carry surnames only). \cr
#'       fga \tab integer \tab Regular-season field-goal attempts (two and three) with a team and shooter. Every shooter with 1 or more attempts is listed (no minimum). \cr
#'       fgm \tab integer \tab Field goals made. \cr
#'       points \tab numeric \tab Field-goal points scored (free throws excluded). \cr
#'       xpoints \tab numeric \tab Expected field-goal points: each attempt's zone make rate that season x its value. \cr
#'       exp_makes \tab numeric \tab Expected makes: the sum of each attempt's zone make rate (the league's make rate in that zone that season, from the same shots). \cr
#'       points_above_expected \tab numeric \tab points minus xpoints. Positive = scored more than the zones' league rates imply. \cr
#'       raw_above_pct \tab numeric \tab Makes above expected per attempt, (fgm - exp_makes) / fga, as a fraction (0.05 = 5 points of FG\%). \cr
#'       talent_pct \tab numeric \tab raw_above_pct shrunk toward 0 by fga / (fga + 60), a fraction; k = 60 is a placeholder, not fitted on WNBA data. Positive = better shooter than their zones' league rates. \cr
#'       xev_per_shot \tab numeric \tab Mean expected points per attempt: the value of the zones they shoot from, independent of makes. \cr
#'       league_xev_per_shot \tab numeric \tab League mean expected points per regular-season attempt that season; the same on every row. \cr
#'       selection_quality \tab numeric \tab xev_per_shot minus league_xev_per_shot, points per shot. Positive = higher-value zones than the league average. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @source <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_shot_value>
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_shot_value_players(seasons = most_recent_wnba_stats_season()))
#' }
load_wnba_shot_value_players <- function(seasons = most_recent_wnba_stats_season(),
                                         ...,
                                         dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(seasons, "wnba_shot_value", "wnba_shot_value_players", 1997,
                           fn = "load_wnba_shot_value_players", default = missing(seasons),
                           id_cols = "player_id",
                           dbConnection = dbConnection, tablename = tablename, ...)
}


#' @title
#' **Load WNBA team shot value (points above the zone model) from the data repo**
#' @author Saiem Gilani
#' @description Loads the team table of the `wnba_shot_value` release: one row
#'   per team per season, with the field-goal points scored above the zone
#'   model's expectation. The player table of the same release is
#'   [load_wnba_shot_value_players()]. Produced by the sportsdataverse-py WNBA
#'   shot-value model.
#' @details The expectation is a zone model only, so the league's expected
#'   field-goal rate equals its observed rate by construction. Through 2010
#'   a fifth to a third of shots have no location (0, 0) and form one "Unlocated"
#'   zone, which flattens that era's `xev_per_shot`.
#'   Every value is a point estimate, with no standard error.
#' @param seasons A vector of 4-digit years associated with given WNBA seasons,
#'   or `TRUE` for every published season. Published coverage runs 1997 through
#'   [most_recent_wnba_stats_season()], with no gaps. (Min: 1997)
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return `load_wnba_shot_value_teams()` returns a `wehoop_data` tibble with
#'   one row per team per season.
#'   When both `dbConnection` and `tablename` are supplied, the rows are
#'   appended to that table and `NULL` is returned instead.
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       season \tab integer \tab WNBA season (calendar year; 2026 = the 2026 season). \cr
#'       team_id \tab integer \tab WNBA stats team id. \cr
#'       team_tricode \tab character \tab Team three-letter code from the shots table. \cr
#'       fga \tab integer \tab Regular-season field-goal attempts (two and three) with a team and shooter. \cr
#'       fgm \tab integer \tab Field goals made. \cr
#'       points \tab numeric \tab Field-goal points scored (free throws excluded). \cr
#'       xpoints \tab numeric \tab Expected field-goal points: each attempt's zone make rate that season x its value. \cr
#'       points_above_expected \tab numeric \tab points minus xpoints. Positive = scored more than the zones' league rates imply. \cr
#'       fg_pct \tab numeric \tab fgm / fga, a fraction. \cr
#'       xev_per_shot \tab numeric \tab xpoints / fga: expected points per attempt from the team's shot zones. \cr
#'       pps \tab numeric \tab points / fga: field-goal points per attempt. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @source <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_shot_value>
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_shot_value_teams(seasons = most_recent_wnba_stats_season()))
#' }
load_wnba_shot_value_teams <- function(seasons = most_recent_wnba_stats_season(),
                                       ...,
                                       dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(seasons, "wnba_shot_value", "wnba_shot_value_teams", 1997,
                           fn = "load_wnba_shot_value_teams", default = missing(seasons),
                           id_cols = "team_id",
                           dbConnection = dbConnection, tablename = tablename, ...)
}


#' @title
#' **Load WNBA matchup defensive RAPM (play-type impact) from the data repo**
#' @author Saiem Gilani
#' @description Loads the `wnba_playtype_impact` release: one row per defender
#'   per regular season, with a matchup defensive RAPM (`matchup_drapm`) fit on
#'   stats.wnba.com's matchup data, which starts in 2023. Produced by the
#'   sportsdataverse-py WNBA play-type impact model.
#' @param seasons A vector of 4-digit years associated with given WNBA seasons,
#'   or `TRUE` for every published season. Published coverage runs 2023 through
#'   [most_recent_wnba_stats_season()], with no gaps. (Min: 2023)
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return `load_wnba_playtype_impact()` returns a `wehoop_data` tibble with
#'   one row per defender per season.
#'   When both `dbConnection` and `tablename` are supplied, the rows are
#'   appended to that table and `NULL` is returned instead.
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       season \tab integer \tab WNBA season (calendar year; 2026 = the 2026 season). Regular season; stats.wnba.com matchup data starts in 2023. \cr
#'       player_id \tab integer \tab WNBA stats person id of the defender. \cr
#'       player_name \tab character \tab Defender's name as the matchups table gives it. \cr
#'       matchup_drapm \tab numeric \tab Matchup defensive RAPM: points allowed per 100 matchup possessions vs the average rated defender, from a ridge fit with offense and defense effects. Higher = better defense. Point estimate, no standard error. \cr
#'       matchup_poss \tab numeric \tab Partial matchup possessions they guarded, summed over the matchup rows the fit used (rows with 25 or more partial possessions). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @source <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_playtype_impact>
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_playtype_impact(seasons = most_recent_wnba_stats_season()))
#' }
load_wnba_playtype_impact <- function(seasons = most_recent_wnba_stats_season(),
                                      ...,
                                      dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(seasons, "wnba_playtype_impact", "wnba_playtype_impact_matchup_drapm", 2023,
                           fn = "load_wnba_playtype_impact", default = missing(seasons),
                           id_cols = "player_id",
                           dbConnection = dbConnection, tablename = tablename, ...)
}


#' **Load WNBA team power index**
#' @name load_wnba_team_power_index
NULL
#' @title
#' **Load ESPN's WNBA team power index (BPI) from the data repo**
#' @rdname load_wnba_team_power_index
#' @description Loads the `espn_wnba_team_power_index` release: ESPN's
#'   Basketball Power Index (BPI), one row per team and read date, with the
#'   rating and its offensive and defensive parts, the record, the projected
#'   record and the chances to reach each playoff round and win the title.
#'   `team_id` is the ESPN team id, the one [load_wnba_schedule()] and
#'   [load_wnba_team_box()] use.
#'
#'   Seasons through 2025 were read once. From 2026 the file gains a row per
#'   team each day (`as_of_date`), so keep the latest `as_of_date` for one row
#'   per team. `last_updated` is when ESPN computed the table.
#'
#'   The files are Parquet, so this function needs the `arrow` package.
#' @param seasons A vector of 4-digit years associated with given WNBA seasons,
#'   or `TRUE` for every published season. Published coverage starts at 2023.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return A `wehoop_data` tibble with one row per team per read date. When both
#'   `dbConnection` and `tablename` are supplied, the rows are appended to that
#'   table and `NULL` is returned instead.
#'
#'    |col_name                   |types    |description |
#'    |:--------------------------|:--------|:-----------|
#'    |as_of_date                 |Date     |UTC date the table was read from ESPN. The current season has one read a day; a season finished before daily reads began has one. Use `last_updated` for the age of the ratings.|
#'    |league                     |character|League of the table, always `wnba` here.|
#'    |season                     |integer  |Season, the calendar year it is played in.|
#'    |last_updated               |POSIXct  |UTC time ESPN stamps on the table.|
#'    |team_id                    |integer  |ESPN team identifier, the same id as the league's ESPN schedule and roster loaders.|
#'    |team_uid                   |character|ESPN composite unique identifier for the team, combining the sport, league and team ids.|
#'    |team_abbreviation          |character|ESPN's team abbreviation.|
#'    |team_display_name          |character|Full team name including location.|
#'    |team_short_display_name    |character|Shortened team name ESPN uses where space is tight.|
#'    |team_nickname              |character|Always `NA`: ESPN sends no nickname for WNBA teams in this table.|
#'    |bpi                        |numeric  |Basketball Power Index: expected point margin against an average opponent on a neutral court.|
#'    |bpirank                    |numeric  |Rank by `bpi` in the league, 1 the strongest.|
#'    |bpioffense                 |numeric  |Offensive part of `bpi`, in points; the two parts add up to `bpi`.|
#'    |bpidefense                 |numeric  |Defensive part of `bpi`, in points, where a higher value is a better defense.|
#'    |numwins                    |numeric  |Regular-season wins.|
#'    |numlosses                  |numeric  |Regular-season losses.|
#'    |numwins_projections        |numeric  |`numwins` as ESPN repeats it in its projections block.|
#'    |numlosses_projections      |numeric  |`numlosses` as ESPN repeats it in its projections block.|
#'    |projectedw                 |numeric  |Projected overall wins: results to date plus BPI projections of the games left.|
#'    |projectedl                 |numeric  |Projected overall losses: results to date plus BPI projections of the games left.|
#'    |chancemakeplayoffs         |numeric  |Chance to make the playoffs, as a percentage.|
#'    |projdraftslot              |numeric  |Projected draft slot of the team's own pick.|
#'    |chancemakeplayoffs_playoffs|numeric  |`chancemakeplayoffs` as ESPN repeats it in its playoffs block.|
#'    |chancemakesemifinals       |numeric  |Chance to reach the semifinals, as a percentage.|
#'    |chancemakefinals           |numeric  |Chance to reach the WNBA Finals, as a percentage.|
#'    |chancechampion             |numeric  |Chance to win the championship, as a percentage.|
#'
#' @source The `espn_wnba_team_power_index` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_team_power_index>, published by <https://github.com/sportsdataverse/cfbfastR-cfb-data>.
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_team_power_index(seasons = most_recent_wnba_season()))
#' }
load_wnba_team_power_index <- function(seasons = most_recent_wnba_season(), ...,
                                       dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "espn_wnba_team_power_index", "team_power_index", 2023,
    fn = "load_wnba_team_power_index", default = missing(seasons),
    last = most_recent_wnba_season(), id_cols = "team_id",
    ext = "parquet", dbConnection = dbConnection, tablename = tablename, ...
  )
}
