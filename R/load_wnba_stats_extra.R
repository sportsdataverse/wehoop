# Per-season WNBA Stats release loaders for the tags published after the
# original load_wnba_stats_*() set (R/load_wnba_stats.R).

# Shared body: reads `<tag>/<prefix>_<season>.<ext>` ("rds" or "parquet"), accepting only
# `first`..`last` (see .loader_seasons()). Also behind the loaders of R/load_derived.R and
# load_wbb_team_adjustment_ledger().
.load_wnba_stats_release <- function(seasons, tag, prefix, first, fn, default = FALSE, id_cols = NULL,
                                     last = most_recent_wnba_stats_season(), ext = "rds", gaps = NULL,
                                     dbConnection = NULL, tablename = NULL, ...) {
  # arrow.int64_downcast = TRUE: an int64 column whose values fit is read as
  # integer, as documented, even when the caller set it FALSE.
  old <- options(list(stringsAsFactors = FALSE, scipen = 999, arrow.int64_downcast = TRUE))
  on.exit(options(old))

  # recycle0: zero seasons give zero urls, not one bogus "<prefix>_.<ext>".
  url_for <- function(seasons) paste0(
    "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/",
    tag, "/", prefix, "_", seasons, ".", ext, recycle0 = TRUE
  )
  seasons <- .loader_seasons(seasons, first, last, gaps = gaps,
                             fn = fn, url_for = url_for, default = default)

  p <- NULL
  if (is_installed("progressr")) p <- progressr::progressor(along = seasons)

  reader <- if (ext == "rds") rds_from_url else parquet_from_url
  read <- function(url) .ids_as_integer(reader(url), id_cols)
  out <- lapply(url_for(seasons), progressively(read, p))
  out <- data.table::rbindlist(out, use.names = TRUE, fill = TRUE)
  if (!is.null(dbConnection) && !is.null(tablename)) {
    # No season asked for, or none could be read: a zero-column table cannot be written.
    if (ncol(out)) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    return(NULL)
  }
  class(out) <- c("wehoop_data", "tbl_df", "tbl", "data.frame")
  out
}


#' **Load wehoop WNBA Stats per-event game lineups**
#' @name load_wnba_stats_game_lineups
NULL
#' @title
#' **Load the five players on court for every WNBA Stats play-by-play event**
#' @rdname load_wnba_stats_game_lineups
#' @description Loads the on-court lineups for every event of the WNBA Stats
#'   API play-by-play: one row per game and `action_number`, with the five
#'   home and five away player ids on the floor at that event. Join it to
#'   [load_wnba_stats_pbp()] on `game_id` + `action_number`. Backed by the
#'   `wnba_stats_game_lineups` release tag (assets `wnba_lineups_{season}`,
#'   labeled by the calendar year the season was played).
#' @param seasons A vector of 4-digit years associated with given WNBA seasons.
#'   Published coverage runs 1997 through the most recent season, with no
#'   gaps. Pass `seasons = TRUE` for every published season. (Min: 1997)
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the game lineups data table within the database
#' @return Returns a `wehoop_data` tibble with one row per play-by-play event.
#'
#'    |col_name      |types     |description                                     |
#'    |:-------------|:---------|:-----------------------------------------------|
#'    |game_id       |character |Unique game identifier (10-digit, zero-padded). |
#'    |action_number |integer   |Play-by-play action number within the game.     |
#'    |period        |integer   |Period of the game.                             |
#'    |home_player_1 |integer   |Home lineup slot 1 player identifier.           |
#'    |home_player_2 |integer   |Home lineup slot 2 player identifier.           |
#'    |home_player_3 |integer   |Home lineup slot 3 player identifier.           |
#'    |home_player_4 |integer   |Home lineup slot 4 player identifier.           |
#'    |home_player_5 |integer   |Home lineup slot 5 player identifier.           |
#'    |away_player_1 |integer   |Away lineup slot 1 player identifier.           |
#'    |away_player_2 |integer   |Away lineup slot 2 player identifier.           |
#'    |away_player_3 |integer   |Away lineup slot 3 player identifier.           |
#'    |away_player_4 |integer   |Away lineup slot 4 player identifier.           |
#'    |away_player_5 |integer   |Away lineup slot 5 player identifier.           |
#'    |season        |integer   |Season identifier (4-digit year).               |
#'
#' @source <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_stats_game_lineups>
#' @export
#' @family WNBA Stats loader functions
#' @examplesIf interactive()
#' \donttest{
#'   # A season of this table is a multi-MB download, so the example runs interactively only.
#'   try(load_wnba_stats_game_lineups(seasons = most_recent_wnba_stats_season()))
#' }
load_wnba_stats_game_lineups <- function(seasons = most_recent_wnba_stats_season(),
                                         ...,
                                         dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(seasons, "wnba_stats_game_lineups", "wnba_lineups", 1997,
                           fn = "load_wnba_stats_game_lineups", default = missing(seasons),
                           dbConnection = dbConnection, tablename = tablename, ...)
}


