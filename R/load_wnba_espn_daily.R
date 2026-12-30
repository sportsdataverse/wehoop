# ESPN's WNBA injury list and head coaches, one snapshot a day. ESPN lists the present only, so
# both releases start with the first snapshot and are Parquet only.

#' **Load the daily ESPN WNBA injury lists**
#' @name load_wnba_injuries
NULL
#' @title
#' **Load the daily ESPN WNBA injury lists from the data repo**
#' @rdname load_wnba_injuries
#' @description Loads the `espn_wnba_injuries` release: daily snapshots of ESPN's WNBA
#'   injury list, one row per injured player per snapshot date (`as_of_date`), with the
#'   status, the injury and the expected return. A player still on the list repeats on
#'   every date, so filter to the latest `as_of_date` for the current list. ESPN lists the
#'   present only, so nothing before the first snapshot (September 8, 2026) can be filled in. Needs
#'   the 'arrow' package.
#' @param seasons A vector of 4-digit years, the season's calendar year. Published
#'   coverage starts at 2026. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per player and snapshot date. With
#'   both `dbConnection` and `tablename`, it writes the table to the database and returns
#'   `NULL`.
#'
#'    |col_name             |types    |description|
#'    |:--------------------|:--------|:----------|
#'    |as_of_date           |Date     |UTC date the snapshot was taken. ESPN reports current state only, so the file stacks one snapshot per day (a rerun replaces that day's rows).|
#'    |league               |character|League code ("wnba" on every row).|
#'    |season               |integer  |Season ESPN's injuries payload reports, the calendar year.|
#'    |team_id              |integer  |ESPN team id (joins to the ESPN roster and schedule assets).|
#'    |team_display_name    |character|Team's full display name on ESPN (e.g. Dallas Wings).|
#'    |injury_id            |integer  |ESPN identifier of the injury record.|
#'    |athlete_id           |integer  |ESPN athlete id, recovered from the player-card link (or the headshot URL) because ESPN omits athlete.id on this endpoint.|
#'    |athlete_display_name |character|Athlete's full name on ESPN.|
#'    |athlete_short_name   |character|Athlete's short name on ESPN (e.g. K. Plum).|
#'    |athlete_position     |character|Position abbreviation (e.g. G, F).|
#'    |athlete_position_name|character|Position name (e.g. Guard).|
#'    |status               |character|Injury status as displayed (e.g. Out, Day-To-Day).|
#'    |injury_date          |character|Date and time ESPN gives the injury record, ISO 8601 in UTC (e.g. 2026-09-08T20:42Z); can be long before as_of_date.|
#'    |type_id              |integer  |ESPN identifier of the injury status type.|
#'    |type_name            |character|ESPN constant naming the injury status (e.g. INJURY_STATUS_OUT).|
#'    |type_abbreviation    |character|Injury status abbreviation (e.g. O, DD).|
#'    |type_description     |character|Injury status in words, mostly lower case (e.g. out, day-to-day).|
#'    |detail_type          |character|Body part or reason from ESPN's details object (e.g. Knee, Coach's Decision).|
#'    |detail_location      |character|Body region of the injury; NA in every WNBA row published so far.|
#'    |detail_detail        |character|Finer detail of the injury (e.g. Surgery, Sprain); NA on most rows.|
#'    |detail_side          |character|Side of the body injured (Left, Right or Not Specified); NA when not given.|
#'    |detail_return_date   |character|Expected return date as ESPN lists it, a YYYY-MM-DD string.|
#'    |detail_fantasy_status|character|Fantasy-game status label (e.g. GTD, OUT, OFS).|
#'    |short_comment        |character|Short news note on the injury.|
#'    |long_comment         |character|Longer news note on the injury.|
#'    |source_id            |integer  |ESPN identifier of the injury record's source.|
#'    |source_description   |character|Where ESPN's injury record came from (e.g. basic/manual).|
#'
#' @source The `espn_wnba_injuries` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_injuries>.
#' @export
#' @family WNBA loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_injuries(seasons = most_recent_wnba_season()))
#' }
load_wnba_injuries <- function(seasons = most_recent_wnba_season(), ...,
                               dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "espn_wnba_injuries", "injuries", 2026,
    fn = "load_wnba_injuries", default = missing(seasons),
    last = most_recent_wnba_season(), ext = "parquet",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}

#' **Load the daily ESPN WNBA head coaches**
#' @name load_wnba_coaches
NULL
#' @title
#' **Load the daily ESPN WNBA head coaches from the data repo**
#' @rdname load_wnba_coaches
#' @description Loads the `espn_wnba_coaches` release: ESPN's list of WNBA head coaches,
#'   saved once a day, one row per coach per snapshot date (`as_of_date`). Every coach
#'   repeats on every date, so filter to one `as_of_date` for a single list. ESPN's record
#'   names no team so far, so `team_id` is `NA` on every row. ESPN keeps no history, so
#'   nothing before the first snapshot (December 16, 2026) can be filled in. Needs the 'arrow'
#'   package.
#' @param seasons A vector of 4-digit years, the season's calendar year. Published
#'   coverage starts at 2026. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per coach and snapshot date. With
#'   both `dbConnection` and `tablename`, it writes the table to the database and returns
#'   `NULL`.
#'
#'    |col_name  |types    |description|
#'    |:---------|:--------|:----------|
#'    |as_of_date|Date     |Day of the snapshot (Date, UTC). Every coach repeats on every snapshot, so filter to one as_of_date for the current list.|
#'    |league    |character|League code ("wnba" on every row).|
#'    |season    |integer  |Season of the snapshot, the calendar year.|
#'    |coach_id  |integer  |ESPN coach id.|
#'    |first_name|character|Coach's first name.|
#'    |last_name |character|Coach's last name.|
#'    |team_id   |integer  |ESPN team id of the team they coach; NA on every row so far, because ESPN's coach record for this league names no team. Use coach_id.|
#'    |experience|integer  |Years of head-coaching experience as ESPN lists it; NA on most rows.|
#'
#' @source The `espn_wnba_coaches` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_coaches>.
#' @export
#' @family WNBA loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_coaches(seasons = most_recent_wnba_season()))
#' }
load_wnba_coaches <- function(seasons = most_recent_wnba_season(), ...,
                              dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "espn_wnba_coaches", "coaches", 2026,
    fn = "load_wnba_coaches", default = missing(seasons),
    last = most_recent_wnba_season(), ext = "parquet",
    dbConnection = dbConnection, tablename = tablename, ...
  )
}
