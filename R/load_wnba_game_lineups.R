# What a WNBA team did with each player, stint and unit on the floor, built from the WNBA Stats
# play-by-play and lineups. The calendar-year twins of hoopR's load_nba_game_*() loaders.

#' **Load each WNBA player's on-off results by game**
#' @name load_wnba_game_on_off
NULL
#' @title
#' **Load each WNBA player's on-off results by game from the data repo**
#' @rdname load_wnba_game_on_off
#' @description Loads the `wnba_game_on_off` release: one row per player and game, with
#'   the team's points, possessions and ratings while the player was on the floor, while
#'   they were off it, and the difference. Every rating has its sample size in a `_n`
#'   column. One game is a small sample: to rate a season, add up the points and
#'   possessions and divide once.
#' @param seasons A vector of 4-digit years, the season's calendar year. Published
#'   coverage starts at 1997. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per player and game. With both
#'   `dbConnection` and `tablename`, it writes the table to the database and returns
#'   `NULL`.
#'
#'    |col_name      |types    |description|
#'    |:-------------|:--------|:----------|
#'    |season        |integer  |Season, the calendar year.|
#'    |game_id       |character|stats.wnba.com game id (e.g. 1022500101).|
#'    |team_id       |integer  |stats.wnba.com team id.|
#'    |opp_team_id   |integer  |The opponent's team id.|
#'    |player_id     |integer  |stats.wnba.com player (person) id.|
#'    |minutes_on    |numeric  |Game-clock minutes of the team's game with the player on the floor.|
#'    |poss_on       |integer  |The team's offensive possessions with the player on the floor (a possession belongs to the five on the floor when it starts).|
#'    |opp_poss_on   |integer  |The team's defensive possessions with the player on the floor.|
#'    |pts_on        |integer  |The team's points with the player on the floor, each scoring action credited to the lineup at that action (a free throw to the lineup at the last foul).|
#'    |opp_pts_on    |integer  |The opponent's points with the player on the floor, credited as pts_on is.|
#'    |plus_minus_on |integer  |pts_on - opp_pts_on.|
#'    |off_rtg_on    |numeric  |Offensive rating with the player on the floor: pts_on per 100 poss_on; NA with no possessions.|
#'    |def_rtg_on    |numeric  |Defensive rating with the player on the floor: opp_pts_on per 100 opp_poss_on; NA with no possessions.|
#'    |net_rtg_on    |numeric  |Net rating with the player on the floor: off_rtg_on - def_rtg_on; NA when either is NA.|
#'    |minutes_off   |numeric  |Game-clock minutes of the team's game with the player off the floor (the rest of the team's game).|
#'    |poss_off      |integer  |The team's offensive possessions with the player off the floor (the rest of the team's game) (a possession belongs to the five on the floor when it starts).|
#'    |opp_poss_off  |integer  |The team's defensive possessions with the player off the floor (the rest of the team's game).|
#'    |pts_off       |integer  |The team's points with the player off the floor (the rest of the team's game), each scoring action credited to the lineup at that action (a free throw to the lineup at the last foul).|
#'    |opp_pts_off   |integer  |The opponent's points with the player off the floor (the rest of the team's game), credited as pts_off is.|
#'    |plus_minus_off|integer  |pts_off - opp_pts_off.|
#'    |off_rtg_off   |numeric  |Offensive rating with the player off the floor (the rest of the team's game): pts_off per 100 poss_off; NA with no possessions.|
#'    |def_rtg_off   |numeric  |Defensive rating with the player off the floor (the rest of the team's game): opp_pts_off per 100 opp_poss_off; NA with no possessions.|
#'    |net_rtg_off   |numeric  |Net rating with the player off the floor (the rest of the team's game): off_rtg_off - def_rtg_off; NA when either is NA.|
#'    |off_rtg_diff  |numeric  |On-off offensive rating: off_rtg_on - off_rtg_off; NA when either is NA.|
#'    |def_rtg_diff  |numeric  |On-off defensive rating: def_rtg_on - def_rtg_off; NA when either is NA.|
#'    |net_rtg_diff  |numeric  |On-off net rating: net_rtg_on - net_rtg_off; NA when either is NA.|
#'    |off_rtg_on_n  |integer  |Sample size of off_rtg_on: poss_on.|
#'    |def_rtg_on_n  |integer  |Sample size of def_rtg_on: opp_poss_on.|
#'    |net_rtg_on_n  |integer  |Sample size of net_rtg_on: poss_on + opp_poss_on.|
#'    |off_rtg_off_n |integer  |Sample size of off_rtg_off: poss_off.|
#'    |def_rtg_off_n |integer  |Sample size of def_rtg_off: opp_poss_off.|
#'    |net_rtg_off_n |integer  |Sample size of net_rtg_off: poss_off + opp_poss_off.|
#'    |off_rtg_diff_n|integer  |Sample size of off_rtg_diff: the smaller of off_rtg_on_n and off_rtg_off_n.|
#'    |def_rtg_diff_n|integer  |Sample size of def_rtg_diff: the smaller of def_rtg_on_n and def_rtg_off_n.|
#'    |net_rtg_diff_n|integer  |Sample size of net_rtg_diff: the smaller of net_rtg_on_n and net_rtg_off_n.|
#'
#' @source The `wnba_game_on_off` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_game_on_off>, built by <https://github.com/sportsdataverse/wehoop-wnba-stats-data>.
#' @export
#' @family WNBA loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_game_on_off(seasons = most_recent_wnba_season()))
#' }
load_wnba_game_on_off <- function(seasons = most_recent_wnba_season(), ...,
                                  dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "wnba_game_on_off", "wnba_game_on_off", 1997,
    fn = "load_wnba_game_on_off", default = missing(seasons),
    last = most_recent_wnba_season(),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}

