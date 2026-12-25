## Team Dashboard parameters are the same

#' **Get WNBA Stats API Team Dashboard by Clutch Splits**
#' @name wnba_teamdashboardbyclutch
NULL
#' @title
#' **Get WNBA Stats API Team Dashboard by Clutch Splits**
#' @rdname wnba_teamdashboardbyclutch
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
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param team_id team_id
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: Last10Sec3Point2TeamDashboard,
#' Last10Sec3PointTeamDashboard, Last1Min5PointTeamDashboard, Last1MinPlusMinus5PointTeamDashboard,
#' Last30Sec3Point2TeamDashboard, Last30Sec3PointTeamDashboard, Last3Min5PointTeamDashboard,
#' Last3MinPlusMinus5PointTeamDashboard, Last5Min5PointTeamDashboard,
#' Last5MinPlusMinus5PointTeamDashboard, OverallTeamDashboard
#'
#'    **OverallTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **Last5Min5PointTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **Last3Min5PointTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **Last1Min5PointTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **Last30Sec3PointTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **Last10Sec3PointTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **Last5MinPlusMinus5PointTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **Last3MinPlusMinus5PointTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **Last1MinPlusMinus5PointTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **Last30Sec3Point2TeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **Last10Sec3Point2TeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Team Functions
#' @seealso [family_wnba_team] lists every function in this family.
#' @family WNBA Clutch Functions
#' @details
#' ```r
#'   wnba_teamdashboardbyclutch(team_id = '1611661328', season = most_recent_wnba_season() - 1)
#' ```
wnba_teamdashboardbyclutch <- function(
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
    pace_adjust = 'N',
    plus_minus = 'N',
    po_round = '',
    per_mode = 'Totals',
    period = 0,
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    team_id = '1611661328',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "teamdashboardbyclutch"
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
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    TeamID = team_id,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_teamdashboardbyclutch", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no team dashboard by clutch data for {team_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' @title
#' **Get WNBA Stats API Team Dashboard by Game Splits**
#' @rdname wnba_teamdashboardbyclutch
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
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param team_id team_id
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: ByActualMarginTeamDashboard,
#' ByHalfTeamDashboard, ByPeriodTeamDashboard, ByScoreMarginTeamDashboard,
#' OverallTeamDashboard
#'
#'    **OverallTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **ByHalfTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **ByPeriodTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **ByScoreMarginTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **ByActualMarginTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Team Functions
#' @seealso [family_wnba_team] lists every function in this family.
#' @details
#' ```r
#'   wnba_teamdashboardbygamesplits(team_id = '1611661328', season = most_recent_wnba_season() - 1)
#' ```
wnba_teamdashboardbygamesplits <- function(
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
    pace_adjust = 'N',
    plus_minus = 'N',
    po_round = '',
    per_mode = 'Totals',
    period = 0,
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    team_id = '1611661328',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "teamdashboardbygamesplits"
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
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    TeamID = team_id,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_teamdashboardbygamesplits", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no team dashboard by game splits data for {team_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}



#' @title
#' **Get WNBA Stats API Team Dashboard by General Splits**
#' @rdname wnba_teamdashboardbyclutch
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
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param team_id team_id
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: DaysRestTeamDashboard,
#' LocationTeamDashboard, MonthTeamDashboard, OverallTeamDashboard,
#' PrePostAllStarTeamDashboard, WinsLossesTeamDashboard
#'
#'    **OverallTeamDashboard**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GROUP_SET \tab character \tab Name of the split, "Overall". \cr
#'       GROUP_VALUE \tab character \tab Season the row covers, such as "2023". \cr
#'       SEASON_YEAR \tab character \tab Season year string ('YYYY-YY' format). \cr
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
#'       BLKA \tab character \tab Shots by the team that opponents blocked. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PFD \tab character \tab Personal fouls drawn. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       PLUS_MINUS \tab character \tab Plus/minus point differential while on court. \cr
#'       GP_RANK \tab character \tab Rank by games played among the rows of this table (1 = most). \cr
#'       W_RANK \tab character \tab Rank by wins among the rows of this table (1 = most). \cr
#'       L_RANK \tab character \tab Rank by losses among the rows of this table (1 = fewest). \cr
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
#'       TOV_RANK \tab character \tab Rank by turnovers among the rows of this table (1 = fewest). \cr
#'       STL_RANK \tab character \tab Rank by steals among the rows of this table (1 = most). \cr
#'       BLK_RANK \tab character \tab Rank by blocks among the rows of this table (1 = most). \cr
#'       BLKA_RANK \tab character \tab Rank by own shots blocked by opponents among the rows of this table (1 = fewest). \cr
#'       PF_RANK \tab character \tab Rank by personal fouls committed among the rows of this table (1 = fewest). \cr
#'       PFD_RANK \tab character \tab Rank by personal fouls drawn among the rows of this table (1 = most). \cr
#'       PTS_RANK \tab character \tab Rank by points among the rows of this table (1 = most). \cr
#'       PLUS_MINUS_RANK \tab character \tab Rank by plus-minus among the rows of this table (1 = highest). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **LocationTeamDashboard**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GROUP_SET \tab character \tab Name of the split, "Location". \cr
#'       GROUP_VALUE \tab character \tab Where the games were played, "Home" or "Road". \cr
#'       TEAM_GAME_LOCATION \tab character \tab Where the games were played, "Home" or "Road". \cr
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
#'       BLKA \tab character \tab Shots by the team that opponents blocked. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PFD \tab character \tab Personal fouls drawn. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       PLUS_MINUS \tab character \tab Plus/minus point differential while on court. \cr
#'       GP_RANK \tab character \tab Rank by games played among the rows of this table (1 = most). \cr
#'       W_RANK \tab character \tab Rank by wins among the rows of this table (1 = most). \cr
#'       L_RANK \tab character \tab Rank by losses among the rows of this table (1 = fewest). \cr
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
#'       TOV_RANK \tab character \tab Rank by turnovers among the rows of this table (1 = fewest). \cr
#'       STL_RANK \tab character \tab Rank by steals among the rows of this table (1 = most). \cr
#'       BLK_RANK \tab character \tab Rank by blocks among the rows of this table (1 = most). \cr
#'       BLKA_RANK \tab character \tab Rank by own shots blocked by opponents among the rows of this table (1 = fewest). \cr
#'       PF_RANK \tab character \tab Rank by personal fouls committed among the rows of this table (1 = fewest). \cr
#'       PFD_RANK \tab character \tab Rank by personal fouls drawn among the rows of this table (1 = most). \cr
#'       PTS_RANK \tab character \tab Rank by points among the rows of this table (1 = most). \cr
#'       PLUS_MINUS_RANK \tab character \tab Rank by plus-minus among the rows of this table (1 = highest). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **WinsLossesTeamDashboard**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GROUP_SET \tab character \tab Name of the split, "Wins/Losses". \cr
#'       GROUP_VALUE \tab character \tab Result of the games, "Wins" or "Losses". \cr
#'       GAME_RESULT \tab character \tab Result of the games, "Wins" or "Losses". \cr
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
#'       BLKA \tab character \tab Shots by the team that opponents blocked. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PFD \tab character \tab Personal fouls drawn. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       PLUS_MINUS \tab character \tab Plus/minus point differential while on court. \cr
#'       GP_RANK \tab character \tab Rank by games played among the rows of this table (1 = most). \cr
#'       W_RANK \tab character \tab Rank by wins among the rows of this table (1 = most). \cr
#'       L_RANK \tab character \tab Rank by losses among the rows of this table (1 = fewest). \cr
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
#'       TOV_RANK \tab character \tab Rank by turnovers among the rows of this table (1 = fewest). \cr
#'       STL_RANK \tab character \tab Rank by steals among the rows of this table (1 = most). \cr
#'       BLK_RANK \tab character \tab Rank by blocks among the rows of this table (1 = most). \cr
#'       BLKA_RANK \tab character \tab Rank by own shots blocked by opponents among the rows of this table (1 = fewest). \cr
#'       PF_RANK \tab character \tab Rank by personal fouls committed among the rows of this table (1 = fewest). \cr
#'       PFD_RANK \tab character \tab Rank by personal fouls drawn among the rows of this table (1 = most). \cr
#'       PTS_RANK \tab character \tab Rank by points among the rows of this table (1 = most). \cr
#'       PLUS_MINUS_RANK \tab character \tab Rank by plus-minus among the rows of this table (1 = highest). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **MonthTeamDashboard**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GROUP_SET \tab character \tab Name of the split, "Month". \cr
#'       GROUP_VALUE \tab character \tab Month the games were played in, such as "June". \cr
#'       SEASON_MONTH_NAME \tab character \tab Month the games were played in, such as "June". \cr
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
#'       BLKA \tab character \tab Shots by the team that opponents blocked. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PFD \tab character \tab Personal fouls drawn. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       PLUS_MINUS \tab character \tab Plus/minus point differential while on court. \cr
#'       GP_RANK \tab character \tab Rank by games played among the rows of this table (1 = most). \cr
#'       W_RANK \tab character \tab Rank by wins among the rows of this table (1 = most). \cr
#'       L_RANK \tab character \tab Rank by losses among the rows of this table (1 = fewest). \cr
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
#'       TOV_RANK \tab character \tab Rank by turnovers among the rows of this table (1 = fewest). \cr
#'       STL_RANK \tab character \tab Rank by steals among the rows of this table (1 = most). \cr
#'       BLK_RANK \tab character \tab Rank by blocks among the rows of this table (1 = most). \cr
#'       BLKA_RANK \tab character \tab Rank by own shots blocked by opponents among the rows of this table (1 = fewest). \cr
#'       PF_RANK \tab character \tab Rank by personal fouls committed among the rows of this table (1 = fewest). \cr
#'       PFD_RANK \tab character \tab Rank by personal fouls drawn among the rows of this table (1 = most). \cr
#'       PTS_RANK \tab character \tab Rank by points among the rows of this table (1 = most). \cr
#'       PLUS_MINUS_RANK \tab character \tab Rank by plus-minus among the rows of this table (1 = highest). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **PrePostAllStarTeamDashboard**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GROUP_SET \tab character \tab Name of the split, "Pre/Post All-Star". \cr
#'       GROUP_VALUE \tab character \tab Part of the season, "Pre All-Star" or "Post All-Star". \cr
#'       SEASON_SEGMENT \tab character \tab Season segment filter ('Pre All-Star' / 'Post All-Star'). \cr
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
#'       BLKA \tab character \tab Shots by the team that opponents blocked. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PFD \tab character \tab Personal fouls drawn. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       PLUS_MINUS \tab character \tab Plus/minus point differential while on court. \cr
#'       GP_RANK \tab character \tab Rank by games played among the rows of this table (1 = most). \cr
#'       W_RANK \tab character \tab Rank by wins among the rows of this table (1 = most). \cr
#'       L_RANK \tab character \tab Rank by losses among the rows of this table (1 = fewest). \cr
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
#'       TOV_RANK \tab character \tab Rank by turnovers among the rows of this table (1 = fewest). \cr
#'       STL_RANK \tab character \tab Rank by steals among the rows of this table (1 = most). \cr
#'       BLK_RANK \tab character \tab Rank by blocks among the rows of this table (1 = most). \cr
#'       BLKA_RANK \tab character \tab Rank by own shots blocked by opponents among the rows of this table (1 = fewest). \cr
#'       PF_RANK \tab character \tab Rank by personal fouls committed among the rows of this table (1 = fewest). \cr
#'       PFD_RANK \tab character \tab Rank by personal fouls drawn among the rows of this table (1 = most). \cr
#'       PTS_RANK \tab character \tab Rank by points among the rows of this table (1 = most). \cr
#'       PLUS_MINUS_RANK \tab character \tab Rank by plus-minus among the rows of this table (1 = highest). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **DaysRestTeamDashboard**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GROUP_SET \tab character \tab Name of the split, "Days Rest". \cr
#'       GROUP_VALUE \tab character \tab Days of rest before the game, such as "0 Days Rest". \cr
#'       TEAM_DAYS_REST_RANGE \tab character \tab Days of rest before the game, such as "0 Days Rest". \cr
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
#'       BLKA \tab character \tab Shots by the team that opponents blocked. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PFD \tab character \tab Personal fouls drawn. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       PLUS_MINUS \tab character \tab Plus/minus point differential while on court. \cr
#'       GP_RANK \tab character \tab Rank by games played among the rows of this table (1 = most). \cr
#'       W_RANK \tab character \tab Rank by wins among the rows of this table (1 = most). \cr
#'       L_RANK \tab character \tab Rank by losses among the rows of this table (1 = fewest). \cr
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
#'       TOV_RANK \tab character \tab Rank by turnovers among the rows of this table (1 = fewest). \cr
#'       STL_RANK \tab character \tab Rank by steals among the rows of this table (1 = most). \cr
#'       BLK_RANK \tab character \tab Rank by blocks among the rows of this table (1 = most). \cr
#'       BLKA_RANK \tab character \tab Rank by own shots blocked by opponents among the rows of this table (1 = fewest). \cr
#'       PF_RANK \tab character \tab Rank by personal fouls committed among the rows of this table (1 = fewest). \cr
#'       PFD_RANK \tab character \tab Rank by personal fouls drawn among the rows of this table (1 = most). \cr
#'       PTS_RANK \tab character \tab Rank by points among the rows of this table (1 = most). \cr
#'       PLUS_MINUS_RANK \tab character \tab Rank by plus-minus among the rows of this table (1 = highest). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Team Functions
#' @seealso [family_wnba_team] lists every function in this family.
#' @details
#' ```r
#'   wnba_teamdashboardbygeneralsplits(team_id = '1611661328', season = most_recent_wnba_season() - 1)
#' ```
wnba_teamdashboardbygeneralsplits <- function(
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
    pace_adjust = 'N',
    plus_minus = 'N',
    po_round = '',
    per_mode = 'Totals',
    period = 0,
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    team_id = '1611661328',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "teamdashboardbygeneralsplits"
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
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    TeamID = team_id,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_teamdashboardbygeneralsplits", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no team dashboard by general splits data for {team_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}



#' @title
#' **Get WNBA Stats API Team Dashboard by Last N Games**
#' @rdname wnba_teamdashboardbyclutch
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
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param team_id team_id
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: GameNumberTeamDashboard,
#' Last10TeamDashboard, Last15TeamDashboard, Last20TeamDashboard,
#' Last5TeamDashboard, OverallTeamDashboard
#'
#'    **OverallTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **Last5TeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **Last10TeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **Last15TeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **Last20TeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **GameNumberTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Team Functions
#' @seealso [family_wnba_team] lists every function in this family.
#' @details
#' ```r
#'   wnba_teamdashboardbylastngames(team_id = '1611661328', season = most_recent_wnba_season() - 1)
#' ```
wnba_teamdashboardbylastngames <- function(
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
    pace_adjust = 'N',
    plus_minus = 'N',
    po_round = '',
    per_mode = 'Totals',
    period = 0,
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    team_id = '1611661328',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "teamdashboardbylastngames"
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
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    TeamID = team_id,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_teamdashboardbylastngames", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no teamdashboard by last n games data for {team_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}



#' @title
#' **Get WNBA Stats API Team Dashboard by Opponent**
#' @rdname wnba_teamdashboardbyclutch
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
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param team_id team_id
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: ConferenceTeamDashboard,
#' DivisionTeamDashboard, OpponentTeamDashboard, OverallTeamDashboard
#'
#'    **OverallTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **ConferenceTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **DivisionTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **OpponentTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Team Functions
#' @seealso [family_wnba_team] lists every function in this family.
#' @details
#' ```r
#'   wnba_teamdashboardbyopponent(team_id = '1611661328', season = most_recent_wnba_season() - 1)
#' ```
wnba_teamdashboardbyopponent <- function(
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
    pace_adjust = 'N',
    plus_minus = 'N',
    po_round = '',
    per_mode = 'Totals',
    period = 0,
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    team_id = '1611661328',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "teamdashboardbyopponent"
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
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    TeamID = team_id,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_teamdashboardbyopponent", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no team dashboard by opponent data for {team_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' @title
#' **Get WNBA Stats API Team Dashboard by Shooting Splits**
#' @rdname wnba_teamdashboardbyclutch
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
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param team_id team_id
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: AssistedBy,
#' AssitedShotTeamDashboard, OverallTeamDashboard, Shot5FTTeamDashboard,
#' Shot8FTTeamDashboard, ShotAreaTeamDashboard, ShotTypeTeamDashboard
#'
#'    **OverallTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_shooting_splits_schema] table.
#'
#'    **Shot5FTTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_shooting_splits_schema] table.
#'
#'    **Shot8FTTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_shooting_splits_schema] table.
#'
#'    **ShotAreaTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_shooting_splits_schema] table.
#'
#'    **AssitedShotTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_shooting_splits_schema] table.
#'
#'    **ShotTypeTeamDashboard**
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
#' @concept WNBA Team Functions
#' @seealso [family_wnba_team] lists every function in this family.
#' @family WNBA Shooting Functions
#' @details
#' Team Dashboard by Shooting Splits page on stats.wnba.com: \code{stats.wnba.com/team/1611661328/shooting/}
#' ```r
#'   wnba_teamdashboardbyshootingsplits(team_id = '1611661328', season = most_recent_wnba_season() - 1)
#' ```
wnba_teamdashboardbyshootingsplits <- function(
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
    pace_adjust = 'N',
    plus_minus = 'N',
    po_round = '',
    per_mode = 'Totals',
    period = 0,
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    team_id = '1611661328',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "teamdashboardbyshootingsplits"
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
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    TeamID = team_id,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_teamdashboardbyshootingsplits", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no team dashboard by shooting splits data for {team_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' @title
#' **Get WNBA Stats API Team Dashboard by Team Performance**
#' @rdname wnba_teamdashboardbyclutch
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
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param team_id team_id
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: OverallTeamDashboard,
#' PointsScoredTeamDashboard, PontsAgainstTeamDashboard, ScoreDifferentialTeamDashboard
#'
#'    **OverallTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **ScoreDifferentialTeamDashboard**
#'
#'
#'    |col_name          |types     |description                                                                       |
#'    |:-----------------|:---------|:---------------------------------------------------------------------------------|
#'    |GROUP_SET         |character |Name of the split, "Score Differential".                                          |
#'    |GROUP_VALUE_ORDER |character |Sort order the API gives the row; filled on the "All" rows, otherwise null.       |
#'    |GROUP_VALUE       |character |Game result the row covers, "W" or "L".                                           |
#'    |GROUP_VALUE_2     |character |Final margin range, such as "6-10 Points", or "All" for every margin.             |
#'    |GP                |character |Games played.                                                                     |
#'    |W                 |character |Wins.                                                                             |
#'    |L                 |character |Losses.                                                                           |
#'    |W_PCT             |character |Wins percentage (0-1 decimal).                                                    |
#'    |MIN               |character |Minutes played.                                                                   |
#'    |FGM               |character |Field goals made.                                                                 |
#'    |FGA               |character |Field goal attempts.                                                              |
#'    |FG_PCT            |character |Field goal percentage (0-1).                                                      |
#'    |FG3M              |character |Three-point field goals made.                                                     |
#'    |FG3A              |character |Three-point field goal attempts.                                                  |
#'    |FG3_PCT           |character |Three-point field goal percentage (0-1).                                          |
#'    |FTM               |character |Free throws made.                                                                 |
#'    |FTA               |character |Free throw attempts.                                                              |
#'    |FT_PCT            |character |Free throw percentage (0-1).                                                      |
#'    |OREB              |character |Offensive rebounds.                                                               |
#'    |DREB              |character |Defensive rebounds.                                                               |
#'    |REB               |character |Total rebounds.                                                                   |
#'    |AST               |character |Assists.                                                                          |
#'    |TOV               |character |Turnovers.                                                                        |
#'    |STL               |character |Steals.                                                                           |
#'    |BLK               |character |Blocks.                                                                           |
#'    |BLKA              |character |Shots by the team that opponents blocked.                                         |
#'    |PF                |character |Personal fouls.                                                                   |
#'    |PFD               |character |Personal fouls drawn.                                                             |
#'    |PTS               |character |Points scored.                                                                    |
#'    |PLUS_MINUS        |character |Plus/minus point differential while on court.                                     |
#'    |GP_RANK           |character |Rank by games played among the rows of this table (1 = most).                     |
#'    |W_RANK            |character |Rank by wins among the rows of this table (1 = most).                             |
#'    |L_RANK            |character |Rank by losses among the rows of this table (1 = fewest).                         |
#'    |W_PCT_RANK        |character |Rank by winning percentage among the rows of this table (1 = highest).            |
#'    |MIN_RANK          |character |Rank by minutes among the rows of this table (1 = most).                          |
#'    |FGM_RANK          |character |Rank by field goals made among the rows of this table (1 = most).                 |
#'    |FGA_RANK          |character |Rank by field goal attempts among the rows of this table (1 = most).              |
#'    |FG_PCT_RANK       |character |Rank by field goal percentage among the rows of this table (1 = highest).         |
#'    |FG3M_RANK         |character |Rank by three-point field goals made among the rows of this table (1 = most).     |
#'    |FG3A_RANK         |character |Rank by three-point field goal attempts among the rows of this table (1 = most).  |
#'    |FG3_PCT_RANK      |character |Rank by three-point percentage among the rows of this table (1 = highest).        |
#'    |FTM_RANK          |character |Rank by free throws made among the rows of this table (1 = most).                 |
#'    |FTA_RANK          |character |Rank by free throw attempts among the rows of this table (1 = most).              |
#'    |FT_PCT_RANK       |character |Rank by free throw percentage among the rows of this table (1 = highest).         |
#'    |OREB_RANK         |character |Rank by offensive rebounds among the rows of this table (1 = most).               |
#'    |DREB_RANK         |character |Rank by defensive rebounds among the rows of this table (1 = most).               |
#'    |REB_RANK          |character |Rank by total rebounds among the rows of this table (1 = most).                   |
#'    |AST_RANK          |character |Rank by assists among the rows of this table (1 = most).                          |
#'    |TOV_RANK          |character |Rank by turnovers among the rows of this table (1 = fewest).                      |
#'    |STL_RANK          |character |Rank by steals among the rows of this table (1 = most).                           |
#'    |BLK_RANK          |character |Rank by blocks among the rows of this table (1 = most).                           |
#'    |BLKA_RANK         |character |Rank by own shots blocked by opponents among the rows of this table (1 = fewest). |
#'    |PF_RANK           |character |Rank by personal fouls committed among the rows of this table (1 = fewest).       |
#'    |PFD_RANK          |character |Rank by personal fouls drawn among the rows of this table (1 = most).             |
#'    |PTS_RANK          |character |Rank by points among the rows of this table (1 = most).                           |
#'    |PLUS_MINUS_RANK   |character |Rank by plus-minus among the rows of this table (1 = highest).                    |
#'
#'    **PointsScoredTeamDashboard**
#'
#'
#'    Same columns as the **ScoreDifferentialTeamDashboard** table above.
#'
#'    **PontsAgainstTeamDashboard**
#'
#'
#'    Same columns as the **ScoreDifferentialTeamDashboard** table above.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Team Functions
#' @seealso [family_wnba_team] lists every function in this family.
#' @details
#' ```r
#'   wnba_teamdashboardbyteamperformance(team_id = '1611661328', season = most_recent_wnba_season() - 1)
#' ```
wnba_teamdashboardbyteamperformance <- function(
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
    pace_adjust = 'N',
    plus_minus = 'N',
    po_round = '',
    per_mode = 'Totals',
    period = 0,
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    team_id = '1611661328',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "teamdashboardbyteamperformance"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    DateFrom =  date_from,
    DateTo =  date_to,
    GameSegment =  game_segment,
    LastNGames =  last_n_games,
    LeagueID =  league_id,
    Location =  location,
    MeasureType =  measure_type,
    Month =  month,
    OpponentTeamID =  opponent_team_id,
    Outcome =  outcome,
    PaceAdjust =  pace_adjust,
    PORound =  po_round,
    PerMode =  per_mode,
    Period =  period,
    PlusMinus =  plus_minus,
    Rank =  rank,
    Season =  season,
    SeasonSegment =  season_segment,
    SeasonType =  season_type,
    ShotClockRange =  shot_clock_range,
    TeamID =  team_id,
    VsConference =  vs_conference,
    VsDivision =  vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_teamdashboardbyteamperformance", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no team dashboard by team performance data for {team_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' @title
#' **Get WNBA Stats API Team Dashboard Year over Year**
#' @rdname wnba_teamdashboardbyclutch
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
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param team_id team_id
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: ByYearTeamDashboard, OverallTeamDashboard
#'
#'    **OverallTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#'    **ByYearTeamDashboard**
#'
#'
#'    Columns as documented in the shared [wnba_team_dashboard_schema] table.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Team Functions
#' @seealso [family_wnba_team] lists every function in this family.
#' @details
#' ```r
#'   wnba_teamdashboardbyyearoveryear(team_id = '1611661328', season = most_recent_wnba_season() - 1)
#' ```
wnba_teamdashboardbyyearoveryear <- function(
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
    pace_adjust = 'N',
    plus_minus = 'N',
    po_round = '',
    per_mode = 'Totals',
    period = 0,
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    team_id = '1611661328',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "teamdashboardbyyearoveryear"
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
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    TeamID = team_id,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_teamdashboardbyyearoveryear", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no team dashboard by year-over-year data for {team_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Team Dashboard - Lineups**
#' @name wnba_teamdashlineups
NULL
#' @title
#' **Get WNBA Stats API Team Dashboard - Lineups**
#' @rdname wnba_teamdashlineups
#' @author Saiem Gilani
#' @param date_from date_from
#' @param date_to date_to
#' @param game_id game_id
#' @param game_segment game_segment
#' @param group_quantity group_quantity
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
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param shot_clock_range shot_clock_range
#' @param team_id team_id
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: Lineups, Overall
#'
#'    **Overall**
#'
#'
#'    Columns as documented in the shared [wnba_team_summary_overall_schema] table.
#'
#'    **Lineups**
#'
#'
#'    |col_name        |types     |description                                                                       |
#'    |:---------------|:---------|:---------------------------------------------------------------------------------|
#'    |GROUP_SET       |character |Name of the split, "Lineups".                                                     |
#'    |GROUP_ID        |character |Group identifier (e.g. conference group_id).                                      |
#'    |GROUP_NAME      |character |Group name.                                                                       |
#'    |GP              |character |Games played.                                                                     |
#'    |W               |character |Wins.                                                                             |
#'    |L               |character |Losses.                                                                           |
#'    |W_PCT           |character |Wins percentage (0-1 decimal).                                                    |
#'    |MIN             |character |Minutes played.                                                                   |
#'    |FGM             |character |Field goals made.                                                                 |
#'    |FGA             |character |Field goal attempts.                                                              |
#'    |FG_PCT          |character |Field goal percentage (0-1).                                                      |
#'    |FG3M            |character |Three-point field goals made.                                                     |
#'    |FG3A            |character |Three-point field goal attempts.                                                  |
#'    |FG3_PCT         |character |Three-point field goal percentage (0-1).                                          |
#'    |FTM             |character |Free throws made.                                                                 |
#'    |FTA             |character |Free throw attempts.                                                              |
#'    |FT_PCT          |character |Free throw percentage (0-1).                                                      |
#'    |OREB            |character |Offensive rebounds.                                                               |
#'    |DREB            |character |Defensive rebounds.                                                               |
#'    |REB             |character |Total rebounds.                                                                   |
#'    |AST             |character |Assists.                                                                          |
#'    |TOV             |character |Turnovers.                                                                        |
#'    |STL             |character |Steals.                                                                           |
#'    |BLK             |character |Blocks.                                                                           |
#'    |BLKA            |character |Shots by the lineup that opponents blocked.                                       |
#'    |PF              |character |Personal fouls.                                                                   |
#'    |PFD             |character |Personal fouls drawn.                                                             |
#'    |PTS             |character |Points scored.                                                                    |
#'    |PLUS_MINUS      |character |Plus/minus point differential while on court.                                     |
#'    |GP_RANK         |character |Rank by games played among the rows of this table (1 = most).                     |
#'    |W_RANK          |character |Rank by wins among the rows of this table (1 = most).                             |
#'    |L_RANK          |character |Rank by losses among the rows of this table (1 = fewest).                         |
#'    |W_PCT_RANK      |character |Rank by winning percentage among the rows of this table (1 = highest).            |
#'    |MIN_RANK        |character |Rank by minutes among the rows of this table (1 = most).                          |
#'    |FGM_RANK        |character |Rank by field goals made among the rows of this table (1 = most).                 |
#'    |FGA_RANK        |character |Rank by field goal attempts among the rows of this table (1 = most).              |
#'    |FG_PCT_RANK     |character |Rank by field goal percentage among the rows of this table (1 = highest).         |
#'    |FG3M_RANK       |character |Rank by three-point field goals made among the rows of this table (1 = most).     |
#'    |FG3A_RANK       |character |Rank by three-point field goal attempts among the rows of this table (1 = most).  |
#'    |FG3_PCT_RANK    |character |Rank by three-point percentage among the rows of this table (1 = highest).        |
#'    |FTM_RANK        |character |Rank by free throws made among the rows of this table (1 = most).                 |
#'    |FTA_RANK        |character |Rank by free throw attempts among the rows of this table (1 = most).              |
#'    |FT_PCT_RANK     |character |Rank by free throw percentage among the rows of this table (1 = highest).         |
#'    |OREB_RANK       |character |Rank by offensive rebounds among the rows of this table (1 = most).               |
#'    |DREB_RANK       |character |Rank by defensive rebounds among the rows of this table (1 = most).               |
#'    |REB_RANK        |character |Rank by total rebounds among the rows of this table (1 = most).                   |
#'    |AST_RANK        |character |Rank by assists among the rows of this table (1 = most).                          |
#'    |TOV_RANK        |character |Rank by turnovers among the rows of this table (1 = fewest).                      |
#'    |STL_RANK        |character |Rank by steals among the rows of this table (1 = most).                           |
#'    |BLK_RANK        |character |Rank by blocks among the rows of this table (1 = most).                           |
#'    |BLKA_RANK       |character |Rank by own shots blocked by opponents among the rows of this table (1 = fewest). |
#'    |PF_RANK         |character |Rank by personal fouls committed among the rows of this table (1 = fewest).       |
#'    |PFD_RANK        |character |Rank by personal fouls drawn among the rows of this table (1 = most).             |
#'    |PTS_RANK        |character |Rank by points among the rows of this table (1 = most).                           |
#'    |PLUS_MINUS_RANK |character |Rank by plus-minus among the rows of this table (1 = highest).                    |
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Team Functions
#' @seealso [family_wnba_team] lists every function in this family.
#' @family WNBA Lineup Functions
#' @details
#' ```r
#'   wnba_teamdashlineups(team_id = '1611661328', season = most_recent_wnba_season() - 1)
#' ```
wnba_teamdashlineups <- function(
    date_from = '',
    date_to = '',
    game_id = '',
    game_segment = '',
    group_quantity = 5,
    last_n_games = 0,
    league_id = '10',
    location = '',
    measure_type = 'Base',
    month = 0,
    opponent_team_id = 0,
    outcome = '',
    pace_adjust = 'N',
    plus_minus = 'N',
    po_round = '',
    per_mode = 'Totals',
    period = 0,
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    team_id = '1611661328',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "teamdashlineups"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    DateFrom = date_from,
    DateTo = date_to,
    GameID = game_id,
    GameSegment = game_segment,
    GroupQuantity = group_quantity,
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
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    TeamID = team_id,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_teamdashlineups", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no team dashboard by lineups data for {team_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}
