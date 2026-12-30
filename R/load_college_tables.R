# -----------------------------------------------------------------------------
# The college tables sportsdataverse-data builds itself (its
# data-raw/college_tables/): opponent-adjusted rates by season, and the head and
# assistant coaches of every team. The coach tables are CC BY-SA 4.0, because
# part of them comes from Wikipedia. sportsdataverse-py's loaders have the same
# names, columns and season convention.
# -----------------------------------------------------------------------------

# Read `{tag}/{tag}.rds`, a tag with one file for every season.
.load_college_table <- function(tag, id_cols, dbConnection = NULL, tablename = NULL, ...) {
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old), add = TRUE)

  out <- rds_from_url(paste0(
    "https://github.com/sportsdataverse/sportsdataverse-data/releases/download/", tag, "/", tag, ".rds"
  ))
  out <- .ids_as_integer(out, id_cols)
  if (!is.null(dbConnection) && !is.null(tablename)) {
    # The file could not be read: a zero-column table cannot be written.
    if (ncol(out)) DBI::dbWriteTable(dbConnection, tablename, out, append = TRUE, ...)
    return(NULL)
  }
  class(out) <- c("wehoop_data", "tbl_df", "tbl", "data.frame")
  out
}


#' **Load opponent-adjusted women's college basketball shooting and rebounding rates**
#' @name load_wbb_adjusted_breakdowns
NULL
#' @title
#' **Load opponent-adjusted women's college basketball shooting and rebounding rates from the data repo**
#' @rdname load_wbb_adjusted_breakdowns
#' @description Loads the `wbb_adjusted_breakdowns` release: five rates of every
#'   women's Division I team, adjusted for the opponents it played. They are
#'   effective field-goal percentage (`efg_off`) and effective field-goal
#'   percentage allowed (`efg_def`), offensive rebound percentage (`orb_off`)
#'   and offensive rebound percentage allowed (`orb_def`), and the share of
#'   opponents' shots that were threes (`three_share_def`). One row per team
#'   per season.
#'
#'   Each rate has five columns: `_raw` (before any adjustment), `_adj`
#'   (adjusted), `_shrunk` (adjusted, then pulled toward the average team
#'   according to the number of games), `_n` (games) and `_rank`. Compare teams
#'   on `_shrunk`, which `_rank` ranks.
#'
#'   The rates describe a finished season. They are not a forecast. A team needs
#'   ten rated games, and the season in progress has no file.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2017 (2016-17), because ESPN has a team box score for a third or
#'   fewer of the games before that. Pass `seasons = TRUE` for
#'   every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per team per season. With
#'   both `dbConnection` and `tablename`, it writes the table to the database and
#'   returns `NULL`.
#'
#'    |col_name |types |description |
#'    |:--------|:-----|:-----------|
#'    |season |integer |Season, named by the year it ends (2026 = 2025-26). |
#'    |team_id |integer |The team's ESPN id, a whole number (150 is Duke). |
#'    |team |character |ESPN display name (NA where the schedule has none). |
#'    |efg_off_raw |numeric |Mean effective field-goal percentage per game, in percent, before any adjustment. |
#'    |efg_off_adj |numeric |Opponent-adjusted effective field-goal percentage, in percent: the mean of its games, each less how far the opponent's level is from the season average and less the effect of playing at home or away. |
#'    |efg_off_shrunk |numeric |The display value: efg_off_adj pulled toward the season's mean team by games / (games + k), with k fixed. |
#'    |efg_off_n |integer |Rated games behind the efg_off columns. |
#'    |efg_off_rank |integer |Rank on efg_off_shrunk within the season, highest first. |
#'    |efg_def_raw |numeric |Mean effective field-goal percentage allowed per game, in percent, before any adjustment. |
#'    |efg_def_adj |numeric |Opponent-adjusted effective field-goal percentage allowed, in percent: the mean of its games, each less how far the opponent's level is from the season average and less the effect of playing at home or away. |
#'    |efg_def_shrunk |numeric |The display value: efg_def_adj pulled toward the season's mean team by games / (games + k), with k fixed. |
#'    |efg_def_n |integer |Rated games behind the efg_def columns. |
#'    |efg_def_rank |integer |Rank on efg_def_shrunk within the season, lowest first. |
#'    |orb_off_raw |numeric |Mean offensive rebound percentage per game, in percent, before any adjustment. |
#'    |orb_off_adj |numeric |Opponent-adjusted offensive rebound percentage, in percent: the mean of its games, each less how far the opponent's level is from the season average and less the effect of playing at home or away. |
#'    |orb_off_shrunk |numeric |The display value: orb_off_adj pulled toward the season's mean team by games / (games + k), with k fixed. |
#'    |orb_off_n |integer |Rated games behind the orb_off columns. |
#'    |orb_off_rank |integer |Rank on orb_off_shrunk within the season, highest first. |
#'    |orb_def_raw |numeric |Mean offensive rebound percentage allowed per game, in percent, before any adjustment. |
#'    |orb_def_adj |numeric |Opponent-adjusted offensive rebound percentage allowed, in percent: the mean of its games, each less how far the opponent's level is from the season average and less the effect of playing at home or away. |
#'    |orb_def_shrunk |numeric |The display value: orb_def_adj pulled toward the season's mean team by games / (games + k), with k fixed. |
#'    |orb_def_n |integer |Rated games behind the orb_def columns. |
#'    |orb_def_rank |integer |Rank on orb_def_shrunk within the season, lowest first. |
#'    |three_share_def_raw |numeric |Mean three-point share of the field-goal attempts allowed per game, in percent, before any adjustment. |
#'    |three_share_def_adj |numeric |Opponent-adjusted three-point share of the field-goal attempts allowed, in percent: the mean of its games, each less how far the opponent's level is from the season average and less the effect of playing at home or away. |
#'    |three_share_def_shrunk |numeric |The display value: three_share_def_adj pulled toward the season's mean team by games / (games + k), with k fixed. |
#'    |three_share_def_n |integer |Rated games behind the three_share_def columns. |
#'    |three_share_def_rank |integer |Rank on three_share_def_shrunk within the season, lowest first. |
#'
#' @source The `wbb_adjusted_breakdowns` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wbb_adjusted_breakdowns>, published by <https://github.com/sportsdataverse/sportsdataverse-data>.
#' @seealso [load_wbb_ratings()] for each team's overall offense and defense.
#' @author Saiem Gilani
#' @export
#' @family Model Dataset loader functions
#' @examples
#' \donttest{
#'   try(load_wbb_adjusted_breakdowns(seasons = 2026))
#' }
load_wbb_adjusted_breakdowns <- function(seasons = most_recent_wbb_season(), ...,
                                         dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "wbb_adjusted_breakdowns", "wbb_adjusted_breakdowns", 2017,
    fn = "load_wbb_adjusted_breakdowns", default = missing(seasons),
    last = most_recent_wbb_season(), id_cols = "team_id",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load women's college basketball head coaches**
#' @name load_wbb_head_coaches
NULL
#' @title
#' **Load women's college basketball head coaches from the data repo**
#' @rdname load_wbb_head_coaches
#' @description Loads the `wbb_head_coaches` release: the head coach or coaches
#'   of every women's Division I team, 2011 (2010-11) to 2026, with the games each
#'   one coached. One row per coach and spell, so a team that changed coaches
#'   during the season has a row for each. The release is one file with every
#'   season; filter on `season`, the year the season ends (2026 = 2025-26).
#'
#'   `basis` says how the games were assigned. For the few team seasons that two
#'   people shared or no source divides (`co_head`, `unresolved`), a row is the
#'   coach's official season record: it has no dates, and the rows can add up to
#'   more games than the team played.
#'
#' @section License and credit:
#'   The table is shared under
#'   [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), not under
#'   wehoop's own license. Some change dates, interims and names come from
#'   [Wikipedia](https://en.wikipedia.org/wiki/Main_Page), whose text has that license. Credit
#'   Wikipedia and SportsDataverse, and share anything built from the table under
#'   the same license.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per coach, team and spell. With
#'   both `dbConnection` and `tablename`, it writes the table to the database and
#'   returns `NULL`.
#'
#'    |col_name |types |description |
#'    |:--------|:-----|:-----------|
#'    |season |integer |Season, named by the year it ends (2026 = 2025-26). |
#'    |team_id |integer |The team's ESPN id, a whole number (150 is Duke). |
#'    |team |character |The team's name as ESPN displays it ("Duke Blue Devils"). |
#'    |coach_id |character |The coach's stats.ncaa.org person id, as text, or the coach's name when stats.ncaa.org has no page for them. |
#'    |coach_name |character |The coach's name. |
#'    |stint_order |integer |1 for the season's first coach, 2 for the next, and so on. |
#'    |is_interim |logical |TRUE where a source calls the coach an interim, FALSE for a coach who also had the job the season before or after, NA when not known. |
#'    |basis |character |How the games were assigned: season_only (one coach all season), dated_change (a source dates the change), record_split (the coaches' own records fit the results), or co_head / unresolved (the row is the coach's official season record). |
#'    |start_date |Date |Date of the coach's first game of the spell; NA for co_head and unresolved rows. |
#'    |end_date |Date |Date of the coach's last game of the spell; NA for co_head and unresolved rows. |
#'    |games |integer |Games the coach is credited with in the spell. |
#'    |wins |integer |Wins in those games. |
#'    |losses |integer |Losses in those games. |
#'    |first_game_id |integer |ESPN id of the spell's first game; NA for co_head and unresolved rows. |
#'    |last_game_id |integer |ESPN id of the spell's last game; NA for co_head and unresolved rows. |
#'
#' @source The `wbb_head_coaches` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wbb_head_coaches>, published by <https://github.com/sportsdataverse/sportsdataverse-data>.
#' @author Saiem Gilani
#' @export
#' @family WBB coach loader functions
#' @examples
#' \donttest{
#'   try(load_wbb_head_coaches())
#' }
load_wbb_head_coaches <- function(..., dbConnection = NULL, tablename = NULL) {
  .load_college_table("wbb_head_coaches", id_cols = c("team_id", "first_game_id", "last_game_id"),
                      dbConnection = dbConnection, tablename = tablename, ...)
}


#' **Load women's college basketball assistant coaches**
#' @name load_wbb_assistant_coaches
NULL
#' @title
#' **Load women's college basketball assistant coaches from the data repo**
#' @rdname load_wbb_assistant_coaches
#' @description Loads the `wbb_assistant_coaches` release: the assistant coaches
#'   of women's Division I teams, 2024 (2023-24) to 2026, as Wikipedia's articles
#'   on each team's season list them. One row per coach, team and season. The
#'   release is one file with every season; filter on `season`, the year the
#'   season ends (2026 = 2025-26).
#'
#'   Names are as the article prints them and there is no person id, so one coach
#'   can appear under two spellings. A coach who left during the season may or
#'   may not be listed, and a team without an article has no rows. `source_url`
#'   links to the exact revision each row was read from.
#'
#' @section License and credit:
#'   The table comes from [Wikipedia](https://en.wikipedia.org/wiki/Main_Page) and is shared
#'   under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), not
#'   under wehoop's own license. Credit Wikipedia and SportsDataverse, and share
#'   anything built from the table under the same license.
#' @inheritParams load_wbb_head_coaches
#' @return Returns a `wehoop_data` tibble with one row per coach, team and season. With
#'   both `dbConnection` and `tablename`, it writes the table to the database and
#'   returns `NULL`.
#'
#'    |col_name |types |description |
#'    |:--------|:-----|:-----------|
#'    |season |integer |Season, named by the year it ends (2026 = 2025-26). |
#'    |team_id |integer |The team's ESPN id, a whole number (150 is Duke). |
#'    |team |character |The team's name as ESPN displays it ("Duke Blue Devils"). |
#'    |coach_order |integer |Position in the article's list, from 1. |
#'    |coach_name |character |The coach's name, as the article prints it. |
#'    |title |character |`associate head coach` where the article marks one, otherwise `assistant coach`. |
#'    |note |character |What the article says in brackets after the name, such as `5th season`; NA when nothing. |
#'    |coach_article |character |Title of the coach's own Wikipedia article, when the name links to one; NA otherwise. |
#'    |source_article |character |Title of the Wikipedia season article the row was read from. |
#'    |source_url |character |Link to the exact revision of that article. |
#'    |license |character |License of the row: CC BY-SA 4.0. |
#'
#' @source The `wbb_assistant_coaches` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wbb_assistant_coaches>, published by <https://github.com/sportsdataverse/sportsdataverse-data>.
#' @author Saiem Gilani
#' @export
#' @family WBB coach loader functions
#' @examples
#' \donttest{
#'   try(load_wbb_assistant_coaches())
#' }
load_wbb_assistant_coaches <- function(..., dbConnection = NULL, tablename = NULL) {
  .load_college_table("wbb_assistant_coaches", id_cols = "team_id",
                      dbConnection = dbConnection, tablename = tablename, ...)
}