#' **Load wehoop WNBA Stats metric curves**
#' @name load_wnba_stats_metric_curves
NULL
#' @title
#' **Load WNBA Stats field-goal percentage by shot distance curves**
#' @rdname load_wnba_stats_metric_curves
#' @description Loads metric-by-continuous-axis curves built from the WNBA
#'   Stats API shots: for the league, each team and each player, attempts,
#'   makes and rate in one-foot shot-distance buckets
#'   (`metric = "fg_pct_by_shot_distance"`, bucket `[x_lo, x_hi)`). Built
#'   with sportsdataverse-py's `metric_curves()` and published to the
#'   `wnba_stats_metric_curves` release tag.
#' @inheritParams load_wnba_stats_game_lineups
#' @param tablename The name of the metric curves data table within the database
#' @return Returns a `wehoop_data` tibble with one row per entity, metric and
#'   bucket.
#'
#'    |col_name    |types     |description                                              |
#'    |:-----------|:---------|:--------------------------------------------------------|
#'    |season      |integer   |Season identifier (4-digit year).                        |
#'    |entity_type |character |Grain of the row: `league`, `team` or `player`.          |
#'    |entity_id   |integer   |WNBA Stats team or player id (`NA` for `league` rows).   |
#'    |entity_name |character |Team or player name (`NA` for `league` rows).            |
#'    |team_id     |integer   |WNBA Stats team id of a player row.                      |
#'    |id_source   |character |Id namespace of `entity_id` / `team_id` (`wnba_stats`).  |
#'    |metric      |character |Curve name (`fg_pct_by_shot_distance`).                  |
#'    |down        |integer   |Football-only down split; always `NA` here.              |
#'    |x_lo        |numeric   |Lower bound of the bucket (feet, inclusive).             |
#'    |x_hi        |numeric   |Upper bound of the bucket (feet, exclusive).             |
#'    |attempts    |integer   |Field goal attempts in the bucket.                       |
#'    |successes   |integer   |Field goals made in the bucket.                          |
#'    |rate        |numeric   |`successes / attempts`.                                  |
#'    |epa_per_att |numeric   |Football-only EPA per attempt; always `NA` here.         |
#'
#' @source <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_stats_metric_curves>
#' @export
#' @family WNBA Stats loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_stats_metric_curves(seasons = most_recent_wnba_stats_season()))
#' }
load_wnba_stats_metric_curves <- function(seasons = most_recent_wnba_stats_season(),
                                          ...,
                                          dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(seasons, "wnba_stats_metric_curves", "metric_curves", 1997,
                           fn = "load_wnba_stats_metric_curves", default = missing(seasons),
                           id_cols = c("entity_id", "team_id"),
                           dbConnection = dbConnection, tablename = tablename, ...)
}


#' **Load wehoop WNBA Stats rolling windows**
#' @name load_wnba_stats_rolling_windows
NULL
#' @title
#' **Load WNBA Stats player shooting form over rolling shot windows**
#' @rdname load_wnba_stats_rolling_windows
#' @description Loads event-count rolling windows built from the WNBA Stats
#'   API shots: for each player, field-goal and three-point percentage over
#'   her last 50 and 200 attempts (`window_unit`, `window_n`), set against
#'   the window before it, her season start and her career baseline. Built
#'   with sportsdataverse-py's `rolling_windows()` and published to the
#'   `wnba_stats_rolling_windows` release tag.
#' @inheritParams load_wnba_stats_game_lineups
#' @param tablename The name of the rolling windows data table within the database
#' @return Returns a `wehoop_data` tibble with one row per player, metric and
#'   window.
#'
#'    |col_name        |types     |description                                              |
#'    |:---------------|:---------|:--------------------------------------------------------|
#'    |season          |integer   |Season identifier (4-digit year).                        |
#'    |entity_type     |character |Grain of the row (`player`).                             |
#'    |entity_id       |integer   |WNBA Stats player id.                                    |
#'    |entity_name     |character |Player name.                                             |
#'    |team_id         |integer   |WNBA Stats team id.                                      |
#'    |metric          |character |`fg_pct` or `fg3_pct`.                                   |
#'    |window_unit     |character |Event the window counts (`fga` or `fg3a`).               |
#'    |window_n        |integer   |Window length in events (50 or 200).                     |
#'    |cur             |numeric   |Rate over the most recent window.                        |
#'    |prev            |numeric   |Rate over the window before it.                          |
#'    |season_start    |numeric   |Rate over the first window of the season.                |
#'    |career_baseline |numeric   |Career rate through this season.                         |
#'    |delta_prev      |numeric   |`cur - prev`.                                            |
#'    |delta_season    |numeric   |`cur - season_start`.                                    |
#'    |delta_career    |numeric   |`cur - career_baseline`.                                 |
#'    |delta_prev_rank |integer   |Rank of `delta_prev` among qualified players.            |
#'    |n               |integer   |Events in the current window.                            |
#'    |qualified       |logical   |Whether the player has a full window.                    |
#'    |last_event_date |Date      |Date of the player's latest event in the window.         |
#'    |as_of_date      |Date      |Date the table was built.                                |
#'    |id_source       |character |Id namespace of `entity_id` / `team_id` (`wnba_stats`).  |
#'
#' @source <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_stats_rolling_windows>
#' @export
#' @family WNBA Stats loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_stats_rolling_windows(seasons = most_recent_wnba_stats_season()))
#' }
load_wnba_stats_rolling_windows <- function(seasons = most_recent_wnba_stats_season(),
                                            ...,
                                            dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(seasons, "wnba_stats_rolling_windows", "rolling_windows", 1997,
                           fn = "load_wnba_stats_rolling_windows", default = missing(seasons),
                           id_cols = c("entity_id", "team_id"),
                           dbConnection = dbConnection, tablename = tablename, ...)
}


