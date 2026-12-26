# -----------------------------------------------------------------------------
# Basketball tables sportsdataverse-data builds from the published play-by-play,
# box scores, officials and shots with sportsdataverse-py: officials by season,
# team and player splits by game, and shots with the players on the court.
# Names, arguments and season floors mirror sportsdataverse-py's loaders.
# -----------------------------------------------------------------------------

#' **Load the officials of the WNBA by season**
#' @name load_wnba_official_seasons
NULL
#' @title
#' **Load the officials of the WNBA by season from the data repo**
#' @rdname load_wnba_official_seasons
#' @description Loads the `espn_wnba_official_seasons` release: how the regular-season WNBA
#'   games each official worked were played (fouls, free throws, pace, home results). It
#'   describes the games, not the official's calls, and the officials of a game share its
#'   numbers. ESPN lists some officials under two or three ids; each is one row here, under
#'   the lowest of the ids that season, so match seasons on `official_name`.
#' @param seasons A vector of 4-digit years, the season's calendar year. Published coverage
#'   starts at 2013. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per official per season.
#'
#'    |col_name               |types    |description|
#'    |:----------------------|:--------|:----------|
#'    |season                 |integer  |Season, named by the year it ends (the WNBA season is its calendar year).|
#'    |official_id            |integer  |ESPN official id where the officials release carries one (WNBA, WBB); NA where it has names only (NBA, MBB).|
#'    |official_name          |character|Official's name, whitespace-normalized; the key when official_id is NA.|
#'    |games                  |integer  |Completed games of the season type the officials table lists the official on.|
#'    |fouls_per_game         |numeric  |Both teams' fouls per game (ESPN team box fouls), over fouls_per_game_n games.|
#'    |fouls_per_game_n       |integer  |Games with a two-team box behind fouls_per_game.|
#'    |fta_per_game           |numeric  |Both teams' free-throw attempts per game, over fta_per_game_n games.|
#'    |fta_per_game_n         |integer  |Games with a two-team box behind fta_per_game.|
#'    |pace                   |numeric  |Possessions (FGA - ORB + TOV + 0.44 FTA, averaged over the two teams) per regulation length (48 minutes NBA, 40 otherwise), over the games' minutes including overtime.|
#'    |pace_n                 |integer  |Games with a box possession estimate and a known last period behind pace.|
#'    |home_win_pct           |numeric  |Share of the official's non-neutral-site games with a recorded winner that the home team won.|
#'    |home_win_pct_n         |integer  |Non-neutral-site games with a recorded home winner behind home_win_pct.|
#'    |home_minus_away_fouls  |numeric  |Home team's fouls minus the away team's, per non-neutral-site game.|
#'    |home_minus_away_fouls_n|integer  |Non-neutral-site games with a two-team box behind home_minus_away_fouls.|
#'
#' @source The `espn_wnba_official_seasons` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_official_seasons>, built by <https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.
#' @export
#' @family WNBA loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_official_seasons(seasons = most_recent_wnba_season()))
#' }
load_wnba_official_seasons <- function(seasons = most_recent_wnba_season(), ...,
                                       dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "espn_wnba_official_seasons", "official_seasons", 2013,
    fn = "load_wnba_official_seasons", default = missing(seasons),
    last = most_recent_wnba_season(),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load the WNBA team splits by game**
#' @name load_wnba_game_team_splits
NULL
#' @title
#' **Load the WNBA team splits by game from the data repo**
#' @rdname load_wnba_game_team_splits
#' @description Loads the `espn_wnba_game_team_splits` release, built from ESPN's
#'   play-by-play: transition and half court, second chances, points off turnovers, shot
#'   zones and scoring runs of each team in each WNBA game. A game ESPN has no plays for has
#'   no row.
#' @param seasons A vector of 4-digit years, the season's calendar year. Published coverage
#'   starts at 2007. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per team per game.
#'
#'    |col_name              |types    |description|
#'    |:---------------------|:--------|:----------|
#'    |game_id               |integer  |ESPN game id, the join key to the play-by-play and box-score frames.|
#'    |season                |integer  |Season, named by the year it ends (the WNBA season is its calendar year).|
#'    |team_id               |integer  |ESPN team id, the join key to the team box score.|
#'    |points                |integer  |Every point the team scored, from the play-by-play's running score (the score so far in a live game).|
#'    |possessions           |integer  |Counted possessions: runs of one offense in the play-by-play (a field-goal attempt, a non-technical free throw, a turnover or a rebound names the offense); about 3 percent below the box estimate in the pros.|
#'    |ppp                   |numeric  |Points per possession, points / possessions (ORtg / 100); NA with no possessions.|
#'    |non_possession_points |integer  |Points scored while the opponent had the ball (technical free throws), so the split families add up to points minus this.|
#'    |avg_possession_seconds|numeric  |Mean game clock from the change of possession to the possession's last event.|
#'    |transition_poss       |integer  |Count of transition possessions: a live start (after a made shot, a defensive rebound or a steal; not a period's first) with the first field-goal attempt within 8 seconds (pros) or 10 (college) of the change of possession and no timeout between.|
#'    |transition_pts        |integer  |Points scored on the transition possessions.|
#'    |transition_ppp        |numeric  |Points per transition possession; NA with none.|
#'    |half_court_poss       |integer  |Count of half-court possessions: every possession that is not transition.|
#'    |half_court_pts        |integer  |Points scored on the half-court possessions.|
#'    |half_court_ppp        |numeric  |Points per half-court possession; NA with none.|
#'    |second_chance_poss    |integer  |Count of second-chance possessions: those with an offensive rebound (not the dead-ball one between two free throws of a trip, after a technical free throw, or with no time left).|
#'    |second_chance_pts     |integer  |Points scored on the second-chance possessions.|
#'    |second_chance_ppp     |numeric  |Points per second-chance possession; NA with none.|
#'    |first_chance_poss     |integer  |Count of first-chance possessions: those with no offensive rebound.|
#'    |first_chance_pts      |integer  |Points scored on the first-chance possessions.|
#'    |first_chance_ppp      |numeric  |Points per first-chance possession; NA with none.|
#'    |tov                   |integer  |Turnovers counted from the plays (team turnovers included).|
#'    |live_tov              |integer  |Live-ball turnovers: those with a steal credited (the steal in the turnover text, or college's own Steal play next to it).|
#'    |dead_tov              |integer  |Dead-ball turnovers: tov - live_tov.|
#'    |tov_pct               |numeric  |Turnovers per counted possession; NA with no possessions.|
#'    |pts_off_live_tov      |integer  |Points the team scored on possessions that started from the opponent's live-ball turnovers.|
#'    |pts_off_dead_tov      |integer  |Points the team scored on possessions that started from the opponent's dead-ball turnovers.|
#'    |fga                   |integer  |Field-goal attempts on the plays.|
#'    |fgm                   |integer  |Field goals made on the plays.|
#'    |rim_fga               |integer  |Attempts: twos under 4 feet from the rim (play coordinates).|
#'    |rim_fgm               |integer  |Makes: twos under 4 feet from the rim (play coordinates).|
#'    |rim_fg_pct            |numeric  |Field-goal percentage: twos under 4 feet from the rim (play coordinates); NA with no attempts.|
#'    |mid_fga               |integer  |Attempts: located twos 4 feet or more from the rim.|
#'    |mid_fgm               |integer  |Makes: located twos 4 feet or more from the rim.|
#'    |mid_fg_pct            |numeric  |Field-goal percentage: located twos 4 feet or more from the rim; NA with no attempts.|
#'    |fg2_unlocated_fga     |integer  |Attempts: twos without a play location.|
#'    |fg2_unlocated_fgm     |integer  |Makes: twos without a play location.|
#'    |fg2_unlocated_fg_pct  |numeric  |Field-goal percentage: twos without a play location; NA with no attempts.|
#'    |fg3_fga               |integer  |Attempts: threes.|
#'    |fg3_fgm               |integer  |Makes: threes (three-point field goals made).|
#'    |fg3_fg_pct            |numeric  |Field-goal percentage: threes; NA with no attempts.|
#'    |corner3_fga           |integer  |Attempts: located threes at or below 8.75 feet above the rim line (y_legacy 87.5).|
#'    |corner3_fgm           |integer  |Makes: located threes at or below 8.75 feet above the rim line (y_legacy 87.5).|
#'    |corner3_fg_pct        |numeric  |Field-goal percentage: located threes at or below 8.75 feet above the rim line (y_legacy 87.5); NA with no attempts.|
#'    |above_break3_fga      |integer  |Attempts: located threes above the break.|
#'    |above_break3_fgm      |integer  |Makes: located threes above the break.|
#'    |above_break3_fg_pct   |numeric  |Field-goal percentage: located threes above the break; NA with no attempts.|
#'    |fg3_unlocated_fga     |integer  |Attempts: threes without a play location.|
#'    |fg3_unlocated_fgm     |integer  |Makes: threes without a play location.|
#'    |fg3_unlocated_fg_pct  |numeric  |Field-goal percentage: threes without a play location; NA with no attempts.|
#'    |layup_dunk_fga        |integer  |Attempts: shots whose play type names a layup or a dunk.|
#'    |layup_dunk_fgm        |integer  |Makes: shots whose play type names a layup or a dunk.|
#'    |layup_dunk_fg_pct     |numeric  |Field-goal percentage: shots whose play type names a layup or a dunk; NA with no attempts.|
#'    |rim_rate              |numeric  |Share of field-goal attempts at the rim, rim_fga / fga.|
#'    |fg3a_rate             |numeric  |Share of field-goal attempts from three, fg3_fga / fga.|
#'    |avg_fg2_distance      |numeric  |Mean distance in feet of the located two-point attempts.|
#'    |assisted_fgm          |integer  |Made field goals whose play text credits an assist.|
#'    |assisted_share        |numeric  |Share of made field goals that were assisted, assisted_fgm / fgm.|
#'    |fta                   |integer  |Free-throw attempts on the plays (technicals included).|
#'    |ftm                   |integer  |Free throws made on the plays.|
#'    |ft_rate               |numeric  |Free-throw rate, fta / fga.|
#'    |bench_points          |integer  |Points by players the box does not mark as starters; NA without a starter flag.|
#'    |largest_lead          |integer  |The team's biggest lead in points (0 if never ahead).|
#'    |max_run               |integer  |The team's biggest unanswered scoring run in points.|
#'    |sc_poss               |integer  |Possessions with an offensive rebound (equals team_game_splits' second_chance_poss).|
#'    |sc_fga                |integer  |Second-chance field-goal attempts: the offense's attempts after its first offensive rebound of the possession (a missed end-of-period heave left out, as the box leaves it out).|
#'    |sc_fgm                |integer  |Second-chance field goals made.|
#'    |sc_fg3a               |integer  |Second-chance three-point attempts.|
#'    |sc_fg3m               |integer  |Second-chance threes made.|
#'    |sc_fta                |integer  |Second-chance free-throw attempts (the offense's technical free throws in the window included).|
#'    |sc_ftm                |integer  |Second-chance free throws made.|
#'    |sc_fg_pts             |integer  |Second-chance field-goal points: 2 * sc_fgm + sc_fg3m.|
#'    |sc_ft_pts             |integer  |Second-chance free-throw points: sc_ftm.|
#'    |sc_pts                |integer  |Second-chance points from the running score: the rise of the offense's highest score so far on each play after its first offensive rebound, to the end of the possession. The basketball game story's second_chance_points.|
#'    |sc_ast                |integer  |Assisted second-chance field goals (the make's text credits an assist and names the passer, athlete_id_2); a player's are the passes the player made.|
#'    |sc_pts_unattributed   |integer  |sc_pts - sc_fg_pts - sc_ft_pts: 0 unless the feed's running score and its plays disagree (a stale or corrected score row).|
#'    |sc_fg_pct             |numeric  |sc_fgm / sc_fga; NA without an attempt.|
#'    |sc_fg3_pct            |numeric  |sc_fg3m / sc_fg3a; NA without an attempt.|
#'    |sc_ft_pct             |numeric  |sc_ftm / sc_fta; NA without an attempt.|
#'    |sc_ppp                |numeric  |Second-chance points per second-chance possession, sc_pts / sc_poss; NA without one.|
#'    |opp_sc_poss           |integer  |The opponent's sc_poss.|
#'    |opp_sc_fga            |integer  |The opponent's sc_fga.|
#'    |opp_sc_fgm            |integer  |The opponent's sc_fgm.|
#'    |opp_sc_fg3a           |integer  |The opponent's sc_fg3a.|
#'    |opp_sc_fg3m           |integer  |The opponent's sc_fg3m.|
#'    |opp_sc_fta            |integer  |The opponent's sc_fta.|
#'    |opp_sc_ftm            |integer  |The opponent's sc_ftm.|
#'    |opp_sc_fg_pts         |integer  |The opponent's sc_fg_pts.|
#'    |opp_sc_ft_pts         |integer  |The opponent's sc_ft_pts.|
#'    |opp_sc_pts            |integer  |The opponent's sc_pts.|
#'    |opp_sc_ast            |integer  |The opponent's sc_ast.|
#'    |opp_sc_fg_pct         |numeric  |The opponent's sc_fg_pct.|
#'    |opp_sc_ppp            |numeric  |The opponent's sc_ppp.|
#'
#' @source The `espn_wnba_game_team_splits` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_game_team_splits>, built by <https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.
#' @export
#' @family WNBA loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_game_team_splits(seasons = most_recent_wnba_season()))
#' }
load_wnba_game_team_splits <- function(seasons = most_recent_wnba_season(), ...,
                                       dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "espn_wnba_game_team_splits", "game_team_splits", 2007,
    fn = "load_wnba_game_team_splits", default = missing(seasons),
    last = most_recent_wnba_season(),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load the WNBA player splits by game**
#' @name load_wnba_game_player_splits
NULL
#' @title
#' **Load the WNBA player splits by game from the data repo**
#' @rdname load_wnba_game_player_splits
#' @description Loads the `espn_wnba_game_player_splits` release, built from ESPN's
#'   play-by-play: each player's shots by zone, how many were assisted, second-chance and
#'   transition scoring, and rates per 100 possessions in each WNBA game. A game without
#'   plays or without a box score has no row.
#' @param seasons A vector of 4-digit years, the season's calendar year. Published coverage
#'   starts at 2007. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per player per game.
#'
#'    |col_name          |types    |description|
#'    |:-----------------|:--------|:----------|
#'    |game_id           |integer  |ESPN game id, the join key to the play-by-play and box-score frames.|
#'    |season            |integer  |Season, named by the year it ends (the WNBA season is its calendar year).|
#'    |athlete_id        |integer  |ESPN athlete id, the join key to the player box score.|
#'    |team_id           |integer  |ESPN team id, the join key to the team box score.|
#'    |minutes           |numeric  |Minutes from the player box (NA without a box).|
#'    |est_possessions   |numeric  |Estimated possessions on the floor: the team's counted possessions times the player's share of the team's minutes (minutes / (team minutes / 5)); not an on-court count.|
#'    |points            |integer  |Points from the player's made shots and free throws on the plays.|
#'    |fga               |integer  |Field-goal attempts.|
#'    |fgm               |integer  |Field goals made.|
#'    |assisted_fgm      |integer  |Made field goals whose play text credits an assist.|
#'    |assisted_share    |numeric  |Share of the player's makes that were assisted.|
#'    |rim_fga           |integer  |Attempts at the rim (twos under 4 feet).|
#'    |rim_fgm           |integer  |Makes at the rim.|
#'    |rim_assisted_fgm  |integer  |Assisted makes at the rim.|
#'    |rim_assisted_share|numeric  |Share of makes at the rim that were assisted; NA with none.|
#'    |fg3a              |integer  |Three-point attempts.|
#'    |fg3m              |integer  |Threes made (three-point field goals).|
#'    |fg3_assisted_fgm  |integer  |Assisted threes.|
#'    |fg3_assisted_share|numeric  |Share of made threes that were assisted; NA with none.|
#'    |assists           |integer  |Made field goals crediting the player as the passer.|
#'    |rebounds          |integer  |Rebounds credited to the player on the plays (team rebounds excluded).|
#'    |tov               |integer  |Turnovers credited to the player.|
#'    |live_tov          |integer  |The player's turnovers with a steal credited.|
#'    |pts_per100        |numeric  |Points per 100 estimated possessions; NA without minutes or with no counted team possessions yet.|
#'    |ast_per100        |numeric  |Assists per 100 estimated possessions; NA without minutes or with no counted team possessions yet.|
#'    |reb_per100        |numeric  |Rebounds per 100 estimated possessions; NA without minutes or with no counted team possessions yet.|
#'    |tov_per100        |numeric  |Turnovers per 100 estimated possessions; NA without minutes or with no counted team possessions yet.|
#'    |sc_fga            |integer  |Second-chance field-goal attempts: the offense's attempts after its first offensive rebound of the possession (a missed end-of-period heave left out, as the box leaves it out).|
#'    |sc_fgm            |integer  |Second-chance field goals made.|
#'    |sc_fg3a           |integer  |Second-chance three-point attempts.|
#'    |sc_fg3m           |integer  |Second-chance threes made.|
#'    |sc_fta            |integer  |Second-chance free-throw attempts (the offense's technical free throws in the window included).|
#'    |sc_ftm            |integer  |Second-chance free throws made.|
#'    |sc_fg_pts         |integer  |Second-chance field-goal points: 2 * sc_fgm + sc_fg3m.|
#'    |sc_ft_pts         |integer  |Second-chance free-throw points: sc_ftm.|
#'    |sc_pts            |integer  |The player's second-chance points: sc_fg_pts + sc_ft_pts.|
#'    |sc_ast            |integer  |Assisted second-chance field goals (the make's text credits an assist and names the passer, athlete_id_2); a player's are the passes the player made.|
#'    |sc_fg_pct         |numeric  |sc_fgm / sc_fga; NA without an attempt.|
#'
#' @source The `espn_wnba_game_player_splits` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_game_player_splits>, built by <https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.
#' @export
#' @family WNBA loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_game_player_splits(seasons = most_recent_wnba_season()))
#' }
load_wnba_game_player_splits <- function(seasons = most_recent_wnba_season(), ...,
                                         dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "espn_wnba_game_player_splits", "game_player_splits", 2007,
    fn = "load_wnba_game_player_splits", default = missing(seasons),
    last = most_recent_wnba_season(),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load the WNBA shots with the ten players on the court**
#' @name load_wnba_shot_lineups
NULL
#' @title
#' **Load the WNBA shots with the ten players on the court from the data repo**
#' @rdname load_wnba_shot_lineups
#' @description Loads the `wnba_shot_lineups` release: every WNBA field-goal attempt of the
#'   league's shot chart with the five players of each side on the court. `matched` is
#'   `FALSE` where no possession of the shooting team holds the shot's clock, and the
#'   players are `NA` there. `game_id` and the player and team ids are the league's own, not
#'   ESPN's.
#' @param seasons A vector of 4-digit years, the season's calendar year. Published coverage
#'   starts at 1997. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per field-goal attempt.
#'
#'    |col_name     |types    |description|
#'    |:------------|:--------|:----------|
#'    |season       |integer  |Season, named by the year it ends (the WNBA season is its calendar year).|
#'    |game_id      |character|The league's own game id (ten digits, as text), the join key to the stats shots and possessions.|
#'    |period       |integer  |Period of the game; 5 and up are overtimes.|
#'    |clock_seconds|numeric  |Seconds left in the period when the shot was taken.|
#'    |team_id      |integer  |League id of the shooting team.|
#'    |opp_team_id  |integer  |League id of the defending team.|
#'    |shooter_id   |integer  |League person id of the shooter.|
#'    |shot_value   |integer  |2 or 3, the points the shot is worth.|
#'    |made         |logical  |TRUE when the shot went in.|
#'    |x_legacy     |integer  |Shot location, tenths of a foot left or right of the hoop.|
#'    |y_legacy     |integer  |Shot location, tenths of a foot from the hoop toward midcourt.|
#'    |off_player_1 |integer  |League person id of the shooting team's player 1 of 5 on the court, in no order of position.|
#'    |off_player_2 |integer  |League person id of the shooting team's player 2 of 5 on the court, in no order of position.|
#'    |off_player_3 |integer  |League person id of the shooting team's player 3 of 5 on the court, in no order of position.|
#'    |off_player_4 |integer  |League person id of the shooting team's player 4 of 5 on the court, in no order of position.|
#'    |off_player_5 |integer  |League person id of the shooting team's player 5 of 5 on the court, in no order of position.|
#'    |def_player_1 |integer  |League person id of the defending team's player 1 of 5 on the court, in no order of position.|
#'    |def_player_2 |integer  |League person id of the defending team's player 2 of 5 on the court, in no order of position.|
#'    |def_player_3 |integer  |League person id of the defending team's player 3 of 5 on the court, in no order of position.|
#'    |def_player_4 |integer  |League person id of the defending team's player 4 of 5 on the court, in no order of position.|
#'    |def_player_5 |integer  |League person id of the defending team's player 5 of 5 on the court, in no order of position.|
#'    |matched      |logical  |TRUE when a possession of the shooting team holds the shot's clock.|
#'    |full_lineup  |logical  |TRUE when all ten players are known.|
#'
#' @source The `wnba_shot_lineups` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_shot_lineups>, built by <https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.
#' @export
#' @family WNBA loader functions
#' @examples
#' \donttest{
#'   try(load_wnba_shot_lineups(seasons = most_recent_wnba_season()))
#' }
load_wnba_shot_lineups <- function(seasons = most_recent_wnba_season(), ...,
                                   dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "wnba_shot_lineups", "shot_lineups", 1997,
    fn = "load_wnba_shot_lineups", default = missing(seasons),
    last = most_recent_wnba_season(),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load the officials of women's college basketball by season**
#' @name load_wbb_official_seasons
NULL
#' @title
#' **Load the officials of women's college basketball by season from the data repo**
#' @rdname load_wbb_official_seasons
#' @description Loads the `espn_womens_college_basketball_official_seasons` release: how the
#'   regular-season women's college basketball games each official worked were played
#'   (fouls, free throws, pace, home results). It describes the games, not the official's
#'   calls, and the officials of a game share its numbers. `official_id` is ESPN's; a few
#'   officials have two ids, so match seasons on `official_name`.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2020 (2019-20). Pass `seasons = TRUE` for every published
#'   season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per official per season.
#'
#'    |col_name               |types    |description|
#'    |:----------------------|:--------|:----------|
#'    |season                 |integer  |Season, named by the year it ends (the WNBA season is its calendar year).|
#'    |official_id            |integer  |ESPN official id where the officials release carries one (WNBA, WBB); NA where it has names only (NBA, MBB).|
#'    |official_name          |character|Official's name, whitespace-normalized; the key when official_id is NA.|
#'    |games                  |integer  |Completed games of the season type the officials table lists the official on.|
#'    |fouls_per_game         |numeric  |Both teams' fouls per game (ESPN team box fouls), over fouls_per_game_n games.|
#'    |fouls_per_game_n       |integer  |Games with a two-team box behind fouls_per_game.|
#'    |fta_per_game           |numeric  |Both teams' free-throw attempts per game, over fta_per_game_n games.|
#'    |fta_per_game_n         |integer  |Games with a two-team box behind fta_per_game.|
#'    |pace                   |numeric  |Possessions (FGA - ORB + TOV + 0.44 FTA, averaged over the two teams) per regulation length (48 minutes NBA, 40 otherwise), over the games' minutes including overtime.|
#'    |pace_n                 |integer  |Games with a box possession estimate and a known last period behind pace.|
#'    |home_win_pct           |numeric  |Share of the official's non-neutral-site games with a recorded winner that the home team won.|
#'    |home_win_pct_n         |integer  |Non-neutral-site games with a recorded home winner behind home_win_pct.|
#'    |home_minus_away_fouls  |numeric  |Home team's fouls minus the away team's, per non-neutral-site game.|
#'    |home_minus_away_fouls_n|integer  |Non-neutral-site games with a two-team box behind home_minus_away_fouls.|
#'
#' @source The `espn_womens_college_basketball_official_seasons` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_womens_college_basketball_official_seasons>, built by <https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.
#' @export
#' @family WBB loader functions
#' @examples
#' \donttest{
#'   try(load_wbb_official_seasons(seasons = most_recent_wbb_season()))
#' }
load_wbb_official_seasons <- function(seasons = most_recent_wbb_season(), ...,
                                      dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "espn_womens_college_basketball_official_seasons", "official_seasons", 2020,
    fn = "load_wbb_official_seasons", default = missing(seasons),
    last = most_recent_wbb_season(),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load women's college basketball team splits by game**
#' @name load_wbb_game_team_splits
NULL
#' @title
#' **Load women's college basketball team splits by game from the data repo**
#' @rdname load_wbb_game_team_splits
#' @description Loads the `espn_womens_college_basketball_game_team_splits` release, built
#'   from ESPN's play-by-play: transition and half court, second chances, points off
#'   turnovers, shot zones and scoring runs of each team in each women's college basketball
#'   game. A game ESPN has no plays for has no row.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2012 (2011-12). 2015 is left out: ESPN's plays miss too
#'   many baskets in that season. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per team per game.
#'
#'    |col_name              |types    |description|
#'    |:---------------------|:--------|:----------|
#'    |game_id               |integer  |ESPN game id, the join key to the play-by-play and box-score frames.|
#'    |season                |integer  |Season, named by the year it ends (the WNBA season is its calendar year).|
#'    |team_id               |integer  |ESPN team id, the join key to the team box score.|
#'    |points                |integer  |Every point the team scored, from the play-by-play's running score (the score so far in a live game).|
#'    |possessions           |integer  |Counted possessions: runs of one offense in the play-by-play (a field-goal attempt, a non-technical free throw, a turnover or a rebound names the offense); about 3 percent below the box estimate in the pros.|
#'    |ppp                   |numeric  |Points per possession, points / possessions (ORtg / 100); NA with no possessions.|
#'    |non_possession_points |integer  |Points scored while the opponent had the ball (technical free throws), so the split families add up to points minus this.|
#'    |avg_possession_seconds|numeric  |Mean game clock from the change of possession to the possession's last event.|
#'    |transition_poss       |integer  |Count of transition possessions: a live start (after a made shot, a defensive rebound or a steal; not a period's first) with the first field-goal attempt within 8 seconds (pros) or 10 (college) of the change of possession and no timeout between.|
#'    |transition_pts        |integer  |Points scored on the transition possessions.|
#'    |transition_ppp        |numeric  |Points per transition possession; NA with none.|
#'    |half_court_poss       |integer  |Count of half-court possessions: every possession that is not transition.|
#'    |half_court_pts        |integer  |Points scored on the half-court possessions.|
#'    |half_court_ppp        |numeric  |Points per half-court possession; NA with none.|
#'    |second_chance_poss    |integer  |Count of second-chance possessions: those with an offensive rebound (not the dead-ball one between two free throws of a trip, after a technical free throw, or with no time left).|
#'    |second_chance_pts     |integer  |Points scored on the second-chance possessions.|
#'    |second_chance_ppp     |numeric  |Points per second-chance possession; NA with none.|
#'    |first_chance_poss     |integer  |Count of first-chance possessions: those with no offensive rebound.|
#'    |first_chance_pts      |integer  |Points scored on the first-chance possessions.|
#'    |first_chance_ppp      |numeric  |Points per first-chance possession; NA with none.|
#'    |tov                   |integer  |Turnovers counted from the plays (team turnovers included).|
#'    |live_tov              |integer  |Live-ball turnovers: those with a steal credited (the steal in the turnover text, or college's own Steal play next to it).|
#'    |dead_tov              |integer  |Dead-ball turnovers: tov - live_tov.|
#'    |tov_pct               |numeric  |Turnovers per counted possession; NA with no possessions.|
#'    |pts_off_live_tov      |integer  |Points the team scored on possessions that started from the opponent's live-ball turnovers.|
#'    |pts_off_dead_tov      |integer  |Points the team scored on possessions that started from the opponent's dead-ball turnovers.|
#'    |fga                   |integer  |Field-goal attempts on the plays.|
#'    |fgm                   |integer  |Field goals made on the plays.|
#'    |rim_fga               |integer  |Attempts: twos under 4 feet from the rim (play coordinates).|
#'    |rim_fgm               |integer  |Makes: twos under 4 feet from the rim (play coordinates).|
#'    |rim_fg_pct            |numeric  |Field-goal percentage: twos under 4 feet from the rim (play coordinates); NA with no attempts.|
#'    |mid_fga               |integer  |Attempts: located twos 4 feet or more from the rim.|
#'    |mid_fgm               |integer  |Makes: located twos 4 feet or more from the rim.|
#'    |mid_fg_pct            |numeric  |Field-goal percentage: located twos 4 feet or more from the rim; NA with no attempts.|
#'    |fg2_unlocated_fga     |integer  |Attempts: twos without a play location.|
#'    |fg2_unlocated_fgm     |integer  |Makes: twos without a play location.|
#'    |fg2_unlocated_fg_pct  |numeric  |Field-goal percentage: twos without a play location; NA with no attempts.|
#'    |fg3_fga               |integer  |Attempts: threes.|
#'    |fg3_fgm               |integer  |Makes: threes (three-point field goals made).|
#'    |fg3_fg_pct            |numeric  |Field-goal percentage: threes; NA with no attempts.|
#'    |corner3_fga           |integer  |Attempts: located threes at or below 8.75 feet above the rim line (y_legacy 87.5).|
#'    |corner3_fgm           |integer  |Makes: located threes at or below 8.75 feet above the rim line (y_legacy 87.5).|
#'    |corner3_fg_pct        |numeric  |Field-goal percentage: located threes at or below 8.75 feet above the rim line (y_legacy 87.5); NA with no attempts.|
#'    |above_break3_fga      |integer  |Attempts: located threes above the break.|
#'    |above_break3_fgm      |integer  |Makes: located threes above the break.|
#'    |above_break3_fg_pct   |numeric  |Field-goal percentage: located threes above the break; NA with no attempts.|
#'    |fg3_unlocated_fga     |integer  |Attempts: threes without a play location.|
#'    |fg3_unlocated_fgm     |integer  |Makes: threes without a play location.|
#'    |fg3_unlocated_fg_pct  |numeric  |Field-goal percentage: threes without a play location; NA with no attempts.|
#'    |layup_dunk_fga        |integer  |Attempts: shots whose play type names a layup or a dunk.|
#'    |layup_dunk_fgm        |integer  |Makes: shots whose play type names a layup or a dunk.|
#'    |layup_dunk_fg_pct     |numeric  |Field-goal percentage: shots whose play type names a layup or a dunk; NA with no attempts.|
#'    |rim_rate              |numeric  |Share of field-goal attempts at the rim, rim_fga / fga.|
#'    |fg3a_rate             |numeric  |Share of field-goal attempts from three, fg3_fga / fga.|
#'    |avg_fg2_distance      |numeric  |Mean distance in feet of the located two-point attempts.|
#'    |assisted_fgm          |integer  |Made field goals whose play text credits an assist.|
#'    |assisted_share        |numeric  |Share of made field goals that were assisted, assisted_fgm / fgm.|
#'    |fta                   |integer  |Free-throw attempts on the plays (technicals included).|
#'    |ftm                   |integer  |Free throws made on the plays.|
#'    |ft_rate               |numeric  |Free-throw rate, fta / fga.|
#'    |bench_points          |integer  |Points by players the box does not mark as starters; NA without a starter flag.|
#'    |largest_lead          |integer  |The team's biggest lead in points (0 if never ahead).|
#'    |max_run               |integer  |The team's biggest unanswered scoring run in points.|
#'    |sc_poss               |integer  |Possessions with an offensive rebound (equals team_game_splits' second_chance_poss).|
#'    |sc_fga                |integer  |Second-chance field-goal attempts: the offense's attempts after its first offensive rebound of the possession (a missed end-of-period heave left out, as the box leaves it out).|
#'    |sc_fgm                |integer  |Second-chance field goals made.|
#'    |sc_fg3a               |integer  |Second-chance three-point attempts.|
#'    |sc_fg3m               |integer  |Second-chance threes made.|
#'    |sc_fta                |integer  |Second-chance free-throw attempts (the offense's technical free throws in the window included).|
#'    |sc_ftm                |integer  |Second-chance free throws made.|
#'    |sc_fg_pts             |integer  |Second-chance field-goal points: 2 * sc_fgm + sc_fg3m.|
#'    |sc_ft_pts             |integer  |Second-chance free-throw points: sc_ftm.|
#'    |sc_pts                |integer  |Second-chance points from the running score: the rise of the offense's highest score so far on each play after its first offensive rebound, to the end of the possession. The basketball game story's second_chance_points.|
#'    |sc_ast                |integer  |Assisted second-chance field goals (the make's text credits an assist and names the passer, athlete_id_2); a player's are the passes the player made.|
#'    |sc_pts_unattributed   |integer  |sc_pts - sc_fg_pts - sc_ft_pts: 0 unless the feed's running score and its plays disagree (a stale or corrected score row).|
#'    |sc_fg_pct             |numeric  |sc_fgm / sc_fga; NA without an attempt.|
#'    |sc_fg3_pct            |numeric  |sc_fg3m / sc_fg3a; NA without an attempt.|
#'    |sc_ft_pct             |numeric  |sc_ftm / sc_fta; NA without an attempt.|
#'    |sc_ppp                |numeric  |Second-chance points per second-chance possession, sc_pts / sc_poss; NA without one.|
#'    |opp_sc_poss           |integer  |The opponent's sc_poss.|
#'    |opp_sc_fga            |integer  |The opponent's sc_fga.|
#'    |opp_sc_fgm            |integer  |The opponent's sc_fgm.|
#'    |opp_sc_fg3a           |integer  |The opponent's sc_fg3a.|
#'    |opp_sc_fg3m           |integer  |The opponent's sc_fg3m.|
#'    |opp_sc_fta            |integer  |The opponent's sc_fta.|
#'    |opp_sc_ftm            |integer  |The opponent's sc_ftm.|
#'    |opp_sc_fg_pts         |integer  |The opponent's sc_fg_pts.|
#'    |opp_sc_ft_pts         |integer  |The opponent's sc_ft_pts.|
#'    |opp_sc_pts            |integer  |The opponent's sc_pts.|
#'    |opp_sc_ast            |integer  |The opponent's sc_ast.|
#'    |opp_sc_fg_pct         |numeric  |The opponent's sc_fg_pct.|
#'    |opp_sc_ppp            |numeric  |The opponent's sc_ppp.|
#'
#' @source The `espn_womens_college_basketball_game_team_splits` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_womens_college_basketball_game_team_splits>, built by <https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.
#' @export
#' @family WBB loader functions
#' @examples
#' \donttest{
#'   try(load_wbb_game_team_splits(seasons = most_recent_wbb_season()))
#' }
load_wbb_game_team_splits <- function(seasons = most_recent_wbb_season(), ...,
                                      dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "espn_womens_college_basketball_game_team_splits", "game_team_splits", 2012,
    fn = "load_wbb_game_team_splits", default = missing(seasons), gaps = 2015,
    last = most_recent_wbb_season(),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}


#' **Load women's college basketball player splits by game**
#' @name load_wbb_game_player_splits
NULL
#' @title
#' **Load women's college basketball player splits by game from the data repo**
#' @rdname load_wbb_game_player_splits
#' @description Loads the `espn_womens_college_basketball_game_player_splits` release, built
#'   from ESPN's play-by-play: each player's shots by zone, how many were assisted,
#'   second-chance and transition scoring, and rates per 100 possessions in each women's
#'   college basketball game. A game without plays or without a box score has no row.
#' @param seasons A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
#'   Published coverage starts at 2012 (2011-12). 2015 is left out: ESPN's plays miss too
#'   many baskets in that season. Pass `seasons = TRUE` for every published season.
#' @param ... Additional arguments passed to an underlying function that writes
#'   the season data into a database.
#' @param dbConnection A `DBIConnection` object, as returned by [DBI::dbConnect()]
#' @param tablename The name of the data table within the database
#' @return Returns a `wehoop_data` tibble with one row per player per game.
#'
#'    |col_name          |types    |description|
#'    |:-----------------|:--------|:----------|
#'    |game_id           |integer  |ESPN game id, the join key to the play-by-play and box-score frames.|
#'    |season            |integer  |Season, named by the year it ends (the WNBA season is its calendar year).|
#'    |athlete_id        |integer  |ESPN athlete id, the join key to the player box score.|
#'    |team_id           |integer  |ESPN team id, the join key to the team box score.|
#'    |minutes           |numeric  |Minutes from the player box (NA without a box).|
#'    |est_possessions   |numeric  |Estimated possessions on the floor: the team's counted possessions times the player's share of the team's minutes (minutes / (team minutes / 5)); not an on-court count.|
#'    |points            |integer  |Points from the player's made shots and free throws on the plays.|
#'    |fga               |integer  |Field-goal attempts.|
#'    |fgm               |integer  |Field goals made.|
#'    |assisted_fgm      |integer  |Made field goals whose play text credits an assist.|
#'    |assisted_share    |numeric  |Share of the player's makes that were assisted.|
#'    |rim_fga           |integer  |Attempts at the rim (twos under 4 feet).|
#'    |rim_fgm           |integer  |Makes at the rim.|
#'    |rim_assisted_fgm  |integer  |Assisted makes at the rim.|
#'    |rim_assisted_share|numeric  |Share of makes at the rim that were assisted; NA with none.|
#'    |fg3a              |integer  |Three-point attempts.|
#'    |fg3m              |integer  |Threes made (three-point field goals).|
#'    |fg3_assisted_fgm  |integer  |Assisted threes.|
#'    |fg3_assisted_share|numeric  |Share of made threes that were assisted; NA with none.|
#'    |assists           |integer  |Made field goals crediting the player as the passer.|
#'    |rebounds          |integer  |Rebounds credited to the player on the plays (team rebounds excluded).|
#'    |tov               |integer  |Turnovers credited to the player.|
#'    |live_tov          |integer  |The player's turnovers with a steal credited.|
#'    |pts_per100        |numeric  |Points per 100 estimated possessions; NA without minutes or with no counted team possessions yet.|
#'    |ast_per100        |numeric  |Assists per 100 estimated possessions; NA without minutes or with no counted team possessions yet.|
#'    |reb_per100        |numeric  |Rebounds per 100 estimated possessions; NA without minutes or with no counted team possessions yet.|
#'    |tov_per100        |numeric  |Turnovers per 100 estimated possessions; NA without minutes or with no counted team possessions yet.|
#'    |sc_fga            |integer  |Second-chance field-goal attempts: the offense's attempts after its first offensive rebound of the possession (a missed end-of-period heave left out, as the box leaves it out).|
#'    |sc_fgm            |integer  |Second-chance field goals made.|
#'    |sc_fg3a           |integer  |Second-chance three-point attempts.|
#'    |sc_fg3m           |integer  |Second-chance threes made.|
#'    |sc_fta            |integer  |Second-chance free-throw attempts (the offense's technical free throws in the window included).|
#'    |sc_ftm            |integer  |Second-chance free throws made.|
#'    |sc_fg_pts         |integer  |Second-chance field-goal points: 2 * sc_fgm + sc_fg3m.|
#'    |sc_ft_pts         |integer  |Second-chance free-throw points: sc_ftm.|
#'    |sc_pts            |integer  |The player's second-chance points: sc_fg_pts + sc_ft_pts.|
#'    |sc_ast            |integer  |Assisted second-chance field goals (the make's text credits an assist and names the passer, athlete_id_2); a player's are the passes the player made.|
#'    |sc_fg_pct         |numeric  |sc_fgm / sc_fga; NA without an attempt.|
#'
#' @source The `espn_womens_college_basketball_game_player_splits` release: <https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_womens_college_basketball_game_player_splits>, built by <https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.
#' @export
#' @family WBB loader functions
#' @examples
#' \donttest{
#'   try(load_wbb_game_player_splits(seasons = most_recent_wbb_season()))
#' }
load_wbb_game_player_splits <- function(seasons = most_recent_wbb_season(), ...,
                                        dbConnection = NULL, tablename = NULL) {
  .load_wnba_stats_release(
    seasons, "espn_womens_college_basketball_game_player_splits", "game_player_splits", 2012,
    fn = "load_wbb_game_player_splits", default = missing(seasons), gaps = 2015,
    last = most_recent_wbb_season(),
    dbConnection = dbConnection, tablename = tablename, ...
  )
}
