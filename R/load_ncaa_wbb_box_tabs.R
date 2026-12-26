# The stats.ncaa.org box score tabs: line score, team stats and officials, one
# release tag each, published by ncaa-wbb-hoops-data from the 2026-27 season on.

.ncaa_wbb_box_tab_ids <- c(
  "contest_id", "espn_game_id",
  paste0(c("team", "away_team", "home_team"), "_ncaa_team_id"),
  paste0(c("team", "away_team", "home_team"), "_espn_team_id")
)

#' **Load NCAA women's college basketball line scores, team stats and officials**
#' @name load_ncaa_wbb_linescore
NULL
#' @title
#' **Load NCAA women's college basketball line scores, team stats and officials from the data repo**
#' @rdname load_ncaa_wbb_linescore
#' @description `load_ncaa_wbb_linescore()` loads the `ncaa_wbb_linescore`
#'   release: the points each team scored in each period, from the
#'   stats.ncaa.org box score of each women's college basketball game. `final`,
#'   `game_date`, `venue` and `attendance` repeat on every row of a game, so
#'   take one row per game and team before adding up `final`, and one per game before
#'   adding up `attendance`. Seasons start at 2027 (2026-27), the first one
#'   published, and hold only the games whose page has been captured.
#' @param seasons A vector of 4-digit years, the season's **END** year (2027 = 2026-27).
#'   Published coverage starts at 2027. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return `load_ncaa_wbb_linescore()` returns a `wehoop_data` tibble with one row per
#'   game, team and period.
#'
#'    |col_name |types |description |
#'    |:--------|:-----|:-----------|
#'    |contest_id |integer |stats.ncaa.org contest (game) id (e.g., 6607281). |
#'    |team |character |Team name, as stats.ncaa.org writes it. |
#'    |home_away |character |"home" or "away"; at a neutral site, the side the stats.ncaa.org page lists. |
#'    |period |character |Period of play, as text: 1 to 4 are the quarters, then 1OT, 2OT and so on. |
#'    |points |integer |Points the team scored in the period; NA when the page leaves it blank. |
#'    |final |integer |Team's final score, repeated on each of its rows. |
#'    |game_date |character |Date and start time as the page prints them, as text ("MM/DD/YYYY HH:MM AM"). |
#'    |venue |character |Arena and city, as the page prints them. NA when the page gives none. |
#'    |attendance |integer |Attendance as the page prints it; 0 where the page prints 0. |
#'    |team_ncaa_team_id |integer |stats.ncaa.org team id, new every season; NA for a team outside Division I. |
#'    |team_espn_team_id |integer |ESPN team id; NA when the team has no match. |
#'    |espn_game_id |integer |ESPN game id matched to the contest; NA when no ESPN game was matched. |
#'    |season |integer |Season, as the year it ends in (2027 is 2026-27). |
#'
#' @source The `ncaa_wbb_linescore` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_wbb_linescore>, published by <https://github.com/sportsdataverse/ncaa-wbb-hoops-data>.
#' @export
#' @family NCAA WBB loader functions
#' @examples
#' \donttest{
#'   try(load_ncaa_wbb_linescore(seasons = most_recent_wbb_season()))
#' }
load_ncaa_wbb_linescore <- function(seasons = most_recent_wbb_season(), ...,
                                    dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "ncaa_wbb_linescore", "ncaa_wbb_linescore", 2027,
    fn = "load_ncaa_wbb_linescore", default = missing(seasons),
    last = most_recent_wbb_season(), id_cols = .ncaa_wbb_box_tab_ids,
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' @title
#' **Load NCAA women's college basketball line scores, team stats and officials from the data repo**
#' @rdname load_ncaa_wbb_linescore
#' @description `load_ncaa_wbb_team_stats()` loads the `ncaa_wbb_team_stats`
#'   release: both teams' statistics for the whole game and by period, from the
#'   stats.ncaa.org team stats page of each women's college basketball game.
#'   Values are text, as printed. The period `total` is the whole game, so
#'   filter `period` before adding up. Games parsed before December 26, 2026
#'   carry the overtime label (`1stOT`) in `stat` and `total` in `period`: drop
#'   rows whose `stat` ends in `OT` until the file is rebuilt. Seasons start at
#'   2027 (2026-27), the first one published, and hold only the games whose
#'   page has been captured.
#' @return `load_ncaa_wbb_team_stats()` returns a `wehoop_data` tibble with one row per
#'   game, statistic and period.
#'
#'    |col_name |types |description |
#'    |:--------|:-----|:-----------|
#'    |contest_id |integer |stats.ncaa.org contest (game) id (e.g., 6607281). |
#'    |stat |character |Name of the statistic as the page prints it; two pages can name the same one differently ("Fouls" and "PF", "FB pts" and "Fastbreak Pts"). |
#'    |period |character |Period the values cover: "total" for the whole game, "1st Period" to "4th Period" for the quarters, then "1stOT", "2ndOT" and so on. |
#'    |away_team |character |Away team's name. |
#'    |away_value |character |Away team's value as printed, as text: a count, a percentage ("52.83") or minutes ("200:00"). |
#'    |home_team |character |Home team's name. |
#'    |home_value |character |Home team's value as printed, as text; see away_value. |
#'    |away_team_ncaa_team_id |integer |stats.ncaa.org team id of the away team, new every season; NA for a team outside Division I. |
#'    |away_team_espn_team_id |integer |ESPN team id of the away team; NA when the team has no match. |
#'    |home_team_ncaa_team_id |integer |stats.ncaa.org team id of the home team, new every season; NA for a team outside Division I. |
#'    |home_team_espn_team_id |integer |ESPN team id of the home team; NA when the team has no match. |
#'    |espn_game_id |integer |ESPN game id matched to the contest; NA when no ESPN game was matched. |
#'    |season |integer |Season, as the year it ends in (2027 is 2026-27). |
#'
#' @source The `ncaa_wbb_team_stats` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_wbb_team_stats>, published by <https://github.com/sportsdataverse/ncaa-wbb-hoops-data>.
#' @export
#' @family NCAA WBB loader functions
#' @examples
#' \donttest{
#'   try(load_ncaa_wbb_team_stats(seasons = most_recent_wbb_season()))
#' }
load_ncaa_wbb_team_stats <- function(seasons = most_recent_wbb_season(), ...,
                                     dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "ncaa_wbb_team_stats", "ncaa_wbb_team_stats", 2027,
    fn = "load_ncaa_wbb_team_stats", default = missing(seasons),
    last = most_recent_wbb_season(), id_cols = .ncaa_wbb_box_tab_ids,
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' @title
#' **Load NCAA women's college basketball line scores, team stats and officials from the data repo**
#' @rdname load_ncaa_wbb_linescore
#' @description `load_ncaa_wbb_officials()` loads the `ncaa_wbb_officials`
#'   release: the officials who worked each women's college basketball game,
#'   from its stats.ncaa.org officials page. [load_wbb_officials()] reads
#'   ESPN's list, which goes back further and has ESPN's own official ids.
#'   Seasons start at 2027 (2026-27), the first one published, and hold only
#'   the games whose page has been captured.
#' @return `load_ncaa_wbb_officials()` returns a `wehoop_data` tibble with one row per
#'   game and official.
#'
#'    |col_name |types |description |
#'    |:--------|:-----|:-----------|
#'    |contest_id |integer |stats.ncaa.org contest (game) id (e.g., 6607281). |
#'    |role |character |The official's role in the crew; NA on every row of the first season, because the page gives none. |
#'    |official |character |Official's name, as the page prints it. |
#'    |espn_game_id |integer |ESPN game id matched to the contest; NA when no ESPN game was matched. |
#'    |season |integer |Season, as the year it ends in (2027 is 2026-27). |
#'
#' @source The `ncaa_wbb_officials` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_wbb_officials>, published by <https://github.com/sportsdataverse/ncaa-wbb-hoops-data>.
#' @export
#' @family NCAA WBB loader functions
#' @examples
#' \donttest{
#'   try(load_ncaa_wbb_officials(seasons = most_recent_wbb_season()))
#' }
load_ncaa_wbb_officials <- function(seasons = most_recent_wbb_season(), ...,
                                    dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "ncaa_wbb_officials", "ncaa_wbb_officials", 2027,
    fn = "load_ncaa_wbb_officials", default = missing(seasons),
    last = most_recent_wbb_season(), id_cols = .ncaa_wbb_box_tab_ids,
    dbConnection = dbConnection, tablename = tablename, ...
  )
}