#' **Load wehoop WNBA Stats team strength**
#' @name load_wnba_stats_team_strength
NULL
#' @title
#' **Load WNBA adjusted team ratings and four factors from the data repo**
#' @rdname load_wnba_stats_team_strength
#' @description Loads one row per team per season, regular season only, with
#'   possession-adjusted offensive, defensive and net ratings (a ridge
#'   regression with a home-court term), strength of schedule (`sos`) and of
#'   victory (`sov`), raw ratings, pace and the four factors for and against.
#'   Every metric has three companions: `_rank` (1 = best), `_pct`
#'   (percentile) and `_n` (its sample size). Built from the WNBA Stats
#'   possessions and schedules with sportsdataverse-py's
#'   `wnba_team_strength()` and published to the `wnba_stats_team_strength`
#'   release tag. `team_id` joins the other WNBA Stats loaders.
#' @inheritParams load_wnba_stats_game_lineups
#' @param tablename The name of the team strength data table within the database
#' @return Returns a `wehoop_data` tibble with one row per team and season.
#'
#'    |col_name        |types  |description|
#'    |:---------------|:------|:----------|
#'    |season          |integer|WNBA season (its calendar year).|
#'    |team_id         |integer|stats.nba.com team id (the 10-digit franchise id).|
#'    |games           |integer|Games with at least one possession in the season (from the possession release).|
#'    |wins            |integer|Wins in the season type's completed games (the schedule's final scores).|
#'    |losses          |integer|Losses in the season type's completed games.|
#'    |poss            |integer|Offensive possessions in the season, counted from possession rows.|
#'    |opp_poss        |integer|Defensive possessions in the season (the opponents' offensive possessions).|
#'    |pts             |integer|Points scored on the team's offensive possessions in the season. Counted from each possession's made shots and free throws.|
#'    |opp_pts         |integer|Points allowed on the team's defensive possessions in the season.|
#'    |adj_off_rtg     |numeric|Adjusted offensive rating: points per 100 possessions against an average defense on a neutral court. The ridge intercept plus the team's offense coefficient (points per 100 on each possession on offense, defense and home terms; penalty RIDGE_LAMBDA).|
#'    |adj_def_rtg     |numeric|Adjusted defensive rating: points allowed per 100 possessions against an average offense on a neutral court. The ridge intercept plus the team's defense coefficient; lower is better.|
#'    |adj_net_rtg     |numeric|Adjusted net rating: adj_off_rtg minus adj_def_rtg.|
#'    |sos             |numeric|Strength of schedule: the mean adj_net_rtg of the opponents of the team's completed games, one weight per game (an opponent met four times counts four times).|
#'    |sov             |numeric|Strength of victory: the mean adj_net_rtg of the opponents the team beat, one weight per win; `NA` with no win.|
#'    |off_rtg         |numeric|Offensive rating: points scored per 100 offensive possessions.|
#'    |def_rtg         |numeric|Defensive rating: points allowed per 100 defensive possessions.|
#'    |net_rtg         |numeric|Net rating: off_rtg minus def_rtg.|
#'    |pace            |numeric|Pace: possessions per 40 minutes, the mean of poss and opp_poss over the game clock those possessions used.|
#'    |efg_pct         |numeric|Effective field-goal percentage, (FGM + 0.5 * 3PM) / FGA, as a fraction.|
#'    |tov_pct         |numeric|Turnovers per offensive possession, as a fraction.|
#'    |orb_pct         |numeric|Offensive rebound rate: offensive rebounds over offensive-rebound chances (own OREB plus the defense's DREB), as a fraction.|
#'    |ft_rate         |numeric|Free-throw rate, FTA / FGA.|
#'    |opp_efg_pct     |numeric|Opponents' effective field-goal percentage, (FGM + 0.5 * 3PM) / FGA, as a fraction.|
#'    |opp_tov_pct     |numeric|Opponents' turnovers per possession (turnovers forced), as a fraction.|
#'    |opp_orb_pct     |numeric|Opponents' offensive rebound rate, as a fraction (one minus the team's defensive rebound rate).|
#'    |opp_ft_rate     |numeric|Opponents' free-throw rate, FTA / FGA.|
#'    |adj_off_rtg_rank|numeric|Rank of adj_off_rtg within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers.|
#'    |adj_def_rtg_rank|numeric|Rank of adj_def_rtg within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers.|
#'    |adj_net_rtg_rank|numeric|Rank of adj_net_rtg within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers.|
#'    |sos_rank        |numeric|Rank of sos within the season (the highest value ranks 1; the hardest schedule ranks 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers.|
#'    |sov_rank        |numeric|Rank of sov within the season (the highest value ranks 1; the strongest wins rank 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers.|
#'    |off_rtg_rank    |numeric|Rank of off_rtg within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose off_rtg_n is at least 660 offensive possessions (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers.|
#'    |def_rtg_rank    |numeric|Rank of def_rtg within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose def_rtg_n is at least 810 defensive possessions (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers.|
#'    |net_rtg_rank    |numeric|Rank of net_rtg within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose net_rtg_n is at least 840 possessions (offense plus defense) (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers.|
#'    |pace_rank       |numeric|Rank of pace within the season (the highest value ranks 1; pace has no better direction; ties average), among teams that played at least half the most games any team played in the season, whose pace_n is at least 7 games (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. An owner-accepted exception (2026-11-09), as on the unseen 2023-2025 seasons the 7-game gate is 0.33 signal, under a third, as measured by the gate's proxy (ESPN box possessions per game over whole regular seasons, not per split); this table's own pace scores 0.44 there. Pace stays ranked, as no data or source defect was found (rate_gates).|
#'    |efg_pct_rank    |numeric|Rank of efg_pct within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose efg_pct_n is at least 750 field-goal attempts (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers.|
#'    |tov_pct_rank    |numeric|Rank of tov_pct within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose tov_pct_n is at least 1,100 offensive possessions (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers.|
#'    |orb_pct_rank    |numeric|Rank of orb_pct within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose orb_pct_n is at least 220 offensive-rebound chances (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers.|
#'    |ft_rate_rank    |numeric|Rank of ft_rate within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose ft_rate_n is at least 720 field-goal attempts (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers.|
#'    |opp_efg_pct_rank|numeric|Rank of opp_efg_pct within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose opp_efg_pct_n is at least 1,300 opponent field-goal attempts (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers.|
#'    |opp_tov_pct_rank|numeric|Rank of opp_tov_pct within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose opp_tov_pct_n is at least 350 defensive possessions (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers.|
#'    |opp_orb_pct_rank|numeric|Rank of opp_orb_pct within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose opp_orb_pct_n is at least 860 opponent offensive-rebound chances (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers.|
#'    |opp_ft_rate_rank|numeric|Rank of opp_ft_rate within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose opp_ft_rate_n is at least 880 opponent field-goal attempts (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers.|
#'    |adj_off_rtg_pct |numeric|Percentile of adj_off_rtg within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |adj_def_rtg_pct |numeric|Percentile of adj_def_rtg within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |adj_net_rtg_pct |numeric|Percentile of adj_net_rtg within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |sos_pct         |numeric|Percentile of sos within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |sov_pct         |numeric|Percentile of sov within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |off_rtg_pct     |numeric|Percentile of off_rtg within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |def_rtg_pct     |numeric|Percentile of def_rtg within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |net_rtg_pct     |numeric|Percentile of net_rtg within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |pace_pct        |numeric|Percentile of pace within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |efg_pct_pct     |numeric|Percentile of efg_pct within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |tov_pct_pct     |numeric|Percentile of tov_pct within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |orb_pct_pct     |numeric|Percentile of orb_pct within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |ft_rate_pct     |numeric|Percentile of ft_rate within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |opp_efg_pct_pct |numeric|Percentile of opp_efg_pct within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |opp_tov_pct_pct |numeric|Percentile of opp_tov_pct within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |opp_orb_pct_pct |numeric|Percentile of opp_orb_pct within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |opp_ft_rate_pct |numeric|Percentile of opp_ft_rate within the season among the same qualified teams: 100 * (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`.|
#'    |adj_off_rtg_n   |integer|Sample size of adj_off_rtg: the team's offensive possessions in the season.|
#'    |adj_def_rtg_n   |integer|Sample size of adj_def_rtg: the team's defensive possessions in the season.|
#'    |adj_net_rtg_n   |integer|Sample size of adj_net_rtg: the team's offensive plus defensive possessions in the season.|
#'    |sos_n           |integer|Sample size of sos: the completed games against a rated opponent.|
#'    |sov_n           |integer|Sample size of sov: the wins against a rated opponent.|
#'    |off_rtg_n       |integer|Sample size of off_rtg: the team's offensive possessions in the season.|
#'    |def_rtg_n       |integer|Sample size of def_rtg: the team's defensive possessions in the season.|
#'    |net_rtg_n       |integer|Sample size of net_rtg: the team's offensive plus defensive possessions in the season.|
#'    |pace_n          |integer|Sample size of pace: the game clock the season's possessions used, in regulation games (48 minutes, 40 in the WNBA and college), rounded: about the games played, overtime adding a little.|
#'    |efg_pct_n       |integer|Sample size of efg_pct: the team's field-goal attempts in the season.|
#'    |tov_pct_n       |integer|Sample size of tov_pct: the team's offensive possessions in the season.|
#'    |orb_pct_n       |integer|Sample size of orb_pct: the team's offensive-rebound chances in the season.|
#'    |ft_rate_n       |integer|Sample size of ft_rate: the team's field-goal attempts in the season.|
#'    |opp_efg_pct_n   |integer|Sample size of opp_efg_pct: the opponents' field-goal attempts in the season.|
#'    |opp_tov_pct_n   |integer|Sample size of opp_tov_pct: the team's defensive possessions in the season.|
#'    |opp_orb_pct_n   |integer|Sample size of opp_orb_pct: the opponents' offensive-rebound chances in the season.|
#'    |opp_ft_rate_n   |integer|Sample size of opp_ft_rate: the opponents' field-goal attempts in the season.|
#'
#' @source <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_stats_team_strength>
#' @export
#' @family WNBA Stats loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_stats_team_strength(seasons = most_recent_wnba_stats_season()))
#' }
load_wnba_stats_team_strength <- function(seasons = most_recent_wnba_stats_season(),
                                          ...,
                                          dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(seasons, "wnba_stats_team_strength", "team_strength", 1997,
                           fn = "load_wnba_stats_team_strength", default = missing(seasons),
                           dbConnection = dbConnection, tablename = tablename, ...)
}


