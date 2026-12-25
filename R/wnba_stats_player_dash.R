## Player Dashboard parameters are the same

#' **Get WNBA Stats API Player Dashboard by Clutch Splits**
#' @name wnba_playerdashboardbyclutch
NULL
#' @title
#' **Get WNBA Stats API Player Dashboard by Clutch Splits**
#' @rdname wnba_playerdashboardbyclutch
#' @author Saiem Gilani
#' @param date_from date_from
#' @param date_to date_to
#' @param game_segment game_segment
#' @param last_n_games last_n_games
#' @param league_id league_id
#' @param location location
#' @param measure_type measure_type
#' @param month month
#' @param opponent_team_id opponent_team_id
#' @param outcome outcome
#' @param po_round po_round
#' @param pace_adjust pace_adjust
#' @param per_mode per_mode
#' @param period period
#' @param player_id player_id
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: Last10Sec3Point2PlayerDashboard,
#' Last10Sec3PointPlayerDashboard, Last1Min5PointPlayerDashboard,
#' Last1MinPlusMinus5PointPlayerDashboard, Last30Sec3Point2PlayerDashboard,
#'  Last30Sec3PointPlayerDashboard, Last3Min5PointPlayerDashboard,
#' Last3MinPlusMinus5PointPlayerDashboard, Last5Min5PointPlayerDashboard,
#' Last5MinPlusMinus5PointPlayerDashboard,  OverallPlayerDashboard
#'
#'    **OverallPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **Last5Min5PointPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **Last3Min5PointPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **Last1Min5PointPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **Last30Sec3PointPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **Last10Sec3PointPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **Last5MinPlusMinus5PointPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **Last3MinPlusMinus5PointPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **Last1MinPlusMinus5PointPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **Last30Sec3Point2PlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **Last10Sec3Point2PlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @family WNBA Clutch Functions
#' @details
#' ```r
#'  wnba_playerdashboardbyclutch(player_id = '1628932', season = most_recent_wnba_season() - 1)
#' ```
wnba_playerdashboardbyclutch <- function(
    date_from = '',
    date_to = '',
    game_segment = '',
    last_n_games = 0,
    league_id = '10',
    location = '',
    measure_type = 'Base',
    month = 0,
    opponent_team_id = 0,
    outcome = '',
    po_round = '',
    pace_adjust = 'N',
    per_mode = 'Totals',
    period = 0,
    player_id = '1628932',
    plus_minus = 'N',
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playerdashboardbyclutch"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    DateFrom = date_from,
    DateTo = date_to,
    GameSegment = game_segment,
    LastNGames = last_n_games,
    LeagueID = league_id,
    Location = location,
    MeasureType = measure_type,
    Month = month,
    OpponentTeamID = opponent_team_id,
    Outcome = outcome,
    PaceAdjust = pace_adjust,
    PORound = po_round,
    PerMode = per_mode,
    Period = period,
    PlayerID = player_id,
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerdashboardbyclutch", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or player dashboard by clutch splits data available for {player_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' @title
#' **Get WNBA Stats API Player Dashboard by Game Splits**
#' @rdname wnba_playerdashboardbyclutch
#' @author Saiem Gilani
#' @param date_from date_from
#' @param date_to date_to
#' @param game_segment game_segment
#' @param last_n_games last_n_games
#' @param league_id league_id
#' @param location location
#' @param measure_type measure_type
#' @param month month
#' @param opponent_team_id opponent_team_id
#' @param outcome outcome
#' @param po_round po_round
#' @param pace_adjust pace_adjust
#' @param per_mode per_mode
#' @param period period
#' @param player_id player_id
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: ByActualMarginPlayerDashboard,
#' ByHalfPlayerDashboard, ByPeriodPlayerDashboard, ByScoreMarginPlayerDashboard,
#' OverallPlayerDashboard
#'
#'    **OverallPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **ByHalfPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **ByPeriodPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **ByScoreMarginPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **ByActualMarginPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'  wnba_playerdashboardbygamesplits(player_id = '1628932', season = most_recent_wnba_season() - 1)
#' ```
wnba_playerdashboardbygamesplits <- function(
    date_from = '',
    date_to = '',
    game_segment = '',
    last_n_games = 0,
    league_id = '10',
    location = '',
    measure_type = 'Base',
    month = 0,
    opponent_team_id = 0,
    outcome = '',
    po_round = '',
    pace_adjust = 'N',
    per_mode = 'Totals',
    period = 0,
    player_id = '1628932',
    plus_minus = 'N',
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playerdashboardbygamesplits"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    DateFrom = date_from,
    DateTo = date_to,
    GameSegment = game_segment,
    LastNGames = last_n_games,
    LeagueID = league_id,
    Location = location,
    MeasureType = measure_type,
    Month = month,
    OpponentTeamID = opponent_team_id,
    Outcome = outcome,
    PaceAdjust = pace_adjust,
    PORound = po_round,
    PerMode = per_mode,
    Period = period,
    PlayerID = player_id,
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerdashboardbygamesplits", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or player dashboard by game splits data available for {player_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}



#' @title
#' **Get WNBA Stats API Player Dashboard by General Splits**
#' @rdname wnba_playerdashboardbyclutch
#' @author Saiem Gilani
#' @param date_from date_from
#' @param date_to date_to
#' @param game_segment game_segment
#' @param last_n_games last_n_games
#' @param league_id league_id
#' @param location location
#' @param measure_type measure_type
#' @param month month
#' @param opponent_team_id opponent_team_id
#' @param outcome outcome
#' @param po_round po_round
#' @param pace_adjust pace_adjust
#' @param per_mode per_mode
#' @param period period
#' @param player_id player_id
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: DaysRestPlayerDashboard, LocationPlayerDashboard,
#' MonthPlayerDashboard, OverallPlayerDashboard, PrePostAllStarPlayerDashboard,
#' StartingPosition, WinsLossesPlayerDashboard
#'
#'    **OverallPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **LocationPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **WinsLossesPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **MonthPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **PrePostAllStarPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **StartingPosition**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **DaysRestPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'  wnba_playerdashboardbygeneralsplits(player_id = '1628932', season = most_recent_wnba_season() - 1)
#' ```
wnba_playerdashboardbygeneralsplits <- function(
    date_from = '',
    date_to = '',
    game_segment = '',
    last_n_games = 0,
    league_id = '10',
    location = '',
    measure_type = 'Base',
    month = 0,
    opponent_team_id = 0,
    outcome = '',
    po_round = '',
    pace_adjust = 'N',
    per_mode = 'Totals',
    period = 0,
    player_id = '1628932',
    plus_minus = 'N',
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playerdashboardbygeneralsplits"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    DateFrom = date_from,
    DateTo = date_to,
    GameSegment = game_segment,
    LastNGames = last_n_games,
    LeagueID = league_id,
    Location = location,
    MeasureType = measure_type,
    Month = month,
    OpponentTeamID = opponent_team_id,
    Outcome = outcome,
    PaceAdjust = pace_adjust,
    PORound = po_round,
    PerMode = per_mode,
    Period = period,
    PlayerID = player_id,
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerdashboardbygeneralsplits", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player dashboard by general splits data available for {player_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}



#' @title
#' **Get WNBA Stats API Player Dashboard by Last N Games**
#' @rdname wnba_playerdashboardbyclutch
#' @author Saiem Gilani
#' @param date_from date_from
#' @param date_to date_to
#' @param game_segment game_segment
#' @param last_n_games last_n_games
#' @param league_id league_id
#' @param location location
#' @param measure_type measure_type
#' @param month month
#' @param opponent_team_id opponent_team_id
#' @param outcome outcome
#' @param po_round po_round
#' @param pace_adjust pace_adjust
#' @param per_mode per_mode
#' @param period period
#' @param player_id player_id
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: GameNumberPlayerDashboard, Last10PlayerDashboard,
#'  Last15PlayerDashboard, Last20PlayerDashboard,
#' Last5PlayerDashboard, OverallPlayerDashboard
#'
#'    **OverallPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **Last5PlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **Last10PlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **Last15PlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **Last20PlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **GameNumberPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'  wnba_playerdashboardbylastngames(player_id = '1628932', season = most_recent_wnba_season() - 1)
#' ```
wnba_playerdashboardbylastngames <- function(
    date_from = '',
    date_to = '',
    game_segment = '',
    last_n_games = 0,
    league_id = '10',
    location = '',
    measure_type = 'Base',
    month = 0,
    opponent_team_id = 0,
    outcome = '',
    po_round = '',
    pace_adjust = 'N',
    per_mode = 'Totals',
    period = 0,
    player_id = '1628932',
    plus_minus = 'N',
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playerdashboardbylastngames"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    DateFrom = date_from,
    DateTo = date_to,
    GameSegment = game_segment,
    LastNGames = last_n_games,
    LeagueID = league_id,
    Location = location,
    MeasureType = measure_type,
    Month = month,
    OpponentTeamID = opponent_team_id,
    Outcome = outcome,
    PaceAdjust = pace_adjust,
    PORound = po_round,
    PerMode = per_mode,
    Period = period,
    PlayerID = player_id,
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerdashboardbylastngames", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player dashboard by last n games data available for {player_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}



#' @title
#' **Get WNBA Stats API Player Dashboard by Opponent**
#' @rdname wnba_playerdashboardbyclutch
#' @author Saiem Gilani
#' @param date_from date_from
#' @param date_to date_to
#' @param game_segment game_segment
#' @param last_n_games last_n_games
#' @param league_id league_id
#' @param location location
#' @param measure_type measure_type
#' @param month month
#' @param opponent_team_id opponent_team_id
#' @param outcome outcome
#' @param po_round po_round
#' @param pace_adjust pace_adjust
#' @param per_mode per_mode
#' @param period period
#' @param player_id player_id
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: ConferencePlayerDashboard,
#' DivisionPlayerDashboard, OpponentPlayerDashboard, OverallPlayerDashboard
#'
#'    **OverallPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **ConferencePlayerDashboard**
#'
#'
#'    |col_name              |types     |description                                                                      |
#'    |:---------------------|:---------|:--------------------------------------------------------------------------------|
#'    |GROUP_SET             |character |Name of the split, "vs. Conference".                                             |
#'    |GROUP_VALUE           |character |Opponent conference, "East" or "West".                                           |
#'    |GP                    |character |Games played.                                                                    |
#'    |W                     |character |Wins.                                                                            |
#'    |L                     |character |Losses.                                                                          |
#'    |W_PCT                 |character |Wins percentage (0-1 decimal).                                                   |
#'    |MIN                   |character |Minutes played.                                                                  |
#'    |FGM                   |character |Field goals made.                                                                |
#'    |FGA                   |character |Field goal attempts.                                                             |
#'    |FG_PCT                |character |Field goal percentage (0-1).                                                     |
#'    |FG3M                  |character |Three-point field goals made.                                                    |
#'    |FG3A                  |character |Three-point field goal attempts.                                                 |
#'    |FG3_PCT               |character |Three-point field goal percentage (0-1).                                         |
#'    |FTM                   |character |Free throws made.                                                                |
#'    |FTA                   |character |Free throw attempts.                                                             |
#'    |FT_PCT                |character |Free throw percentage (0-1).                                                     |
#'    |OREB                  |character |Offensive rebounds.                                                              |
#'    |DREB                  |character |Defensive rebounds.                                                              |
#'    |REB                   |character |Total rebounds.                                                                  |
#'    |AST                   |character |Assists.                                                                         |
#'    |TOV                   |character |Turnovers.                                                                       |
#'    |STL                   |character |Steals.                                                                          |
#'    |BLK                   |character |Blocks.                                                                          |
#'    |BLKA                  |character |Shots by the player that opponents blocked.                                      |
#'    |PF                    |character |Personal fouls.                                                                  |
#'    |PFD                   |character |Personal fouls drawn.                                                            |
#'    |PTS                   |character |Points scored.                                                                   |
#'    |PLUS_MINUS            |character |Plus/minus point differential while on court.                                    |
#'    |NBA_FANTASY_PTS       |character |Fantasy points under the NBA's fantasy scoring.                                  |
#'    |DD2                   |character |Number of double-doubles.                                                        |
#'    |TD3                   |character |Number of triple-doubles.                                                        |
#'    |WNBA_FANTASY_PTS      |character |Fantasy points under the WNBA's fantasy scoring.                                 |
#'    |GP_RANK               |character |Rank by games played among the rows of this table (1 = most).                    |
#'    |W_RANK                |character |Rank by wins among the rows of this table (1 = most).                            |
#'    |L_RANK                |character |Rank by losses among the rows of this table (1 = most).                          |
#'    |W_PCT_RANK            |character |Rank by winning percentage among the rows of this table (1 = highest).           |
#'    |MIN_RANK              |character |Rank by minutes among the rows of this table (1 = most).                         |
#'    |FGM_RANK              |character |Rank by field goals made among the rows of this table (1 = most).                |
#'    |FGA_RANK              |character |Rank by field goal attempts among the rows of this table (1 = most).             |
#'    |FG_PCT_RANK           |character |Rank by field goal percentage among the rows of this table (1 = highest).        |
#'    |FG3M_RANK             |character |Rank by three-point field goals made among the rows of this table (1 = most).    |
#'    |FG3A_RANK             |character |Rank by three-point field goal attempts among the rows of this table (1 = most). |
#'    |FG3_PCT_RANK          |character |Rank by three-point percentage among the rows of this table (1 = highest).       |
#'    |FTM_RANK              |character |Rank by free throws made among the rows of this table (1 = most).                |
#'    |FTA_RANK              |character |Rank by free throw attempts among the rows of this table (1 = most).             |
#'    |FT_PCT_RANK           |character |Rank by free throw percentage among the rows of this table (1 = highest).        |
#'    |OREB_RANK             |character |Rank by offensive rebounds among the rows of this table (1 = most).              |
#'    |DREB_RANK             |character |Rank by defensive rebounds among the rows of this table (1 = most).              |
#'    |REB_RANK              |character |Rank by total rebounds among the rows of this table (1 = most).                  |
#'    |AST_RANK              |character |Rank by assists among the rows of this table (1 = most).                         |
#'    |TOV_RANK              |character |Rank by turnovers among the rows of this table (1 = most).                       |
#'    |STL_RANK              |character |Rank by steals among the rows of this table (1 = most).                          |
#'    |BLK_RANK              |character |Rank by blocks among the rows of this table (1 = most).                          |
#'    |BLKA_RANK             |character |Rank by own shots blocked by opponents among the rows of this table (1 = most).  |
#'    |PF_RANK               |character |Rank by personal fouls committed among the rows of this table (1 = most).        |
#'    |PFD_RANK              |character |Rank by personal fouls drawn among the rows of this table (1 = most).            |
#'    |PTS_RANK              |character |Rank by points among the rows of this table (1 = most).                          |
#'    |PLUS_MINUS_RANK       |character |Rank by plus-minus among the rows of this table (1 = highest).                   |
#'    |WNBA_FANTASY_PTS_RANK |character |Rank by WNBA fantasy points among the rows of this table (1 = most).             |
#'    |DD2_RANK              |character |Rank by double-doubles among the rows of this table (1 = most).                  |
#'    |TD3_RANK              |character |Rank by triple-doubles among the rows of this table (1 = most).                  |
#'    |WNBA_FANTASY_PTS_RANK |character |Rank by WNBA fantasy points among the rows of this table (1 = most).             |
#'
#'    **DivisionPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **OpponentPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'  wnba_playerdashboardbyopponent(player_id = '1628932', season = most_recent_wnba_season() - 1)
#' ```
wnba_playerdashboardbyopponent <- function(
    date_from = '',
    date_to = '',
    game_segment = '',
    last_n_games = 0,
    league_id = '10',
    location = '',
    measure_type = 'Base',
    month = 0,
    opponent_team_id = 0,
    outcome = '',
    po_round = '',
    pace_adjust = 'N',
    per_mode = 'Totals',
    period = 0,
    player_id = '1628932',
    plus_minus = 'N',
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playerdashboardbyopponent"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    DateFrom = date_from,
    DateTo = date_to,
    GameSegment = game_segment,
    LastNGames = last_n_games,
    LeagueID = league_id,
    Location = location,
    MeasureType = measure_type,
    Month = month,
    OpponentTeamID = opponent_team_id,
    Outcome = outcome,
    PaceAdjust = pace_adjust,
    PORound = po_round,
    PerMode = per_mode,
    Period = period,
    PlayerID = player_id,
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerdashboardbyopponent", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player dashboard by opponent data available for {player_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' @title
#' **Get WNBA Stats API Player Dashboard by Shooting Splits**
#' @rdname wnba_playerdashboardbyclutch
#' @author Saiem Gilani
#' @param date_from date_from
#' @param date_to date_to
#' @param game_segment game_segment
#' @param last_n_games last_n_games
#' @param league_id league_id
#' @param location location
#' @param measure_type measure_type
#' @param month month
#' @param opponent_team_id opponent_team_id
#' @param outcome outcome
#' @param po_round po_round
#' @param pace_adjust pace_adjust
#' @param per_mode per_mode
#' @param period period
#' @param player_id player_id
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: AssistedBy, AssitedShotPlayerDashboard,
#'  OverallPlayerDashboard, Shot5FTPlayerDashboard, Shot8FTPlayerDashboard,
#'  ShotAreaPlayerDashboard, ShotTypePlayerDashboard, ShotTypeSummaryPlayerDashboard
#'
#'    **OverallPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_shooting_splits_schema] table.
#'
#'    **Shot5FTPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_shooting_splits_schema] table.
#'
#'    **Shot8FTPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_shooting_splits_schema] table.
#'
#'    **ShotAreaPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_shooting_splits_schema] table.
#'
#'    **AssitedShotPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_shooting_splits_schema] table.
#'
#'    **ShotTypeSummaryPlayerDashboard**
#'
#'
#'    |col_name     |types     |description                                                       |
#'    |:------------|:---------|:-----------------------------------------------------------------|
#'    |GROUP_SET    |character |Name of the split, "Shot Type Summary".                           |
#'    |GROUP_VALUE  |character |Shot type, such as "Alley Oop" or "Bank Shot".                    |
#'    |FGM          |character |Field goals made.                                                 |
#'    |FGA          |character |Field goal attempts.                                              |
#'    |FG_PCT       |character |Field goal percentage (0-1).                                      |
#'    |FG3M         |character |Three-point field goals made.                                     |
#'    |FG3A         |character |Three-point field goal attempts.                                  |
#'    |FG3_PCT      |character |Three-point field goal percentage (0-1).                          |
#'    |EFG_PCT      |character |Effective field goal percentage (0-1).                            |
#'    |BLKA         |character |Shots by the player that opponents blocked.                       |
#'    |PCT_AST_2PM  |character |Share of made two-point field goals that were assisted (0-1).     |
#'    |PCT_UAST_2PM |character |Share of made two-point field goals that were unassisted (0-1).   |
#'    |PCT_AST_3PM  |character |Share of made three-point field goals that were assisted (0-1).   |
#'    |PCT_UAST_3PM |character |Share of made three-point field goals that were unassisted (0-1). |
#'    |PCT_AST_FGM  |character |Share of made field goals that were assisted (0-1).               |
#'    |PCT_UAST_FGM |character |Share of made field goals that were unassisted (0-1).             |
#'
#'    **ShotTypePlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_shooting_splits_schema] table.
#'
#'    **AssistedBy**
#'
#'
#'    Columns as documented in the shared [wnba_shooting_splits_assisted_by_schema] table.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @family WNBA Shooting Functions
#' @details
#' ```r
#'  wnba_playerdashboardbyshootingsplits(player_id = '1628932', season = most_recent_wnba_season() - 1)
#' ```
wnba_playerdashboardbyshootingsplits <- function(
    date_from = '',
    date_to = '',
    game_segment = '',
    last_n_games = 0,
    league_id = '10',
    location = '',
    measure_type = 'Base',
    month = 0,
    opponent_team_id = 0,
    outcome = '',
    po_round = '',
    pace_adjust = 'N',
    per_mode = 'Totals',
    period = 0,
    player_id = '1628932',
    plus_minus = 'N',
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playerdashboardbyshootingsplits"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    DateFrom = date_from,
    DateTo = date_to,
    GameSegment = game_segment,
    LastNGames = last_n_games,
    LeagueID = league_id,
    Location = location,
    MeasureType = measure_type,
    Month = month,
    OpponentTeamID = opponent_team_id,
    Outcome = outcome,
    PaceAdjust = pace_adjust,
    PORound = po_round,
    PerMode = per_mode,
    Period = period,
    PlayerID = player_id,
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerdashboardbyshootingsplits", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player dashboard by shooting splits data available for {player_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' @title
#' **Get WNBA Stats API Player Dashboard by Team Performance**
#' @rdname wnba_playerdashboardbyclutch
#' @author Saiem Gilani
#' @param date_from date_from
#' @param date_to date_to
#' @param game_segment game_segment
#' @param last_n_games last_n_games
#' @param league_id league_id
#' @param location location
#' @param measure_type measure_type
#' @param month month
#' @param opponent_team_id opponent_team_id
#' @param outcome outcome
#' @param po_round po_round
#' @param pace_adjust pace_adjust
#' @param per_mode per_mode
#' @param period period
#' @param player_id player_id
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: OverallPlayerDashboard,
#' PointsScoredPlayerDashboard, PointsAgainstPlayerDashboard,
#' ScoreDifferentialPlayerDashboard
#'
#'    **OverallPlayerDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_player_dashboard_schema] table.
#'
#'    **ScoreDifferentialPlayerDashboard**
#'
#'
#'    |col_name              |types     |description                                                                      |
#'    |:---------------------|:---------|:--------------------------------------------------------------------------------|
#'    |GROUP_SET             |character |Name of the split, "Score Differential".                                         |
#'    |GROUP_VALUE_ORDER     |character |Sort order the API gives the row; filled on the "All" rows, otherwise null.      |
#'    |GROUP_VALUE           |character |Game result the row covers, "W" or "L".                                          |
#'    |GROUP_VALUE_2         |character |Final margin range, such as "6-10 Points", or "All" for every margin.            |
#'    |GP                    |character |Games played.                                                                    |
#'    |W                     |character |Wins.                                                                            |
#'    |L                     |character |Losses.                                                                          |
#'    |W_PCT                 |character |Wins percentage (0-1 decimal).                                                   |
#'    |MIN                   |character |Minutes played.                                                                  |
#'    |FGM                   |character |Field goals made.                                                                |
#'    |FGA                   |character |Field goal attempts.                                                             |
#'    |FG_PCT                |character |Field goal percentage (0-1).                                                     |
#'    |FG3M                  |character |Three-point field goals made.                                                    |
#'    |FG3A                  |character |Three-point field goal attempts.                                                 |
#'    |FG3_PCT               |character |Three-point field goal percentage (0-1).                                         |
#'    |FTM                   |character |Free throws made.                                                                |
#'    |FTA                   |character |Free throw attempts.                                                             |
#'    |FT_PCT                |character |Free throw percentage (0-1).                                                     |
#'    |OREB                  |character |Offensive rebounds.                                                              |
#'    |DREB                  |character |Defensive rebounds.                                                              |
#'    |REB                   |character |Total rebounds.                                                                  |
#'    |AST                   |character |Assists.                                                                         |
#'    |TOV                   |character |Turnovers.                                                                       |
#'    |STL                   |character |Steals.                                                                          |
#'    |BLK                   |character |Blocks.                                                                          |
#'    |BLKA                  |character |Shots by the player that opponents blocked.                                      |
#'    |PF                    |character |Personal fouls.                                                                  |
#'    |PFD                   |character |Personal fouls drawn.                                                            |
#'    |PTS                   |character |Points scored.                                                                   |
#'    |PLUS_MINUS            |character |Plus/minus point differential while on court.                                    |
#'    |NBA_FANTASY_PTS       |character |Fantasy points under the NBA's fantasy scoring.                                  |
#'    |DD2                   |character |Number of double-doubles.                                                        |
#'    |TD3                   |character |Number of triple-doubles.                                                        |
#'    |WNBA_FANTASY_PTS      |character |Fantasy points under the WNBA's fantasy scoring.                                 |
#'    |GP_RANK               |character |Rank by games played among the rows of this table (1 = most).                    |
#'    |W_RANK                |character |Rank by wins among the rows of this table (1 = most).                            |
#'    |L_RANK                |character |Rank by losses among the rows of this table (1 = most).                          |
#'    |W_PCT_RANK            |character |Rank by winning percentage among the rows of this table (1 = highest).           |
#'    |MIN_RANK              |character |Rank by minutes among the rows of this table (1 = most).                         |
#'    |FGM_RANK              |character |Rank by field goals made among the rows of this table (1 = most).                |
#'    |FGA_RANK              |character |Rank by field goal attempts among the rows of this table (1 = most).             |
#'    |FG_PCT_RANK           |character |Rank by field goal percentage among the rows of this table (1 = highest).        |
#'    |FG3M_RANK             |character |Rank by three-point field goals made among the rows of this table (1 = most).    |
#'    |FG3A_RANK             |character |Rank by three-point field goal attempts among the rows of this table (1 = most). |
#'    |FG3_PCT_RANK          |character |Rank by three-point percentage among the rows of this table (1 = highest).       |
#'    |FTM_RANK              |character |Rank by free throws made among the rows of this table (1 = most).                |
#'    |FTA_RANK              |character |Rank by free throw attempts among the rows of this table (1 = most).             |
#'    |FT_PCT_RANK           |character |Rank by free throw percentage among the rows of this table (1 = highest).        |
#'    |OREB_RANK             |character |Rank by offensive rebounds among the rows of this table (1 = most).              |
#'    |DREB_RANK             |character |Rank by defensive rebounds among the rows of this table (1 = most).              |
#'    |REB_RANK              |character |Rank by total rebounds among the rows of this table (1 = most).                  |
#'    |AST_RANK              |character |Rank by assists among the rows of this table (1 = most).                         |
#'    |TOV_RANK              |character |Rank by turnovers among the rows of this table (1 = most).                       |
#'    |STL_RANK              |character |Rank by steals among the rows of this table (1 = most).                          |
#'    |BLK_RANK              |character |Rank by blocks among the rows of this table (1 = most).                          |
#'    |BLKA_RANK             |character |Rank by own shots blocked by opponents among the rows of this table (1 = most).  |
#'    |PF_RANK               |character |Rank by personal fouls committed among the rows of this table (1 = most).        |
#'    |PFD_RANK              |character |Rank by personal fouls drawn among the rows of this table (1 = most).            |
#'    |PTS_RANK              |character |Rank by points among the rows of this table (1 = most).                          |
#'    |PLUS_MINUS_RANK       |character |Rank by plus-minus among the rows of this table (1 = highest).                   |
#'    |NBA_FANTASY_PTS_RANK  |character |Rank by NBA fantasy points among the rows of this table (1 = most).              |
#'    |DD2_RANK              |character |Rank by double-doubles among the rows of this table (1 = most).                  |
#'    |TD3_RANK              |character |Rank by triple-doubles among the rows of this table (1 = most).                  |
#'    |WNBA_FANTASY_PTS_RANK |character |Rank by WNBA fantasy points among the rows of this table (1 = most).             |
#'
#'    **PointsScoredPlayerDashboard**
#'
#'
#'    Same columns as the **ScoreDifferentialPlayerDashboard** table above.
#'
#'    **PontsAgainstPlayerDashboard**
#'
#'
#'    Same columns as the **ScoreDifferentialPlayerDashboard** table above.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'  wnba_playerdashboardbyteamperformance(player_id = '1628932', season = most_recent_wnba_season() - 1)
#' ```
wnba_playerdashboardbyteamperformance <- function(
    date_from = '',
    date_to = '',
    game_segment = '',
    last_n_games = 0,
    league_id = '10',
    location = '',
    measure_type = 'Base',
    month = 0,
    opponent_team_id = 0,
    outcome = '',
    po_round = '',
    pace_adjust = 'N',
    per_mode = 'Totals',
    period = 0,
    player_id = '1628932',
    plus_minus = 'N',
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playerdashboardbyteamperformance"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    DateFrom = date_from,
    DateTo = date_to,
    GameSegment = game_segment,
    LastNGames = last_n_games,
    LeagueID = league_id,
    Location = location,
    MeasureType = measure_type,
    Month = month,
    OpponentTeamID = opponent_team_id,
    Outcome = outcome,
    PaceAdjust = pace_adjust,
    PORound = po_round,
    PerMode = per_mode,
    Period = period,
    PlayerID = player_id,
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerdashboardbyteamperformance", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player dashboard by team performance data available for {player_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' @title
#' **Get WNBA Stats API Player Dashboard Year over Year**
#' @rdname wnba_playerdashboardbyclutch
#' @author Saiem Gilani
#' @param date_from date_from
#' @param date_to date_to
#' @param game_segment game_segment
#' @param last_n_games last_n_games
#' @param league_id league_id
#' @param location location
#' @param measure_type measure_type
#' @param month month
#' @param opponent_team_id opponent_team_id
#' @param outcome outcome
#' @param po_round po_round
#' @param pace_adjust pace_adjust
#' @param per_mode per_mode
#' @param period period
#' @param player_id player_id
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: ByYearPlayerDashboard, OverallPlayerDashboard
#'
#'    **OverallPlayerDashboard**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GROUP_SET \tab character \tab Name of the split, "Overall". \cr
#'       GROUP_VALUE \tab character \tab Season the row covers, such as "2023". \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       MAX_GAME_DATE \tab character \tab Date of the latest game counted in the row. \cr
#'       GP \tab character \tab Games played. \cr
#'       W \tab character \tab Wins. \cr
#'       L \tab character \tab Losses. \cr
#'       W_PCT \tab character \tab Wins percentage (0-1 decimal). \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       FGM \tab character \tab Field goals made. \cr
#'       FGA \tab character \tab Field goal attempts. \cr
#'       FG_PCT \tab character \tab Field goal percentage (0-1). \cr
#'       FG3M \tab character \tab Three-point field goals made. \cr
#'       FG3A \tab character \tab Three-point field goal attempts. \cr
#'       FG3_PCT \tab character \tab Three-point field goal percentage (0-1). \cr
#'       FTM \tab character \tab Free throws made. \cr
#'       FTA \tab character \tab Free throw attempts. \cr
#'       FT_PCT \tab character \tab Free throw percentage (0-1). \cr
#'       OREB \tab character \tab Offensive rebounds. \cr
#'       DREB \tab character \tab Defensive rebounds. \cr
#'       REB \tab character \tab Total rebounds. \cr
#'       AST \tab character \tab Assists. \cr
#'       TOV \tab character \tab Turnovers. \cr
#'       STL \tab character \tab Steals. \cr
#'       BLK \tab character \tab Blocks. \cr
#'       BLKA \tab character \tab Shots by the player that opponents blocked. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PFD \tab character \tab Personal fouls drawn. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       PLUS_MINUS \tab character \tab Plus/minus point differential while on court. \cr
#'       NBA_FANTASY_PTS \tab character \tab Fantasy points under the NBA's fantasy scoring. \cr
#'       DD2 \tab character \tab Number of double-doubles. \cr
#'       TD3 \tab character \tab Number of triple-doubles. \cr
#'       WNBA_FANTASY_PTS \tab character \tab Fantasy points under the WNBA's fantasy scoring. \cr
#'       GP_RANK \tab character \tab Rank by games played among the rows of this table (1 = most). \cr
#'       W_RANK \tab character \tab Rank by wins among the rows of this table (1 = most). \cr
#'       L_RANK \tab character \tab Rank by losses among the rows of this table (1 = most). \cr
#'       W_PCT_RANK \tab character \tab Rank by winning percentage among the rows of this table (1 = highest). \cr
#'       MIN_RANK \tab character \tab Rank by minutes among the rows of this table (1 = most). \cr
#'       FGM_RANK \tab character \tab Rank by field goals made among the rows of this table (1 = most). \cr
#'       FGA_RANK \tab character \tab Rank by field goal attempts among the rows of this table (1 = most). \cr
#'       FG_PCT_RANK \tab character \tab Rank by field goal percentage among the rows of this table (1 = highest). \cr
#'       FG3M_RANK \tab character \tab Rank by three-point field goals made among the rows of this table (1 = most). \cr
#'       FG3A_RANK \tab character \tab Rank by three-point field goal attempts among the rows of this table (1 = most). \cr
#'       FG3_PCT_RANK \tab character \tab Rank by three-point percentage among the rows of this table (1 = highest). \cr
#'       FTM_RANK \tab character \tab Rank by free throws made among the rows of this table (1 = most). \cr
#'       FTA_RANK \tab character \tab Rank by free throw attempts among the rows of this table (1 = most). \cr
#'       FT_PCT_RANK \tab character \tab Rank by free throw percentage among the rows of this table (1 = highest). \cr
#'       OREB_RANK \tab character \tab Rank by offensive rebounds among the rows of this table (1 = most). \cr
#'       DREB_RANK \tab character \tab Rank by defensive rebounds among the rows of this table (1 = most). \cr
#'       REB_RANK \tab character \tab Rank by total rebounds among the rows of this table (1 = most). \cr
#'       AST_RANK \tab character \tab Rank by assists among the rows of this table (1 = most). \cr
#'       TOV_RANK \tab character \tab Rank by turnovers among the rows of this table (1 = most). \cr
#'       STL_RANK \tab character \tab Rank by steals among the rows of this table (1 = most). \cr
#'       BLK_RANK \tab character \tab Rank by blocks among the rows of this table (1 = most). \cr
#'       BLKA_RANK \tab character \tab Rank by own shots blocked by opponents among the rows of this table (1 = most). \cr
#'       PF_RANK \tab character \tab Rank by personal fouls committed among the rows of this table (1 = most). \cr
#'       PFD_RANK \tab character \tab Rank by personal fouls drawn among the rows of this table (1 = most). \cr
#'       PTS_RANK \tab character \tab Rank by points among the rows of this table (1 = most). \cr
#'       PLUS_MINUS_RANK \tab character \tab Rank by plus-minus among the rows of this table (1 = highest). \cr
#'       NBA_FANTASY_PTS_RANK \tab character \tab Rank by NBA fantasy points among the rows of this table (1 = most). \cr
#'       DD2_RANK \tab character \tab Rank by double-doubles among the rows of this table (1 = most). \cr
#'       TD3_RANK \tab character \tab Rank by triple-doubles among the rows of this table (1 = most). \cr
#'       WNBA_FANTASY_PTS_RANK \tab character \tab Rank by WNBA fantasy points among the rows of this table (1 = most). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **ByYearPlayerDashboard**
#'
#'
#'    Same columns as the **OverallPlayerDashboard** table above.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'  wnba_playerdashboardbyyearoveryear(player_id = '1628932', season = most_recent_wnba_season() - 1)
#' ```
wnba_playerdashboardbyyearoveryear <- function(
    date_from = '',
    date_to = '',
    game_segment = '',
    last_n_games = 0,
    league_id = '10',
    location = '',
    measure_type = 'Base',
    month = 0,
    opponent_team_id = 0,
    outcome = '',
    po_round = '',
    pace_adjust = 'N',
    per_mode = 'Totals',
    period = 0,
    player_id = '1628932',
    plus_minus = 'N',
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playerdashboardbyyearoveryear"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    DateFrom = date_from,
    DateTo = date_to,
    GameSegment = game_segment,
    LastNGames = last_n_games,
    LeagueID = league_id,
    Location = location,
    MeasureType = measure_type,
    Month = month,
    OpponentTeamID = opponent_team_id,
    Outcome = outcome,
    PaceAdjust = pace_adjust,
    PORound = po_round,
    PerMode = per_mode,
    Period = period,
    PlayerID = player_id,
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerdashboardbyyearoveryear", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player dashboard year-over-year data available for {player_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}