#' **Load every stint of every WNBA player**
#' @name load_wnba_game_stints
NULL
#' @title
#' **Load every stint of every WNBA player from the data repo**
#' @rdname load_wnba_game_stints
#' @description Loads the `wnba_game_stints` release: one row per stint, a stretch of one
#'   period with the player on the floor. It has the clock at both ends, the points and
#'   possessions of each side, and the player's own box score in the stint. A player who
#'   stays on through a period break starts a new stint.
#' @param seasons A vector of 4-digit years, the season's calendar year. Published
#'   coverage starts at 1997. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per player, game and stint. With
#'   both `dbConnection` and `tablename`, it writes the table to the database and returns
#'   `NULL`.
#'
#'    |col_name    |types    |description|
#'    |:-----------|:--------|:----------|
#'    |season      |integer  |Season, the calendar year.|
#'    |game_id     |character|stats.wnba.com game id (e.g. 1022500101).|
#'    |team_id     |integer  |stats.wnba.com team id.|
#'    |opp_team_id |integer  |The opponent's team id.|
#'    |player_id   |integer  |stats.wnba.com player (person) id.|
#'    |stint_number|integer  |The stint's place among the player's stints in the game, from 1 in game order. A stint is a run of consecutive actions of one period with them on the floor.|
#'    |period      |integer  |Period of the stint (a stint never spans a period end).|
#'    |clock_in    |numeric  |Period clock (seconds left) when the stint began: the clock at the action before their first.|
#'    |clock_out   |numeric  |Period clock (seconds left) when the stint ended: the clock at their last action.|
#'    |seconds     |numeric  |Game-clock seconds of the stint: the clock that ran into each of its actions.|
#'    |minutes     |numeric  |Game-clock minutes of the stint (seconds / 60).|
#'    |poss        |integer  |Offensive possessions that started during the stint (each counted on the lineup at the action that starts it).|
#'    |opp_poss    |integer  |Defensive possessions that started during the stint, counted as poss is.|
#'    |pts         |integer  |The team's points during the stint, each scoring action credited to the lineup at that action (a free throw to the lineup at the last foul).|
#'    |opp_pts     |integer  |The opponent's points during the stint, credited as pts is.|
#'    |plus_minus  |integer  |The stint's +/-: pts - opp_pts.|
#'    |points      |integer  |Points the player scored: 2 or 3 per made field goal and 1 per made free throw, their own, on the stint's actions.|
#'    |fgm         |integer  |Field goals made, their own, on the stint's actions.|
#'    |fga         |integer  |Field goals attempted, their own, on the stint's actions.|
#'    |fg3m        |integer  |Three-pointers made, their own, on the stint's actions.|
#'    |fg3a        |integer  |Three-pointers attempted, their own, on the stint's actions.|
#'    |ftm         |integer  |Free throws made, their own, on the stint's actions.|
#'    |fta         |integer  |Free throws attempted, their own, on the stint's actions.|
#'    |oreb        |integer  |Offensive rebounds (a team rebound is no player's), their own, on the stint's actions.|
#'    |dreb        |integer  |Defensive rebounds (a team rebound is no player's), their own, on the stint's actions.|
#'    |reb         |integer  |Total rebounds in the stint: oreb + dreb.|
#'    |ast         |integer  |Assists: made field goals the play-by-play credits them as the passer on, their own, on the stint's actions.|
#'    |stl         |integer  |Steals, their own, on the stint's actions.|
#'    |blk         |integer  |Blocked shots, their own, on the stint's actions.|
#'    |tov         |integer  |Turnovers (a team turnover is no player's), their own, on the stint's actions.|
#'    |pf          |integer  |Personal fouls (technicals are not counted), their own, on the stint's actions.|
#'
#' @source The `wnba_game_stints` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_game_stints>, built by <https://github.com/sportsdataverse/wehoop-wnba-stats-data>.
#' @export
#' @family WNBA loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_game_stints(seasons = most_recent_wnba_season()))
#' }
load_wnba_game_stints <- function(seasons = most_recent_wnba_season(), ...,
                                  dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "wnba_game_stints", "wnba_game_stints", 1997,
    fn = "load_wnba_game_stints", default = missing(seasons),
    last = most_recent_wnba_season(),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}