#' **Load wehoop WNBA Stats box scores**
#' @name load_wnba_stats_player_boxscores
NULL
#' @title
#' **Load WNBA Stats API player and team box scores from the data repo**
#' @rdname load_wnba_stats_player_boxscores
#' @description `load_wnba_stats_player_boxscores()` loads WNBA Stats API
#'   (`boxscoretraditionalv3`) player box scores, one row per player per
#'   game, from the `wnba_stats_player_boxscores` release tag.
#'   `load_wnba_stats_team_boxscores()` loads the matching team totals, one
#'   row per team per game, from the `wnba_stats_team_boxscores` release
#'   tag. Both carry the WNBA Stats ids (`team_id`, `person_id`, `game_id`),
#'   not ESPN's; for ESPN box scores see [load_wnba_player_box()] and
#'   [load_wnba_team_box()].
#' @param seasons A vector of 4-digit years associated with given WNBA seasons.
#'   Both releases start in 2026, so coverage runs 2026 through the most
#'   recent season. Pass `seasons = TRUE` for every published season.
#'   (Min: 2026)
#' @inheritParams load_wnba_stats_game_lineups
#' @param tablename The name of the box score data table within the database
#' @return `load_wnba_stats_player_boxscores()` returns a `wehoop_data`
#'   tibble with one row per player per game:
#'
#'    |col_name                  |types     |description                                     |
#'    |:-------------------------|:---------|:-----------------------------------------------|
#'    |team_id                   |integer   |WNBA Stats team identifier.                     |
#'    |team_name                 |character |Team nickname (e.g. 'Liberty').                 |
#'    |team_tricode              |character |Three-letter team code (e.g. 'NYL').            |
#'    |side                      |character |`home` or `away`.                               |
#'    |person_id                 |integer   |WNBA Stats player identifier.                   |
#'    |first_name                |character |Player first name.                              |
#'    |family_name               |character |Player last name.                               |
#'    |name_i                    |character |Abbreviated name (e.g. 'B. Stewart').           |
#'    |player_slug               |character |URL slug of the player.                         |
#'    |position                  |character |Starting position (blank for reserves).         |
#'    |comment                   |character |Did-not-play reason, if any.                    |
#'    |jersey_num                |character |Jersey number.                                  |
#'    |minutes                   |character |Minutes played (`MM:SS`).                       |
#'    |field_goals_made          |integer   |Field goals made.                               |
#'    |field_goals_attempted     |integer   |Field goals attempted.                          |
#'    |field_goals_percentage    |numeric   |Field goal percentage (0-1).                    |
#'    |three_pointers_made       |integer   |Three-pointers made.                            |
#'    |three_pointers_attempted  |integer   |Three-pointers attempted.                       |
#'    |three_pointers_percentage |numeric   |Three-point percentage (0-1).                   |
#'    |free_throws_made          |integer   |Free throws made.                               |
#'    |free_throws_attempted     |integer   |Free throws attempted.                          |
#'    |free_throws_percentage    |numeric   |Free throw percentage (0-1).                    |
#'    |rebounds_offensive        |integer   |Offensive rebounds.                             |
#'    |rebounds_defensive        |integer   |Defensive rebounds.                             |
#'    |rebounds_total            |integer   |Total rebounds.                                 |
#'    |assists                   |integer   |Assists.                                        |
#'    |steals                    |integer   |Steals.                                         |
#'    |blocks                    |integer   |Blocks.                                         |
#'    |turnovers                 |integer   |Turnovers.                                      |
#'    |fouls_personal            |integer   |Personal fouls.                                 |
#'    |points                    |integer   |Points.                                         |
#'    |plus_minus_points         |numeric   |Plus/minus while on court.                      |
#'    |game_id                   |character |Unique game identifier (10-digit, zero-padded). |
#'    |season                    |integer   |Season identifier (4-digit year).               |
#'
#'   `load_wnba_stats_team_boxscores()` returns a `wehoop_data` tibble with
#'   one row per team per game: `team_id`, `team_name`, `team_tricode`,
#'   `side`, `minutes`, the same shooting, rebounding and counting columns
#'   from `field_goals_made` through `plus_minus_points`, `game_id` and
#'   `season`.
#' @source <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_stats_player_boxscores>,
#'   <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_stats_team_boxscores>
#' @export
#' @family WNBA Stats loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_stats_player_boxscores(seasons = 2026))
#'   try(load_wnba_stats_team_boxscores(seasons = 2026))
#' }
load_wnba_stats_player_boxscores <- function(seasons = most_recent_wnba_stats_season(),
                                             ...,
                                             dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(seasons, "wnba_stats_player_boxscores", "player_boxscores", 2026,
                           fn = "load_wnba_stats_player_boxscores", default = missing(seasons),
                           dbConnection = dbConnection, tablename = tablename, ...)
}

