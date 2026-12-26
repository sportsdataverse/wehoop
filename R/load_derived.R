# -----------------------------------------------------------------------------
# Season tables wehoop-wbb-data and wehoop-wnba-data build from the box scores
# and the shots: rolling shooting windows, field-goal percentage by shot
# distance and team-game percentiles. Names, arguments and season floors mirror
# sportsdataverse-py's loaders, so the R and Python calls read the same files.
# -----------------------------------------------------------------------------

#' **Load women's college basketball shooting form over rolling shot windows**
#' @name load_wbb_rolling_windows
NULL
#' @title
#' **Load women's college basketball shooting form over rolling shot windows from the data repo**
#' @rdname load_wbb_rolling_windows
#' @description Loads the `espn_womens_college_basketball_rolling_windows` release:
#'   every Division I shooter's make rate over her last `window_n` (50 and
#'   200) field-goal attempts (`metric = "fg_pct"`) and three-point attempts
#'   (`"fg3_pct"`), computed from [load_wbb_shots()]. Windows count attempts,
#'   not games, and cross season boundaries: `cur` is the latest window,
#'   `prev` the window before it, `season_start` the window entering the
#'   season and `career_baseline` every attempt before `cur`'s window. Keep
#'   `qualified` rows before ranking or comparing players. `entity_id` is the
#'   ESPN athlete id and `team_id` the ESPN team id, both integer: they join
#'   `athlete_id` and `team_id` in [load_wbb_player_box()].
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2004 (2003-04). Pass `seasons = TRUE` for
#'   every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per player per metric per window size.
#'
#'    |col_name       |types    |description|
#'    |:--------------|:--------|:----------|
#'    |season         |integer  |Season the windows run through, as the year it ends in (2026 = 2025-26).|
#'    |entity_type    |character|Always "player".|
#'    |entity_id      |integer  |ESPN athlete id of the shooter. It follows the player across seasons and schools.|
#'    |entity_name    |character|Shooter's name from the play-by-play; ESPN left it out of about a quarter of the shots from 2004 to 2013, so it can be `NA` there.|
#'    |team_id        |integer  |ESPN team id of the shooter's latest counted attempt through the season.|
#'    |metric         |character|What the row measures: "fg_pct" or "fg3_pct".|
#'    |window_unit    |character|What the window counts: "fga" (every field-goal attempt) or "fg3a" (three-point attempts), regular season and postseason.|
#'    |window_n       |integer  |Window size in attempts (50 or 200), not games.|
#'    |cur            |numeric  |Make rate over the player's last n attempts through the season (the current window).|
#'    |prev           |numeric  |Make rate over the `window_n` attempts just before the current window; `NA` unless that whole window exists.|
#'    |season_start   |numeric  |Make rate over the last `window_n` attempts before the season began; `NA` unless the player had taken that many by then.|
#'    |career_baseline|numeric  |Make rate over every recorded attempt (2003-04 on) before the current window; `NA` unless there are at least `window_n` of them.|
#'    |delta_prev     |numeric  |cur - prev; `NA` when either side is `NA`.|
#'    |delta_season   |numeric  |cur - `season_start`; `NA` when either side is `NA`.|
#'    |delta_career   |numeric  |cur - `career_baseline`; `NA` when either side is `NA`.|
#'    |delta_prev_rank|integer  |Rank of `delta_prev` among the season's `qualified` rows of the same window, 1 = biggest riser; ties share the lowest rank.|
#'    |n              |integer  |Attempts the current window holds, `window_n`, or fewer for a player who has not taken that many.|
#'    |qualified      |logical  |`TRUE` when n equals `window_n`. Filter on it before ranking players.|
#'    |last_event_date|Date     |Date of the player's latest counted attempt through the season.|
#'    |as_of_date     |Date     |Date of the latest counted attempt in the league that season, the date the windows are current through.|
#'    |id_source      |character|Whose player ids `entity_id` holds: always "espn".|
#'
#' @source The `espn_womens_college_basketball_rolling_windows` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_womens_college_basketball_rolling_windows>, published by <https://github.com/sportsdataverse/wehoop-wbb-data>.
#' @export
#' @family WBB loader functions
#' @examples
#' \donttest{
#'   try(load_wbb_rolling_windows(seasons = most_recent_wbb_season()))
#' }
load_wbb_rolling_windows <- function(seasons = most_recent_wbb_season(), ...,
                                     dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "espn_womens_college_basketball_rolling_windows", "rolling_windows", 2004,
    fn = "load_wbb_rolling_windows", default = missing(seasons),
    last = most_recent_wbb_season(), id_cols = c("entity_id", "team_id"),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load women's college basketball field-goal percentage by shot distance**
#' @name load_ncaa_wbb_metric_curves
NULL
#' @title
#' **Load women's college basketball field-goal percentage by shot distance from the data repo**
#' @rdname load_ncaa_wbb_metric_curves
#' @description Loads the `ncaa_wbb_metric_curves` release: field-goal percentage by
#'   shot distance for the league, every team and every player of a season,
#'   computed from [load_ncaa_wbb_shots()] (the stats.ncaa.org shot charts).
#'   One row per entity per distance bucket (`x_lo` inclusive, `x_hi`
#'   exclusive, in feet); an empty bucket has no row. A team row's
#'   `entity_id` and a player row's `team_id` are ESPN team ids. A player
#'   row's `entity_id` is the stats.ncaa.org player id, which is new every
#'   season: `ncaa_player_id` in [load_wbb_player_crosswalk()] maps it to
#'   ESPN. `down` and `epa_per_att` are always `NA` (the football columns of
#'   the cross-league contract).
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2019 (2018-19). Pass `seasons = TRUE` for
#'   every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per entity per distance bucket.
#'
#'    |col_name   |types    |description|
#'    |:----------|:--------|:----------|
#'    |season     |integer  |Season of the shot charts, as the year it ends in (2026 = 2025-26).|
#'    |entity_type|character|Which aggregate the row is: "league", "team" or "player".|
#'    |entity_id  |integer  |ESPN team id on a team row, the stats.ncaa.org player id on a player row (a new one every season); `NA` on the league row.|
#'    |entity_name|character|NCAA team name on a team row, the shooter's name on a player row, `NA` on the league row.|
#'    |team_id    |integer  |ESPN team id of the player's team; `NA` on league and team rows (a team row's id is `entity_id`).|
#'    |id_source  |character|Whose player ids `entity_id` holds: always "ncaa" (stats.ncaa.org).|
#'    |metric     |character|Always "fg_pct_by_shot_distance".|
#'    |down       |integer  |`NA` on every row; only the football curves of the shared contract use it.|
#'    |x_lo       |numeric  |Lower edge of the shot-distance bucket in feet, inclusive.|
#'    |x_hi       |numeric  |Upper edge of the shot-distance bucket in feet, exclusive.|
#'    |attempts   |integer  |Field-goal attempts in the bucket. An empty bucket has no row.|
#'    |successes  |integer  |Made field goals in the bucket.|
#'    |rate       |numeric  |Field-goal percentage in the bucket as a fraction, successes / attempts, with no smoothing.|
#'    |epa_per_att|numeric  |`NA` on every row; only the football curves of the shared contract use it.|
#'
#' @source The `ncaa_wbb_metric_curves` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_wbb_metric_curves>, published by <https://github.com/sportsdataverse/wehoop-wbb-data>.
#' @export
#' @family NCAA WBB loader functions
#' @examples
#' \donttest{
#'   try(load_ncaa_wbb_metric_curves(seasons = most_recent_wbb_season()))
#' }
load_ncaa_wbb_metric_curves <- function(seasons = most_recent_wbb_season(), ...,
                                        dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "ncaa_wbb_metric_curves", "metric_curves", 2019,
    fn = "load_ncaa_wbb_metric_curves", default = missing(seasons),
    last = most_recent_wbb_season(), id_cols = c("entity_id", "team_id"),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load blended women's college basketball player ratings**
#' @name load_ncaa_wbb_blended_rating
NULL
#' @title
#' **Load blended women's college basketball player ratings from the data repo**
#' @rdname load_ncaa_wbb_blended_rating
#' @description Loads the `ncaa_wbb_blended_rating` release: women's college
#'   basketball players rated season by season, in points per 100 possessions
#'   against an average Division I player, from the box score and on-court
#'   results together. `offense`, `defense` and `rating` are all better when
#'   higher. One row per player per season; those under 1,000 possessions have
#'   no rating (`has_rating` is `FALSE`).
#'
#'   `person_id` follows a player from season to season, though about 2 in 100
#'   returning players have a new one. `player_id` and `team_id` are the
#'   stats.ncaa.org ids, which are new every season; they are integers, as in
#'   the other `load_ncaa_wbb_*()` loaders. [load_ncaa_wbb_rapm()] is a
#'   different rating that reads on-court results only, so don't rank the two
#'   together.
#'
#'   The 2027 file is a snapshot of games through December 23, 2026 and is
#'   not updated daily.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2013 (2012-13). Pass `seasons = TRUE` for
#'   every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per player-season.
#'
#'    |col_name   |types    |description|
#'    |:----------|:--------|:----------|
#'    |season     |integer  |Season as its 4-digit ending year (2026 = 2025-26).|
#'    |person_id  |character|Id that follows a player from season to season and team to team, linked by name, height and class on the rosters of consecutive seasons. A few links are missed (a skipped season, a namesake, a changed name), so about 2 in 100 returning players have a new id. A player no roster lists has an id made from the season, team and name instead ('name:2013:Brown:...'), good for that season only.|
#'    |player_id  |integer  |stats.ncaa.org player id. The site gives a player a new one every season; `NA` when there is no roster entry for the player.|
#'    |player     |character|Player name, from the season's roster where it lists the player.|
#'    |team_id    |integer  |stats.ncaa.org team id, which is new every season. It is not an ESPN team id.|
#'    |team       |character|Team name on stats.ncaa.org.|
#'    |class      |character|Class that season as the roster lists it, for example 'Fr.' or 'Sr.'; '---' where the roster leaves it out, `NA` when there is no roster entry.|
#'    |position   |character|Position that season as the roster lists it, for example 'G' or 'F'; empty text where the roster leaves it out, `NA` when there is no roster entry.|
#'    |minutes    |numeric  |Minutes played in the season.|
#'    |off_poss   |integer  |Offensive possessions the player was on the court for.|
#'    |def_poss   |integer  |Defensive possessions the player was on the court for.|
#'    |has_rating |logical  |`TRUE` when the player has a rating: at least 1,000 possessions, offense and defense together.|
#'    |offense    |numeric  |Points per 100 possessions the player adds on offense, against an average Division I player; higher is better. `NA` when `has_rating` is `FALSE`.|
#'    |defense    |numeric  |Points per 100 possessions the player prevents on defense, against an average Division I player; higher is better here too. `NA` when `has_rating` is `FALSE`.|
#'    |rating     |numeric  |offense plus defense: points per 100 possessions against an average Division I player, from the box score and on-court results together. A different rating from `rapm_net` in [load_ncaa_wbb_rapm()], which reads on-court results only. `NA` when `has_rating` is `FALSE`.|
#'    |low_80     |numeric  |Low end of the 80 percent range for where the rating will stand at the end of the season in progress. Filled only in files built from February 1 to the end of March of that season; `NA` in every file published in December 2026.|
#'    |high_80    |numeric  |High end of the same 80 percent range as `low_80`, `NA` whenever `low_80` is.|
#'    |team_rating|numeric  |The team's own rating that season, in points per 100 possessions on the same scale; the same for every player on the team.|
#'
#' @source The `ncaa_wbb_blended_rating` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_wbb_blended_rating>, published by <https://github.com/sportsdataverse/sportsdataverse-data>.
#' @export
#' @family NCAA WBB loader functions
#' @examples
#' \donttest{
#'   try(load_ncaa_wbb_blended_rating(seasons = most_recent_wbb_season()))
#' }
load_ncaa_wbb_blended_rating <- function(seasons = most_recent_wbb_season(), ...,
                                         dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "ncaa_wbb_blended_rating", "ncaa_wbb_blended_rating", 2013,
    fn = "load_ncaa_wbb_blended_rating", default = missing(seasons),
    last = most_recent_wbb_season(), id_cols = c("player_id", "team_id"),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load women's college basketball team-game percentiles**
#' @name load_wbb_percentiles
NULL
#' @title
#' **Load women's college basketball team-game percentiles from the data repo**
#' @rdname load_wbb_percentiles
#' @description Loads the `espn_womens_college_basketball_percentiles` release: the 1st
#'   to 99th percentile of a season's Division I women's team-games. 99 rows
#'   a season, one per percentile (`pctile`), and one column per team-game
#'   rate. Each column is ranked on its own, so a row is not one team's game,
#'   and a high rung of `tov_pct` is a turnover-prone game. Columns that
#'   ESPN's early box scores did not record, such as turnovers, are `NA` in
#'   those seasons.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2004 (2003-04). Pass `seasons = TRUE` for
#'   every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per percentile per season.
#'
#'    |col_name   |types    |description|
#'    |:----------|:--------|:----------|
#'    |pctile     |numeric  |Rung of the ladder, 0.01 to 0.99. Every other cell is the value at that quantile of the season's team-games.|
#'    |pts        |numeric  |Points scored by a team in a game.|
#'    |possessions|numeric  |Estimated possessions in the game.|
#'    |pace       |numeric  |Possessions per 40 minutes.|
#'    |off_rtg    |numeric  |Points scored per 100 possessions.|
#'    |net_rtg    |numeric  |Points scored minus points allowed, per 100 possessions.|
#'    |efg_pct    |numeric  |Effective field-goal percentage as a fraction, (FGM + 0.5 * 3PM) / FGA.|
#'    |ts_pct     |numeric  |True-shooting percentage as a fraction, points / (2 * (FGA + 0.44 * FTA)).|
#'    |fg_pct     |numeric  |Field-goal percentage as a fraction.|
#'    |fg2_pct    |numeric  |Two-point field-goal percentage as a fraction.|
#'    |fg3_pct    |numeric  |Three-point field-goal percentage as a fraction.|
#'    |ft_pct     |numeric  |Free-throw percentage as a fraction.|
#'    |fg3a_rate  |numeric  |Share of field-goal attempts that were threes.|
#'    |ft_rate    |numeric  |Free-throw attempts per field-goal attempt.|
#'    |tov_pct    |numeric  |Share of plays ending in a turnover. A high rung is a turnover-prone game, not a good one.|
#'    |orb_pct    |numeric  |Share of available offensive rebounds the team took.|
#'    |drb_pct    |numeric  |Share of available defensive rebounds the team took.|
#'    |ast_pct    |numeric  |Assists per made field goal; `NA` before the season most box scores record assists.|
#'    |stl_pct    |numeric  |Steals per opponent possession.|
#'    |blk_pct    |numeric  |Blocks per opponent two-point attempt.|
#'    |reb        |numeric  |Total rebounds by a team in a game.|
#'    |ast        |numeric  |Assists by a team in a game.|
#'    |stl        |numeric  |Steals by a team in a game.|
#'    |blk        |numeric  |Blocks by a team in a game.|
#'    |tov        |numeric  |Turnovers by a team in a game.|
#'    |season     |integer  |Season end-year (2026 = the 2025-26 season).|
#'    |team_games |integer  |Team-games between Division I teams the ladder ranks. ESPN's box scores cover only part of the schedule before 2016-17.|
#'
#' @source The `espn_womens_college_basketball_percentiles` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_womens_college_basketball_percentiles>, published by <https://github.com/sportsdataverse/wehoop-wbb-data>.
#' @export
#' @family WBB loader functions
#' @examples
#' \donttest{
#'   try(load_wbb_percentiles(seasons = most_recent_wbb_season()))
#' }
load_wbb_percentiles <- function(seasons = most_recent_wbb_season(), ...,
                                 dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "espn_womens_college_basketball_percentiles", "percentiles", 2004,
    fn = "load_wbb_percentiles", default = missing(seasons),
    last = most_recent_wbb_season(),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load the WNBA team-game percentiles**
#' @name load_wnba_percentiles
NULL
#' @title
#' **Load the WNBA team-game percentiles from the data repo**
#' @rdname load_wnba_percentiles
#' @description Loads the `espn_wnba_percentiles` release: the 1st to 99th percentile of
#'   a season's WNBA team-games (regular season and playoffs; the All-Star
#'   games and the Commissioner's Cup final are left out). 99 rows a season,
#'   one per percentile (`pctile`), and one column per team-game rate. Each
#'   column is ranked on its own, so a row is not one team's game, and a high
#'   rung of `tov_pct` is a turnover-prone game.
#' @param seasons A vector of 4-digit years, the season's calendar year. Published
#'   coverage starts at 2004. Pass `seasons = TRUE` for every published
#'   season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per percentile per season.
#'
#'    |col_name   |types    |description|
#'    |:----------|:--------|:----------|
#'    |pctile     |numeric  |Rung of the ladder, 0.01 to 0.99. Every other cell is the value at that quantile of the season's team-games.|
#'    |pts        |numeric  |Points scored by a team in a game.|
#'    |possessions|numeric  |Estimated possessions in the game.|
#'    |pace       |numeric  |Possessions per 40 minutes.|
#'    |off_rtg    |numeric  |Points scored per 100 possessions.|
#'    |net_rtg    |numeric  |Points scored minus points allowed, per 100 possessions.|
#'    |efg_pct    |numeric  |Effective field-goal percentage as a fraction, (FGM + 0.5 * 3PM) / FGA.|
#'    |ts_pct     |numeric  |True-shooting percentage as a fraction, points / (2 * (FGA + 0.44 * FTA)).|
#'    |fg_pct     |numeric  |Field-goal percentage as a fraction.|
#'    |fg2_pct    |numeric  |Two-point field-goal percentage as a fraction.|
#'    |fg3_pct    |numeric  |Three-point field-goal percentage as a fraction.|
#'    |ft_pct     |numeric  |Free-throw percentage as a fraction.|
#'    |fg3a_rate  |numeric  |Share of field-goal attempts that were threes.|
#'    |ft_rate    |numeric  |Free-throw attempts per field-goal attempt.|
#'    |tov_pct    |numeric  |Share of plays ending in a turnover. A high rung is a turnover-prone game, not a good one.|
#'    |orb_pct    |numeric  |Share of available offensive rebounds the team took.|
#'    |drb_pct    |numeric  |Share of available defensive rebounds the team took.|
#'    |ast_pct    |numeric  |Assists per made field goal.|
#'    |stl_pct    |numeric  |Steals per opponent possession.|
#'    |blk_pct    |numeric  |Blocks per opponent two-point attempt.|
#'    |reb        |numeric  |Offensive plus defensive rebounds by a team in a game. Team rebounds are left out: ESPN counts them in some seasons only.|
#'    |ast        |numeric  |Assists by a team in a game.|
#'    |stl        |numeric  |Steals by a team in a game.|
#'    |blk        |numeric  |Blocks by a team in a game.|
#'    |tov        |numeric  |Turnovers by a team in a game.|
#'    |season     |integer  |Season year (the year the season ends in; WNBA seasons are single-year).|
#'    |team_games |integer  |Regular-season and playoff team-games the ladder ranks. ESPN has no box score for about one game in ten of 2004.|
#'
#' @source The `espn_wnba_percentiles` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_percentiles>, published by <https://github.com/sportsdataverse/wehoop-wnba-data>.
#' @export
#' @family WNBA loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_percentiles(seasons = most_recent_wnba_season()))
#' }
load_wnba_percentiles <- function(seasons = most_recent_wnba_season(), ...,
                                  dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "espn_wnba_percentiles", "percentiles", 2004,
    fn = "load_wnba_percentiles", default = missing(seasons),
    last = most_recent_wnba_season(),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}