#' **Load every WNBA unit of one to five players by game**
#' @name load_wnba_game_units
NULL
#' @title
#' **Load every WNBA unit of one to five players by game from the data repo**
#' @rdname load_wnba_game_units
#' @description Loads the `wnba_game_units` release: one row per game, team and unit of
#'   one to five players (`n_players`), with the unit's minutes, possessions, points for
#'   and against, ratings, four factors and shot mix. The same minutes are counted again
#'   at every unit size, so filter on `n_players` before adding rows up; `n_players == 5`
#'   is the full lineup.
#' @param seasons A vector of 4-digit years, the season's calendar year. Published
#'   coverage starts at 1997. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per game, team and unit. With both
#'   `dbConnection` and `tablename`, it writes the table to the database and returns
#'   `NULL`.
#'
#'    |col_name      |types    |description|
#'    |:-------------|:--------|:----------|
#'    |season        |integer  |Season, the calendar year.|
#'    |game_id       |character|stats.wnba.com game id (e.g. 1022500101).|
#'    |team_id       |integer  |stats.wnba.com team id.|
#'    |opp_team_id   |integer  |The opponent's team id.|
#'    |n_players     |integer  |Unit size: 1 to 5 players.|
#'    |lineup_id     |character|The unit's player ids, sorted and joined with '-'.|
#'    |player_1      |integer  |Player 1 of the unit, in lineup_id order; NA past n_players.|
#'    |player_2      |integer  |Player 2 of the unit, in lineup_id order; NA past n_players.|
#'    |player_3      |integer  |Player 3 of the unit, in lineup_id order; NA past n_players.|
#'    |player_4      |integer  |Player 4 of the unit, in lineup_id order; NA past n_players.|
#'    |player_5      |integer  |Player 5 of the unit, in lineup_id order; NA past n_players.|
#'    |minutes       |numeric  |Game-clock minutes the unit's players were all on the floor together (seconds / 60).|
#'    |seconds       |numeric  |Game-clock seconds the unit's players were all on the floor together.|
#'    |poss          |integer  |Offensive possessions with the unit on the floor (a possession counts for the five on the floor when it starts).|
#'    |opp_poss      |integer  |Defensive possessions with the unit on the floor, counted as poss is.|
#'    |pts           |integer  |The team's points with the unit on the floor, each scoring action credited to the lineup at that action (a free throw to the lineup at the last foul).|
#'    |opp_pts       |integer  |The opponent's points with the unit on the floor, credited as pts is.|
#'    |plus_minus    |integer  |The unit's +/- in the game: pts - opp_pts.|
#'    |off_rtg       |numeric  |Offensive rating: pts per 100 poss. NA with a zero denominator.|
#'    |def_rtg       |numeric  |Defensive rating: opp_pts per 100 opp_poss. NA with a zero denominator.|
#'    |net_rtg       |numeric  |Net rating: off_rtg - def_rtg; NA when either is NA.|
#'    |efg_pct       |numeric  |Effective field-goal percentage, (FGM + 0.5 * 3PM) / FGA, as a fraction. NA with a zero denominator.|
#'    |tov_pct       |numeric  |Turnovers per offensive possession, as a fraction. NA with a zero denominator.|
#'    |orb_pct       |numeric  |Offensive-rebound rate: own offensive rebounds over own offensive rebounds plus the opponent's defensive rebounds. NA with a zero denominator.|
#'    |ft_rate       |numeric  |Free-throw rate: FTA / FGA. NA with a zero denominator.|
#'    |opp_efg_pct   |numeric  |The opponent's effective field-goal percentage with the unit on the floor. NA with a zero denominator.|
#'    |opp_tov_pct   |numeric  |The opponent's turnovers per defensive possession, as a fraction. NA with a zero denominator.|
#'    |opp_orb_pct   |numeric  |The opponent's offensive-rebound rate with the unit on the floor. NA with a zero denominator.|
#'    |opp_ft_rate   |numeric  |The opponent's free-throw rate: FTA / FGA. NA with a zero denominator.|
#'    |rim_rate      |numeric  |Share of the unit's field-goal attempts at the rim (a two under 4 feet). NA with a zero denominator.|
#'    |mid_rate      |numeric  |Share of the unit's field-goal attempts that are other twos (mid-range). NA with a zero denominator.|
#'    |fg3_rate      |numeric  |Share of the unit's field-goal attempts that are threes. NA with a zero denominator.|
#'    |rim_pct       |numeric  |Field-goal percentage at the rim, as a fraction. NA with a zero denominator.|
#'    |mid_pct       |numeric  |Mid-range field-goal percentage, as a fraction. NA with a zero denominator.|
#'    |fg3_pct       |numeric  |Three-point percentage, as a fraction. NA with a zero denominator.|
#'    |opp_rim_rate  |numeric  |Share of the opponent's field-goal attempts at the rim with the unit on the floor. NA with a zero denominator.|
#'    |opp_mid_rate  |numeric  |Share of the opponent's field-goal attempts that are mid-range twos. NA with a zero denominator.|
#'    |opp_fg3_rate  |numeric  |Share of the opponent's field-goal attempts that are threes. NA with a zero denominator.|
#'    |opp_rim_pct   |numeric  |The opponent's field-goal percentage at the rim. NA with a zero denominator.|
#'    |opp_mid_pct   |numeric  |The opponent's mid-range field-goal percentage with the unit on the floor. NA with a zero denominator.|
#'    |opp_fg3_pct   |numeric  |The opponent's three-point percentage with the unit on the floor. NA with a zero denominator.|
#'    |off_rtg_n     |integer  |Sample size of off_rtg: poss.|
#'    |def_rtg_n     |integer  |Sample size of def_rtg: opp_poss.|
#'    |net_rtg_n     |integer  |Sample size of net_rtg: poss + opp_poss.|
#'    |efg_pct_n     |integer  |Sample size of efg_pct: the unit's field-goal attempts.|
#'    |tov_pct_n     |integer  |Sample size of tov_pct: poss.|
#'    |orb_pct_n     |integer  |Sample size of orb_pct: the unit's offensive-rebound chances.|
#'    |ft_rate_n     |integer  |Sample size of ft_rate: the unit's field-goal attempts.|
#'    |opp_efg_pct_n |integer  |Sample size of opp_efg_pct: the opponent's field-goal attempts.|
#'    |opp_tov_pct_n |integer  |Sample size of opp_tov_pct: opp_poss.|
#'    |opp_orb_pct_n |integer  |Sample size of opp_orb_pct: the opponent's offensive-rebound chances.|
#'    |opp_ft_rate_n |integer  |Sample size of opp_ft_rate: the opponent's field-goal attempts.|
#'    |rim_rate_n    |integer  |Sample size of rim_rate: the unit's field-goal attempts.|
#'    |mid_rate_n    |integer  |Sample size of mid_rate: the unit's field-goal attempts.|
#'    |fg3_rate_n    |integer  |Sample size of fg3_rate: the unit's field-goal attempts.|
#'    |rim_pct_n     |integer  |Sample size of rim_pct: the unit's rim attempts.|
#'    |mid_pct_n     |integer  |Sample size of mid_pct: the unit's mid-range attempts.|
#'    |fg3_pct_n     |integer  |Sample size of fg3_pct: the unit's three-point attempts.|
#'    |opp_rim_rate_n|integer  |Sample size of opp_rim_rate: the opponent's field-goal attempts.|
#'    |opp_mid_rate_n|integer  |Sample size of opp_mid_rate: the opponent's field-goal attempts.|
#'    |opp_fg3_rate_n|integer  |Sample size of opp_fg3_rate: the opponent's field-goal attempts.|
#'    |opp_rim_pct_n |integer  |Sample size of opp_rim_pct: the opponent's rim attempts.|
#'    |opp_mid_pct_n |integer  |Sample size of opp_mid_pct: the opponent's mid-range attempts.|
#'    |opp_fg3_pct_n |integer  |Sample size of opp_fg3_pct: the opponent's three-point attempts.|
#'
#' @source The `wnba_game_units` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_game_units>, built by <https://github.com/sportsdataverse/wehoop-wnba-stats-data>.
#' @export
#' @family WNBA loader functions
#' @examplesIf interactive()
#' \donttest{
#'   # A season of this table is a multi-MB download, so the example runs interactively only.
#'   try(load_wnba_game_units(seasons = most_recent_wnba_season()))
#' }
load_wnba_game_units <- function(seasons = most_recent_wnba_season(), ...,
                                 dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "wnba_game_units", "wnba_game_units", 1997,
    fn = "load_wnba_game_units", default = missing(seasons),
    last = most_recent_wnba_season(),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}