#' @rdname load_wnba_stats_player_boxscores
#' @export
load_wnba_stats_team_boxscores <- function(seasons = most_recent_wnba_stats_season(),
                                           ...,
                                           dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(seasons, "wnba_stats_team_boxscores", "team_boxscores", 2026,
                           fn = "load_wnba_stats_team_boxscores", default = missing(seasons),
                           dbConnection = dbConnection, tablename = tablename, ...)
}


#' **Load wehoop WNBA Stats shot quality**
#' @name load_wnba_stats_shot_quality
NULL
#' @title
#' **Load WNBA Stats shot quality from the data repo**
#' @rdname load_wnba_stats_shot_quality
#' @description Loads the `wnba_stats_shot_quality` release: one row per
#'   qualified shooter per season type with wnba.com's average shot quality (the
#'   expected field-goal percentage of her shots) overall, on makes and on
#'   misses, for two- and three-pointers, her shooting above it, and the ranks
#'   of each, from the `shotqualityleaders` endpoint of stats.wnba.com. Published
#'   from 2025.
#'
#'   The endpoint lists only players above its own volume bar, so a missing
#'   player was below the bar, not untracked.
#' @inheritParams load_wnba_stats_game_lineups
#' @param seasons A vector of 4-digit years associated with given WNBA seasons.
#'   Published coverage starts at 2025. Pass `seasons = TRUE` for every published
#'   season. (Min: 2025)
#' @param tablename The name of the shot quality data table within the database
#' @return Returns a `wehoop_data` tibble with one row per player per season
#'   type:
#'
#'    |col_name                        |types    |description |
#'    |:-------------------------------|:--------|:-----------|
#'    |season                          |integer  |Season as its calendar year (2026 = the 2026 WNBA season), equal to the loader's `seasons` argument.|
#'    |season_type                     |character|Season type of the row, `regular-season` or `playoffs`.|
#'    |player_id                       |integer  |stats.wnba.com person id of the shooter; joins `player_id` / `person_id` in the other `load_wnba_stats_*()` loaders.|
#'    |first_name                      |character|Player's first name, as the wnba.com feed spells it.|
#'    |last_name                       |character|Player's last name, as the wnba.com feed spells it.|
#'    |player_name                     |character|Player's display name.|
#'    |jersey_num                      |character|Player's jersey number as text.|
#'    |position                        |character|Player's listed position ("G", "F-C").|
#'    |team_id                         |integer  |stats.wnba.com team id of the player's team (e.g. 1611661313 = New York Liberty).|
#'    |team_city                       |character|City or region of the player's team.|
#'    |team_name                       |character|Nickname of the player's team.|
#'    |team_abbreviation               |character|Three-letter abbreviation of the player's team ("NYL").|
#'    |avg_shot_quality                |numeric  |Mean shot quality (wnba.com's modeled make probability of each shot, 0-1) over the player's field-goal attempts: the expected FG%.|
#'    |avg_made_shot_quality           |numeric  |Mean shot quality (wnba.com's modeled make probability, 0-1) of the player's made field goals.|
#'    |avg_missed_shot_quality         |numeric  |Mean shot quality (wnba.com's modeled make probability, 0-1) of the player's missed field goals.|
#'    |min_shot_quality_on_make        |numeric  |Lowest shot quality (modeled make probability, 0-1) among the player's made field goals: the hardest make.|
#'    |avg_shot_quality_2pt            |numeric  |Mean shot quality (modeled make probability, 0-1) of the player's two-point attempts.|
#'    |avg_made_shot_quality_2pt       |numeric  |Mean shot quality (modeled make probability, 0-1) of the player's made two-point field goals.|
#'    |avg_missed_shot_quality_2pt     |numeric  |Mean shot quality (modeled make probability, 0-1) of the player's missed two-point field goals.|
#'    |avg_shot_quality_3pt            |numeric  |Mean shot quality (modeled make probability, 0-1) of the player's three-point attempts. 0 for a player with no three-point attempts, and on one 2025 playoff row with two attempts (Dominique Malonga), where wnba.com did not fill it.|
#'    |avg_made_shot_quality_3pt       |numeric  |Mean shot quality (modeled make probability, 0-1) of the player's made three-point field goals.|
#'    |avg_missed_shot_quality_3pt     |numeric  |Mean shot quality (modeled make probability, 0-1) of the player's missed three-point field goals.|
#'    |fg2m                            |integer  |Two-point field goals made in the season type.|
#'    |fg2m_rank                       |integer  |Meant as the rank of `fg2m` (1 = the most), but wnba.com fills it with the `fg2a` rank (equal to `fg2a_rank`) on every 2025 row and every 2026 regular-season row; only the 2026 playoff rows rank `fg2m`. Rank `fg2m` yourself.|
#'    |fg2a                            |integer  |Two-point field goals attempted in the season type.|
#'    |fg2a_rank                       |integer  |Rank of `fg2a` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it.|
#'    |fg3m                            |integer  |Three-point field goals made in the season type.|
#'    |fg3m_rank                       |integer  |Rank of `fg3m` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it.|
#'    |fg3a                            |integer  |Three-point field goals attempted in the season type (0 for a few players).|
#'    |fg3a_rank                       |integer  |Rank of `fg3a` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it.|
#'    |fgm                             |integer  |Field goals made in the season type (`fg2m` + `fg3m`).|
#'    |fgm_rank                        |integer  |Rank of `fgm` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it.|
#'    |fga                             |integer  |Field goals attempted in the season type (`fg2a` + `fg3a`); the endpoint lists only players above a server-side volume bar (the 2026 playoff rows go as low as 7).|
#'    |fga_rank                        |integer  |Rank of `fga` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it.|
#'    |fg_pct                          |numeric  |Field-goal percentage, `fgm` / `fga`, as a decimal (0-1).|
#'    |fg_pct_above_expected           |numeric  |`fg_pct` minus `avg_shot_quality` (to within 0.001): positive = the player made more than the shots' difficulty predicts.|
#'    |fg3_pct                         |numeric  |Three-point percentage, `fg3m` / `fg3a`, as a decimal (0-1); 0 when `fg3a` is 0.|
#'    |fg3_pct_above_expected          |numeric  |`fg3_pct` minus `avg_shot_quality_3pt` (to within 0.001): three-point shooting above the threes' expected rate. 0 where `avg_shot_quality_3pt` is 0.|
#'    |avg_defensive_hand_height       |numeric  |wnba.com's AVGDEFENSIVEHANDHEIGHT, passed through: mean height of the closest defender's hand at the player's shots; unit not published, and the scale can change between seasons, so check it before comparing them.|
#'    |avg_defender_ball_distance      |numeric  |wnba.com's AVGDEFENDERBALLDISTANCE, passed through: mean distance from the closest defender to the ball at the player's shots; unit not published, and the scale can change between seasons, so check it before comparing them.|
#'    |avg_shooter_speed               |numeric  |wnba.com's AVGSHOOTERSPEED, passed through: the shooter's mean speed at the shot; unit not published.|
#'    |avg_rotation_degrees            |numeric  |Mean shooter body rotation at the shot, in degrees; 0 on every 2026 playoff row, where wnba.com did not fill it.|
#'    |avg_defender_pressure_score     |numeric  |Mean defender pressure score on the player's attempts, wnba.com's own composite (unpublished formula).|
#'    |avg_shot_quality_rank           |integer  |Rank of `avg_shot_quality` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks.|
#'    |avg_made_shot_quality_rank      |integer  |Rank of `avg_made_shot_quality` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks.|
#'    |avg_missed_shot_quality_rank    |integer  |Rank of `avg_missed_shot_quality` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks.|
#'    |min_shot_quality_on_make_rank   |integer  |Rank of `min_shot_quality_on_make` among the season type's rows (1 = the lowest value; tied values share a rank), as wnba.com ranks it.|
#'    |avg_shot_quality_2pt_rank       |integer  |Rank of `avg_shot_quality_2pt` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks.|
#'    |avg_made_shot_quality_2pt_rank  |integer  |Rank of `avg_made_shot_quality_2pt` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks.|
#'    |avg_missed_shot_quality_2pt_rank|integer  |Rank of `avg_missed_shot_quality_2pt` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks.|
#'    |avg_shot_quality_3pt_rank       |integer  |Rank of `avg_shot_quality_3pt` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks.|
#'    |avg_made_shot_quality_3pt_rank  |integer  |Rank of `avg_made_shot_quality_3pt` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks.|
#'    |avg_missed_shot_quality_3pt_rank|integer  |Rank of `avg_missed_shot_quality_3pt` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks.|
#'    |fg_pct_rank                     |integer  |Rank of `fg_pct` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it.|
#'    |fg_pct_above_expected_rank      |integer  |Rank of `fg_pct_above_expected` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks.|
#'    |fg3_pct_rank                    |integer  |Rank of `fg3_pct` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it.|
#'    |fg3_pct_above_expected_rank     |integer  |Rank of `fg3_pct_above_expected` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. Players with no three-point attempts (value 0) come last.|
#'    |avg_defensive_hand_height_rank  |integer  |Rank of `avg_defensive_hand_height` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks.|
#'    |avg_defender_ball_distance_rank |integer  |Rank of `avg_defender_ball_distance` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks.|
#'    |avg_shooter_speed_rank          |integer  |Rank of `avg_shooter_speed` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks.|
#'    |avg_rotation_degrees_rank       |integer  |Rank of `avg_rotation_degrees` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it. 1 on every 2026 playoff row.|
#'    |avg_defender_pressure_score_rank|integer  |Rank of `avg_defender_pressure_score` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks.|
#' @source <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_stats_shot_quality>
#' @export
#' @family WNBA Stats loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_stats_shot_quality(seasons = 2026))
#' }
load_wnba_stats_shot_quality <- function(seasons = most_recent_wnba_stats_season(),
                                         ...,
                                         dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(seasons, "wnba_stats_shot_quality", "shot_quality", 2025,
                           fn = "load_wnba_stats_shot_quality", default = missing(seasons),
                           id_cols = c("player_id", "team_id"),
                           dbConnection = dbConnection, tablename = tablename, ...)
}

#' **Load wnba.com's gravity scores by player**
#' @name load_wnba_stats_gravity
NULL
#' @title
#' **Load wnba.com's gravity scores by player from the data repo**
#' @rdname load_wnba_stats_gravity
#' @description Loads the `wnba_stats_gravity` release: one row per player per season
#'   type, with wnba.com's gravity score (how much defensive attention the player draws)
#'   overall and for four situations: with the ball or off it, on the perimeter or in the
#'   interior. The site lists only players above its own playing bar, so a missing player
#'   was below the bar, not at zero. Regular season and playoffs are separate rows: filter
#'   on `season_type`.
#' @param seasons A vector of 4-digit years, the season's calendar year. Published
#'   coverage starts at 2025. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per player and season type. With
#'   both `dbConnection` and `tablename`, it writes the table to the database and returns
#'   `NULL`.
#'
#'    |col_name                            |types    |description|
#'    |:-----------------------------------|:--------|:----------|
#'    |season                              |integer  |Season as its calendar year (2026 = the 2026 WNBA season).|
#'    |season_type                         |character|`regular-season` or `playoffs`.|
#'    |player_id                           |integer  |stats.wnba.com person id of the player; joins `player_id` / `person_id` in the other `load_wnba_stats_*()` loaders.|
#'    |first_name                          |character|Player's first name, as the wnba.com feed spells it.|
#'    |last_name                           |character|Player's last name, as the wnba.com feed spells it.|
#'    |jersey_num                          |character|Player's jersey number.|
#'    |team_id                             |integer  |stats.wnba.com team id of the player's team (e.g. 1611661313 = New York Liberty).|
#'    |team_abbreviation                   |character|Three-letter abbreviation of the player's team ("NYL").|
#'    |team_name                           |character|Nickname of the player's team.|
#'    |team_city                           |character|City or region of the player's team.|
#'    |frames                              |integer  |Tracking frames counted for the player; the four `*frames` columns below sum to it.|
#'    |gravity_score                       |numeric  |Gravity score: wnba.com's model of how much defensive attention the player draws (higher = pulls defenders toward them; can be negative). Unpublished formula.|
#'    |avg_gravity_score                   |numeric  |wnba.com's averaged gravity score, a second aggregation of the same measure; its weighting is not published.|
#'    |on_ball_perimeter_frames            |integer  |Tracking frames while the player had the ball on the perimeter.|
#'    |on_ball_perimeter_gravity_score     |numeric  |Gravity score on the frames while the player had the ball on the perimeter.|
#'    |avg_on_ball_perimeter_gravity_score |numeric  |Averaged gravity score on the frames while the player had the ball on the perimeter (as `avg_gravity_score`).|
#'    |off_ball_perimeter_frames           |integer  |Tracking frames while the player was off the ball on the perimeter.|
#'    |off_ball_perimeter_gravity_score    |numeric  |Gravity score on the frames while the player was off the ball on the perimeter.|
#'    |avg_off_ball_perimeter_gravity_score|numeric  |Averaged gravity score on the frames while the player was off the ball on the perimeter (as `avg_gravity_score`).|
#'    |on_ball_interior_frames             |integer  |Tracking frames while the player had the ball in the interior.|
#'    |on_ball_interior_gravity_score      |numeric  |Gravity score on the frames while the player had the ball in the interior.|
#'    |avg_on_ball_interior_gravity_score  |numeric  |Averaged gravity score on the frames while the player had the ball in the interior (as `avg_gravity_score`).|
#'    |off_ball_interior_frames            |integer  |Tracking frames while the player was off the ball in the interior.|
#'    |off_ball_interior_gravity_score     |numeric  |Gravity score on the frames while the player was off the ball in the interior.|
#'    |avg_off_ball_interior_gravity_score |numeric  |Averaged gravity score on the frames while the player was off the ball in the interior (as `avg_gravity_score`).|
#'    |games_played                        |integer  |Games played in the season type.|
#'    |minutes                             |numeric  |Minutes per game, as decimal minutes (e.g. `33.3`), not MM:SS.|
#'    |pts                                 |numeric  |Points per game.|
#'    |reb                                 |numeric  |Rebounds per game.|
#'    |ast                                 |numeric  |Assists per game.|
#'
#' @source The `wnba_stats_gravity` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_stats_gravity>.
#' @export
#' @family WNBA Stats loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_stats_gravity(seasons = 2026))
#' }
load_wnba_stats_gravity <- function(seasons = most_recent_wnba_stats_season(), ...,
                                    dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "wnba_stats_gravity", "gravity", 2025,
    fn = "load_wnba_stats_gravity", default = missing(seasons),
    id_cols = c("player_id", "team_id"),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}
