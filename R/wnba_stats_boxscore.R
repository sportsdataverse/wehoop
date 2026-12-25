#' **Get WNBA Stats API Boxscore Traditional V2**
#' @name wnba_boxscoretraditionalv2
NULL
#' @title
#' **Get WNBA Stats API Boxscore Traditional V2**
#' @rdname wnba_boxscoretraditionalv2
#' @author Saiem Gilani
#' @param game_id Game ID
#' @param start_period start_period
#' @param end_period end_period
#' @param start_range start_range
#' @param end_range end_range
#' @param range_type range_type
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return A list of data frames: PlayerStats, TeamStarterBenchStats, TeamStats
#' 
#'    **PlayerStats** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       START_POSITION \tab character \tab Starting position: "G", "F" or "C"; blank for a player who did not start. \cr
#'       COMMENT \tab character \tab Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). \cr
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
#'       STL \tab character \tab Steals. \cr
#'       BLK \tab character \tab Blocks. \cr
#'       TO \tab character \tab Turnovers. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       PLUS_MINUS \tab character \tab Plus/minus point differential while on court. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **TeamStats** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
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
#'       STL \tab character \tab Steals. \cr
#'       BLK \tab character \tab Blocks. \cr
#'       TO \tab character \tab Turnovers. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       PLUS_MINUS \tab character \tab Plus/minus point differential while on court. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **TeamStarterBenchStats** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       STARTERS_BENCH \tab character \tab Group of players the row covers, "Starters" or "Bench". \cr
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
#'       STL \tab character \tab Steals. \cr
#'       BLK \tab character \tab Blocks. \cr
#'       TO \tab character \tab Turnovers. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PTS \tab character \tab Points scored. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Boxscore Functions
#' @details 
#' ```r
#'   wnba_boxscoretraditionalv2(game_id = "1022200034")
#' ```
wnba_boxscoretraditionalv2 <- function(
    game_id,
    start_period = 0,
    end_period = 14,
    start_range = 0,
    end_range = 0,
    range_type = 0,
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "boxscoretraditionalv2"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    EndPeriod = end_period,
    EndRange = end_range,
    GameID = pad_id(game_id),
    RangeType = range_type,
    StartPeriod = start_period,
    StartRange = start_range
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_boxscoretraditionalv2", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no traditional boxscore v2 data for {game_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' @title
#' **Get WNBA Stats API Boxscore Advanced V2**
#' @rdname wnba_boxscoretraditionalv2
#' @author Saiem Gilani
#' @param game_id Game ID
#' @param start_period start_period
#' @param end_period end_period
#' @param start_range start_range
#' @param end_range end_range
#' @param range_type range_type
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: PlayerStats, TeamStats
#' 
#'    **PlayerStats** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       START_POSITION \tab character \tab Starting position: "G", "F" or "C"; blank for a player who did not start. \cr
#'       COMMENT \tab character \tab Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       E_OFF_RATING \tab character \tab Estimated points the team scored per 100 possessions with the player on the court. \cr
#'       OFF_RATING \tab character \tab Offensive rating (points produced per 100 possessions). \cr
#'       E_DEF_RATING \tab character \tab Estimated points the team allowed per 100 possessions with the player on the court. \cr
#'       DEF_RATING \tab character \tab Defensive rating (points allowed per 100 possessions). \cr
#'       E_NET_RATING \tab character \tab Estimated net rating: offensive rating minus defensive rating. \cr
#'       NET_RATING \tab character \tab Net rating (off rating - def rating). \cr
#'       AST_PCT \tab character \tab Assist percentage (0-1). \cr
#'       AST_TOV \tab character \tab Assists per turnover. \cr
#'       AST_RATIO \tab character \tab Assist ratio (assists per 100 possessions used). \cr
#'       OREB_PCT \tab character \tab Offensive rebound percentage (0-1). \cr
#'       DREB_PCT \tab character \tab Defensive rebound percentage (0-1). \cr
#'       REB_PCT \tab character \tab Total rebound percentage (0-1). \cr
#'       TM_TOV_PCT \tab character \tab Player's turnovers relative to possessions used. \cr
#'       EFG_PCT \tab character \tab Effective field goal percentage (0-1). \cr
#'       TS_PCT \tab character \tab True shooting percentage (0-1). \cr
#'       USG_PCT \tab character \tab Usage percentage (0-1). \cr
#'       E_USG_PCT \tab character \tab Estimated share of the team's possessions the player used while on the court. \cr
#'       E_PACE \tab character \tab Estimated team possessions per game with the player on the court. \cr
#'       PACE \tab character \tab Possessions per 48 minutes. \cr
#'       PACE_PER40 \tab character \tab Pace per40. \cr
#'       POSS \tab character \tab Possessions the player was on the court for. \cr
#'       PIE \tab character \tab Player Impact Estimate (0-1). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **TeamStats** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       E_OFF_RATING \tab character \tab Estimated offensive rating: points scored per 100 possessions. \cr
#'       OFF_RATING \tab character \tab Offensive rating (points produced per 100 possessions). \cr
#'       E_DEF_RATING \tab character \tab Estimated defensive rating: points allowed per 100 possessions. \cr
#'       DEF_RATING \tab character \tab Defensive rating (points allowed per 100 possessions). \cr
#'       E_NET_RATING \tab character \tab Estimated net rating: offensive rating minus defensive rating. \cr
#'       NET_RATING \tab character \tab Net rating (off rating - def rating). \cr
#'       AST_PCT \tab character \tab Assist percentage (0-1). \cr
#'       AST_TOV \tab character \tab Assists per turnover. \cr
#'       AST_RATIO \tab character \tab Assist ratio (assists per 100 possessions used). \cr
#'       OREB_PCT \tab character \tab Offensive rebound percentage (0-1). \cr
#'       DREB_PCT \tab character \tab Defensive rebound percentage (0-1). \cr
#'       REB_PCT \tab character \tab Total rebound percentage (0-1). \cr
#'       E_TM_TOV_PCT \tab character \tab Estimated turnovers as a share of possessions. \cr
#'       TM_TOV_PCT \tab character \tab Turnovers as a share of possessions. \cr
#'       EFG_PCT \tab character \tab Effective field goal percentage (0-1). \cr
#'       TS_PCT \tab character \tab True shooting percentage (0-1). \cr
#'       USG_PCT \tab character \tab Usage percentage (0-1). \cr
#'       E_USG_PCT \tab character \tab Estimated usage percentage, as the API reports it for the team. \cr
#'       E_PACE \tab character \tab Estimated pace: possessions per game. \cr
#'       PACE \tab character \tab Possessions per 48 minutes. \cr
#'       PACE_PER40 \tab character \tab Pace per40. \cr
#'       POSS \tab character \tab Number of possessions. \cr
#'       PIE \tab character \tab Player Impact Estimate (0-1). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Boxscore Functions
#' @details 
#' ```r
#'   wnba_boxscoreadvancedv2(game_id = "1022200034")
#' ```
wnba_boxscoreadvancedv2 <- function(
    game_id,
    start_period = 0,
    end_period = 14,
    start_range = 0,
    end_range = 0,
    range_type = 0,
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "boxscoreadvancedv2"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    EndPeriod = end_period,
    EndRange = end_range,
    GameID = pad_id(game_id),
    RangeType = range_type,
    StartPeriod = start_period,
    StartRange = start_range
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_boxscoreadvancedv2", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no advanced boxscore v2 data for {game_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' @title
#' **Get WNBA Stats API Boxscore Four Factors V2**
#' @rdname wnba_boxscoretraditionalv2
#' @author Saiem Gilani
#' @param game_id Game ID
#' @param start_period start_period
#' @param end_period end_period
#' @param start_range start_range
#' @param end_range end_range
#' @param range_type range_type
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: sqlPlayersFourFactors, sqlTeamFourFactors
#' 
#'    **sqlPlayersFourFactors** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       START_POSITION \tab character \tab Starting position: "G", "F" or "C"; blank for a player who did not start. \cr
#'       COMMENT \tab character \tab Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       EFG_PCT \tab character \tab Effective field goal percentage (0-1). \cr
#'       FTA_RATE \tab character \tab Free throw attempt rate (FTA / FGA). \cr
#'       TM_TOV_PCT \tab character \tab Team's turnovers as a share of possessions with the player on the court. \cr
#'       OREB_PCT \tab character \tab Offensive rebound percentage (0-1). \cr
#'       OPP_EFG_PCT \tab character \tab Opponents' effective field goal percentage with the player on the court (0-1). \cr
#'       OPP_FTA_RATE \tab character \tab Opponents' free throw attempts per field goal attempt with the player on the court. \cr
#'       OPP_TOV_PCT \tab character \tab Opponents' turnovers as a share of their possessions with the player on the court (0-1). \cr
#'       OPP_OREB_PCT \tab character \tab Opponents' offensive rebound percentage with the player on the court (0-1). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **sqlTeamsFourFactors** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       EFG_PCT \tab character \tab Effective field goal percentage (0-1). \cr
#'       FTA_RATE \tab character \tab Free throw attempt rate (FTA / FGA). \cr
#'       TM_TOV_PCT \tab character \tab Turnovers as a share of possessions. \cr
#'       OREB_PCT \tab character \tab Offensive rebound percentage (0-1). \cr
#'       OPP_EFG_PCT \tab character \tab Opponents' effective field goal percentage (0-1). \cr
#'       OPP_FTA_RATE \tab character \tab Opponents' free throw attempts per field goal attempt. \cr
#'       OPP_TOV_PCT \tab character \tab Opponents' turnovers as a share of their possessions (0-1). \cr
#'       OPP_OREB_PCT \tab character \tab Opponents' offensive rebound percentage (0-1). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Boxscore Functions
#' @details 
#' ```r
#'   wnba_boxscorefourfactorsv2(game_id = "1022200034")
#' ```
wnba_boxscorefourfactorsv2 <- function(
    game_id,
    start_period = 0,
    end_period = 14,
    start_range = 0,
    end_range = 0,
    range_type = 0,
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "boxscorefourfactorsv2"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    EndPeriod = end_period,
    EndRange = end_range,
    GameID = pad_id(game_id),
    RangeType = range_type,
    StartPeriod = start_period,
    StartRange = start_range
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_boxscorefourfactorsv2", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no four factors boxscore v2 data for {game_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' @title
#' **Get WNBA Stats API Boxscore Misc V2**
#' @rdname wnba_boxscoretraditionalv2
#' @author Saiem Gilani
#' @param game_id Game ID
#' @param start_period start_period
#' @param end_period end_period
#' @param start_range start_range
#' @param end_range end_range
#' @param range_type range_type
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: sqlPlayersMisc, sqlTeamsMisc
#' 
#'    **sqlPlayersMisc** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       START_POSITION \tab character \tab Starting position: "G", "F" or "C"; blank for a player who did not start. \cr
#'       COMMENT \tab character \tab Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       PTS_OFF_TOV \tab character \tab Points scored off opponent turnovers. \cr
#'       PTS_2ND_CHANCE \tab character \tab Second-chance points. \cr
#'       PTS_FB \tab character \tab Fast-break points. \cr
#'       PTS_PAINT \tab character \tab Points scored in the paint. \cr
#'       OPP_PTS_OFF_TOV \tab character \tab Points opponents scored off turnovers with the player on the court. \cr
#'       OPP_PTS_2ND_CHANCE \tab character \tab Second-chance points scored by opponents with the player on the court. \cr
#'       OPP_PTS_FB \tab character \tab Fast-break points scored by opponents with the player on the court. \cr
#'       OPP_PTS_PAINT \tab character \tab Points opponents scored in the paint with the player on the court. \cr
#'       BLK \tab character \tab Blocks. \cr
#'       BLKA \tab character \tab Shots by the player that opponents blocked. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PFD \tab character \tab Personal fouls drawn. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **sqlTeamsMisc** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       PTS_OFF_TOV \tab character \tab Points scored off opponent turnovers. \cr
#'       PTS_2ND_CHANCE \tab character \tab Second-chance points. \cr
#'       PTS_FB \tab character \tab Fast-break points. \cr
#'       PTS_PAINT \tab character \tab Points scored in the paint. \cr
#'       OPP_PTS_OFF_TOV \tab character \tab Points opponents scored off turnovers. \cr
#'       OPP_PTS_2ND_CHANCE \tab character \tab Second-chance points scored by opponents. \cr
#'       OPP_PTS_FB \tab character \tab Fast-break points scored by opponents. \cr
#'       OPP_PTS_PAINT \tab character \tab Points opponents scored in the paint. \cr
#'       BLK \tab character \tab Blocks. \cr
#'       BLKA \tab character \tab Shots by the team that opponents blocked. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PFD \tab character \tab Personal fouls drawn. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Boxscore Functions
#' @details 
#' ```r
#'   wnba_boxscoremiscv2(game_id = "1022200034")
#' ```
wnba_boxscoremiscv2 <- function(
    game_id,
    start_period = 0,
    end_period = 14,
    start_range = 0,
    end_range = 0,
    range_type = 0,
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "boxscoremiscv2"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    EndPeriod = end_period,
    EndRange = end_range,
    GameID = pad_id(game_id),
    RangeType = range_type,
    StartPeriod = start_period,
    StartRange = start_range
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_boxscoremiscv2", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no miscellaneous boxscore v2 data for {game_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' @title
#' **Get WNBA Stats API Boxscore Scoring V2**
#' @rdname wnba_boxscoretraditionalv2
#' @author Saiem Gilani
#' @param game_id Game ID
#' @param start_period start_period
#' @param end_period end_period
#' @param start_range start_range
#' @param end_range end_range
#' @param range_type range_type
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: sqlPlayersScoring, sqlTeamsScoring
#' 
#'    **sqlPlayersScoring** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       START_POSITION \tab character \tab Starting position: "G", "F" or "C"; blank for a player who did not start. \cr
#'       COMMENT \tab character \tab Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       PCT_FGA_2PT \tab character \tab Share of field goal attempts that were two-pointers (0-1). \cr
#'       PCT_FGA_3PT \tab character \tab Share of field goal attempts that were three-pointers (0-1). \cr
#'       PCT_PTS_2PT \tab character \tab Share of points scored on two-pointers (0-1). \cr
#'       PCT_PTS_2PT_MR \tab character \tab Share of points scored on mid-range two-pointers (0-1). \cr
#'       PCT_PTS_3PT \tab character \tab Share of points scored on three-pointers (0-1). \cr
#'       PCT_PTS_FB \tab character \tab Share of points scored on fast breaks (0-1). \cr
#'       PCT_PTS_FT \tab character \tab Share of points scored on free throws (0-1). \cr
#'       PCT_PTS_OFF_TOV \tab character \tab Share of points scored off turnovers (0-1). \cr
#'       PCT_PTS_PAINT \tab character \tab Share of points scored in the paint (0-1). \cr
#'       PCT_AST_2PM \tab character \tab Share of made two-point field goals that were assisted (0-1). \cr
#'       PCT_UAST_2PM \tab character \tab Share of made two-point field goals that were unassisted (0-1). \cr
#'       PCT_AST_3PM \tab character \tab Share of made three-point field goals that were assisted (0-1). \cr
#'       PCT_UAST_3PM \tab character \tab Share of made three-point field goals that were unassisted (0-1). \cr
#'       PCT_AST_FGM \tab character \tab Share of made field goals that were assisted (0-1). \cr
#'       PCT_UAST_FGM \tab character \tab Share of made field goals that were unassisted (0-1). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **sqlTeamsScoring** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       PCT_FGA_2PT \tab character \tab Share of field goal attempts that were two-pointers (0-1). \cr
#'       PCT_FGA_3PT \tab character \tab Share of field goal attempts that were three-pointers (0-1). \cr
#'       PCT_PTS_2PT \tab character \tab Share of points scored on two-pointers (0-1). \cr
#'       PCT_PTS_2PT_MR \tab character \tab Share of points scored on mid-range two-pointers (0-1). \cr
#'       PCT_PTS_3PT \tab character \tab Share of points scored on three-pointers (0-1). \cr
#'       PCT_PTS_FB \tab character \tab Share of points scored on fast breaks (0-1). \cr
#'       PCT_PTS_FT \tab character \tab Share of points scored on free throws (0-1). \cr
#'       PCT_PTS_OFF_TOV \tab character \tab Share of points scored off turnovers (0-1). \cr
#'       PCT_PTS_PAINT \tab character \tab Share of points scored in the paint (0-1). \cr
#'       PCT_AST_2PM \tab character \tab Share of made two-point field goals that were assisted (0-1). \cr
#'       PCT_UAST_2PM \tab character \tab Share of made two-point field goals that were unassisted (0-1). \cr
#'       PCT_AST_3PM \tab character \tab Share of made three-point field goals that were assisted (0-1). \cr
#'       PCT_UAST_3PM \tab character \tab Share of made three-point field goals that were unassisted (0-1). \cr
#'       PCT_AST_FGM \tab character \tab Share of made field goals that were assisted (0-1). \cr
#'       PCT_UAST_FGM \tab character \tab Share of made field goals that were unassisted (0-1). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Boxscore Functions
#' @details 
#' ```r
#'   wnba_boxscorescoringv2(game_id = "1022200034")
#' ```
wnba_boxscorescoringv2 <- function(
    game_id,
    start_period = 0,
    end_period = 14,
    start_range = 0,
    end_range = 0,
    range_type = 0,
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "boxscorescoringv2"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    EndPeriod = end_period,
    EndRange = end_range,
    GameID = pad_id(game_id),
    RangeType = range_type,
    StartPeriod = start_period,
    StartRange = start_range
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_boxscorescoringv2", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no scoring boxscore v2 data for {game_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' @title
#' **Get WNBA Stats API Boxscore Usage V2**
#' @rdname wnba_boxscoretraditionalv2
#' @author Saiem Gilani
#' @param game_id Game ID
#' @param start_period start_period
#' @param end_period end_period
#' @param start_range start_range
#' @param end_range end_range
#' @param range_type range_type
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: sqlPlayersUsage, sqlTeamsUsage
#' 
#'    **sqlPlayersUsage** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       START_POSITION \tab character \tab Starting position: "G", "F" or "C"; blank for a player who did not start. \cr
#'       COMMENT \tab character \tab Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       USG_PCT \tab character \tab Usage percentage (0-1). \cr
#'       PCT_FGM \tab character \tab Player's share of the team's field goals made while on the court (0-1). \cr
#'       PCT_FGA \tab character \tab Player's share of the team's field goal attempts while on the court (0-1). \cr
#'       PCT_FG3M \tab character \tab Player's share of the team's three-point field goals made while on the court (0-1). \cr
#'       PCT_FG3A \tab character \tab Player's share of the team's three-point field goal attempts while on the court (0-1). \cr
#'       PCT_FTM \tab character \tab Player's share of the team's free throws made while on the court (0-1). \cr
#'       PCT_FTA \tab character \tab Player's share of the team's free throw attempts while on the court (0-1). \cr
#'       PCT_OREB \tab character \tab Player's share of the team's offensive rebounds while on the court (0-1). \cr
#'       PCT_DREB \tab character \tab Player's share of the team's defensive rebounds while on the court (0-1). \cr
#'       PCT_REB \tab character \tab Player's share of the team's rebounds while on the court (0-1). \cr
#'       PCT_AST \tab character \tab Player's share of the team's assists while on the court (0-1). \cr
#'       PCT_TOV \tab character \tab Player's share of the team's turnovers while on the court (0-1). \cr
#'       PCT_STL \tab character \tab Player's share of the team's steals while on the court (0-1). \cr
#'       PCT_BLK \tab character \tab Player's share of the team's blocks while on the court (0-1). \cr
#'       PCT_BLKA \tab character \tab Player's share of the team's own shots blocked by opponents while on the court (0-1). \cr
#'       PCT_PF \tab character \tab Player's share of the team's personal fouls while on the court (0-1). \cr
#'       PCT_PFD \tab character \tab Player's share of the team's personal fouls drawn while on the court (0-1). \cr
#'       PCT_PTS \tab character \tab Player's share of the team's points while on the court (0-1). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **sqlTeamsUsage** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       USG_PCT \tab character \tab Usage percentage (0-1). \cr
#'       PCT_FGM \tab character \tab Share of the team's field goals made (0-1). \cr
#'       PCT_FGA \tab character \tab Share of the team's field goal attempts (0-1). \cr
#'       PCT_FG3M \tab character \tab Share of the team's three-point field goals made (0-1). \cr
#'       PCT_FG3A \tab character \tab Share of the team's three-point field goal attempts (0-1). \cr
#'       PCT_FTM \tab character \tab Share of the team's free throws made (0-1). \cr
#'       PCT_FTA \tab character \tab Share of the team's free throw attempts (0-1). \cr
#'       PCT_OREB \tab character \tab Share of the team's offensive rebounds (0-1). \cr
#'       PCT_DREB \tab character \tab Share of the team's defensive rebounds (0-1). \cr
#'       PCT_REB \tab character \tab Share of the team's rebounds (0-1). \cr
#'       PCT_AST \tab character \tab Share of the team's assists (0-1). \cr
#'       PCT_TOV \tab character \tab Share of the team's turnovers (0-1). \cr
#'       PCT_STL \tab character \tab Share of the team's steals (0-1). \cr
#'       PCT_BLK \tab character \tab Share of the team's blocks (0-1). \cr
#'       PCT_BLKA \tab character \tab Share of the team's own shots blocked by opponents (0-1). \cr
#'       PCT_PF \tab character \tab Share of the team's personal fouls (0-1). \cr
#'       PCT_PFD \tab character \tab Share of the team's personal fouls drawn (0-1). \cr
#'       PCT_PTS \tab character \tab Share of the team's points (0-1). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Boxscore Functions
#' @details 
#' ```r
#'   wnba_boxscoreusagev2(game_id = "1022200034")
#' ```
wnba_boxscoreusagev2 <- function(
    game_id,
    start_period = 0,
    end_period = 14,
    start_range = 0,
    end_range = 0,
    range_type = 0,
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "boxscoreusagev2"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    EndPeriod = end_period,
    EndRange = end_range,
    GameID = pad_id(game_id),
    RangeType = range_type,
    StartPeriod = start_period,
    StartRange = start_range
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_boxscoreusagev2", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no usage boxscore v2 data for {game_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' @title
#' **Get WNBA Stats API Boxscore Summary V2**
#' @rdname wnba_boxscoreplayertrackv2
#' @author Saiem Gilani
#' @param game_id Game ID
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: AvailableVideo, GameInfo, GameSummary, 
#'  InactivePlayers, LastMeeting, LineScore, Officials, OtherStats, SeasonSeries
#' 
#'    **GameSummary** 
#'    
#'    
#'    Columns as documented in the shared [wnba_boxscoresummaryv2_game_summary_schema] table.
#'    
#'    **OtherStats** 
#'    
#'    
#'    |col_name          |types     |description                                                           |
#'    |:-----------------|:---------|:---------------------------------------------------------------------|
#'    |LEAGUE_ID         |character |League identifier ('10' = WNBA).                                      |
#'    |TEAM_ID           |character |Unique team identifier.                                               |
#'    |TEAM_ABBREVIATION |character |Short team abbreviation (e.g. 'LAS').                                 |
#'    |TEAM_CITY         |character |Team city or region (e.g. 'Las Vegas').                               |
#'    |PTS_PAINT         |character |Points scored in the paint.                                           |
#'    |PTS_2ND_CHANCE    |character |Second-chance points.                                                 |
#'    |PTS_FB            |character |Fast-break points.                                                    |
#'    |LARGEST_LEAD      |character |Largest lead during the game.                                         |
#'    |LEAD_CHANGES      |character |Lead changes.                                                         |
#'    |TIMES_TIED        |character |Times tied.                                                           |
#'    |TEAM_TURNOVERS    |character |Team turnovers (turnovers credited to the team rather than a player). |
#'    |TOTAL_TURNOVERS   |character |Total turnovers (player + team).                                      |
#'    |TEAM_REBOUNDS     |character |Team rebounds (rebounds credited to the team rather than a player).   |
#'    |PTS_OFF_TO        |character |Points scored off turnovers.                                          |
#'    
#'    **Officials** 
#'    
#'    
#'    |col_name    |types     |description                           |
#'    |:-----------|:---------|:-------------------------------------|
#'    |OFFICIAL_ID |character |Unique official / referee identifier. |
#'    |FIRST_NAME  |character |Player's first name.                  |
#'    |LAST_NAME   |character |Player's last name.                   |
#'    |JERSEY_NUM  |character |Jersey number worn by the player.     |
#'    
#'    **InactivePlayers** 
#'    
#'    
#'    |col_name          |types     |description                                     |
#'    |:-----------------|:---------|:-----------------------------------------------|
#'    |PLAYER_ID         |character |Unique player identifier.                       |
#'    |FIRST_NAME        |character |Player's first name.                            |
#'    |LAST_NAME         |character |Player's last name.                             |
#'    |JERSEY_NUM        |character |Jersey number worn by the player.               |
#'    |TEAM_ID           |character |Unique team identifier.                         |
#'    |TEAM_CITY         |character |Team city or region (e.g. 'Las Vegas').         |
#'    |TEAM_NAME         |character |Full team display name (e.g. 'Las Vegas Aces'). |
#'    |TEAM_ABBREVIATION |character |Short team abbreviation (e.g. 'LAS').           |
#'    
#'    **GameInfo** 
#'    
#'    
#'    |col_name   |types     |description             |
#'    |:----------|:---------|:-----------------------|
#'    |GAME_DATE  |character |Game date (YYYY-MM-DD). |
#'    |ATTENDANCE |character |Reported attendance.    |
#'    |GAME_TIME  |character |Game start time.        |
#'    
#'    **LineScore** 
#'    
#'    
#'    |col_name          |types     |description                           |
#'    |:-----------------|:---------|:-------------------------------------|
#'    |GAME_DATE_EST     |character |Game date est.                        |
#'    |GAME_SEQUENCE     |character |Game sequence.                        |
#'    |GAME_ID           |character |Unique game identifier.               |
#'    |TEAM_ID           |character |Unique team identifier.               |
#'    |TEAM_ABBREVIATION |character |Short team abbreviation (e.g. 'LAS'). |
#'    |TEAM_CITY_NAME    |character |Team city name.                       |
#'    |TEAM_NICKNAME     |character |Team nickname.                        |
#'    |TEAM_WINS_LOSSES  |character |Team wins losses.                     |
#'    |PTS_QTR1          |character |Pts qtr1.                             |
#'    |PTS_QTR2          |character |Pts qtr2.                             |
#'    |PTS_QTR3          |character |Pts qtr3.                             |
#'    |PTS_QTR4          |character |Pts qtr4.                             |
#'    |PTS_OT1           |character |Points scored in overtime 1.          |
#'    |PTS_OT2           |character |Points scored in overtime 2.          |
#'    |PTS_OT3           |character |Points scored in overtime 3.          |
#'    |PTS_OT4           |character |Points scored in overtime 4.          |
#'    |PTS_OT5           |character |Points scored in overtime 5.          |
#'    |PTS_OT6           |character |Points scored in overtime 6.          |
#'    |PTS_OT7           |character |Points scored in overtime 7.          |
#'    |PTS_OT8           |character |Points scored in overtime 8.          |
#'    |PTS_OT9           |character |Points scored in overtime 9.          |
#'    |PTS_OT10          |character |Points scored in overtime 10.         |
#'    |PTS               |character |Points scored.                        |
#'    
#'    **LastMeeting** 
#'    
#'    
#'    Columns as documented in the shared [wnba_boxscoresummaryv2_last_meeting_schema] table.
#'    
#'    **SeasonSeries** 
#'    
#'    
#'    Columns as documented in the shared [wnba_boxscoresummaryv2_season_series_schema] table.
#'    
#'    **AvailableVideo** 
#'    
#'    
#'    |col_name             |types     |description                                                                 |
#'    |:--------------------|:---------|:---------------------------------------------------------------------------|
#'    |GAME_ID              |character |Unique game identifier.                                                     |
#'    |VIDEO_AVAILABLE_FLAG |character |Video available flag.                                                       |
#'    |PT_AVAILABLE         |character |1 when player tracking data is available for the game, otherwise 0.         |
#'    |PT_XYZ_AVAILABLE     |character |1 when player tracking coordinates are available for the game, otherwise 0. |
#'    |WH_STATUS            |character |Wh status.                                                                  |
#'    |HUSTLE_STATUS        |character |1 when hustle stats are available for the game, otherwise 0.                |
#'    |HISTORICAL_STATUS    |character |Historical availability flag for the game (0 or 1), as the API returns it.  |
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Boxscore Functions
#' @details 
#' ```r
#'   wnba_boxscoresummaryv2(game_id = "1022200034")
#' ```
wnba_boxscoresummaryv2 <- function(
    game_id,
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "boxscoresummaryv2"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    GameID = pad_id(game_id)
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_boxscoresummaryv2", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no summary boxscore v2 data for {game_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Boxscore Player Tracking V2**
#' @name wnba_boxscoreplayertrackv2
NULL
#' @title
#' **Get WNBA Stats API Boxscore Player Tracking V2**
#' @rdname wnba_boxscoreplayertrackv2
#' @author Saiem Gilani
#' @param game_id Game ID
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: PlayerStats, TeamStats
#' 
#'    **PlayerStats** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       START_POSITION \tab character \tab Starting position: "G", "F" or "C"; blank for a player who did not start. \cr
#'       COMMENT \tab character \tab Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       SPD \tab character \tab Average speed on the court, in miles per hour. \cr
#'       DIST \tab character \tab Distance covered, in miles. \cr
#'       ORBC \tab character \tab Offensive rebound chances. \cr
#'       DRBC \tab character \tab Defensive rebound chances. \cr
#'       RBC \tab character \tab Rebound chances, offensive and defensive. \cr
#'       TCHS \tab character \tab Touches (times in possession of the ball). \cr
#'       SAST \tab character \tab Secondary assists. \cr
#'       FTAST \tab character \tab Free throw assists. \cr
#'       PASS \tab character \tab Passes made. \cr
#'       AST \tab character \tab Assists. \cr
#'       CFGM \tab character \tab Contested field goals made. \cr
#'       CFGA \tab character \tab Contested field goal attempts. \cr
#'       CFG_PCT \tab character \tab Field goal percentage on contested shots (0-1). \cr
#'       UFGM \tab character \tab Uncontested field goals made. \cr
#'       UFGA \tab character \tab Uncontested field goal attempts. \cr
#'       UFG_PCT \tab character \tab Field goal percentage on uncontested shots (0-1). \cr
#'       FG_PCT \tab character \tab Field goal percentage (0-1). \cr
#'       DFGM \tab character \tab Opponent field goals made at the rim while defended by the player. \cr
#'       DFGA \tab character \tab Opponent field goal attempts at the rim while defended by the player. \cr
#'       DFG_PCT \tab character \tab Opponent field goal percentage at the rim while defended by the player (0-1). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **TeamStats** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       DIST \tab character \tab Distance covered, in miles. \cr
#'       ORBC \tab character \tab Offensive rebound chances. \cr
#'       DRBC \tab character \tab Defensive rebound chances. \cr
#'       RBC \tab character \tab Rebound chances, offensive and defensive. \cr
#'       TCHS \tab character \tab Touches (times in possession of the ball). \cr
#'       SAST \tab character \tab Secondary assists. \cr
#'       FTAST \tab character \tab Free throw assists. \cr
#'       PASS \tab character \tab Passes made. \cr
#'       AST \tab character \tab Assists. \cr
#'       CFGM \tab character \tab Contested field goals made. \cr
#'       CFGA \tab character \tab Contested field goal attempts. \cr
#'       CFG_PCT \tab character \tab Field goal percentage on contested shots (0-1). \cr
#'       UFGM \tab character \tab Uncontested field goals made. \cr
#'       UFGA \tab character \tab Uncontested field goal attempts. \cr
#'       UFG_PCT \tab character \tab Field goal percentage on uncontested shots (0-1). \cr
#'       FG_PCT \tab character \tab Field goal percentage (0-1). \cr
#'       DFGM \tab character \tab Opponent field goals made at the rim while defended by the team. \cr
#'       DFGA \tab character \tab Opponent field goal attempts at the rim while defended by the team. \cr
#'       DFG_PCT \tab character \tab Opponent field goal percentage at the rim while defended by the team (0-1). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Boxscore Functions
#' @family WNBA Player Tracking Functions
#' @details 
#' ```r
#'   wnba_boxscoreplayertrackv2(game_id = "1022200034")
#' ```
wnba_boxscoreplayertrackv2 <- function(
  game_id,
  ...){
  .args <- mget(setdiff(names(formals()), "..."))

  lifecycle::deprecate_stop(
    when = "3.0.0",
    what = "wnba_boxscoreplayertrackv2()",
    with = "wnba_boxscoreplayertrackv3()"
  )

  version <- "boxscoreplayertrackv2"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    GameID = pad_id(game_id)
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_boxscoreplayertrackv2", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no  player tracking boxscore v2 data for {game_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}



#' @title
#' **Get WNBA Stats API Hustle Stats Boxscore**
#' @description
#' **Get WNBA Stats API Boxscore Summary V2 and Boxscore Player Tracking V2**
#'
#' `wnba_hustlestatsboxscore()` is defunct since wehoop 3.0.0: the
#' WNBA Stats endpoint no longer returns data, so it raises an error.
#' It stays exported for now and will be removed in a future release
#' (no earlier than 3.2.0).
#' @rdname wnba_boxscoreplayertrackv2
#' @author Saiem Gilani
#' @param game_id Game ID
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: HustleStatsAvailable, PlayerStats, TeamStats
#' 
#'    **HustleStatsAvailable** 
#'    
#'    
#'    |col_name      |types     |description                                                  |
#'    |:-------------|:---------|:------------------------------------------------------------|
#'    |GAME_ID       |character |Unique game identifier.                                      |
#'    |HUSTLE_STATUS |character |1 when hustle stats are available for the game, otherwise 0. |
#'    
#'    **PlayerStats** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       START_POSITION \tab character \tab Starting position: "G", "F" or "C"; blank for a player who did not start. \cr
#'       COMMENT \tab character \tab Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). \cr
#'       MINUTES \tab character \tab Minutes played, formatted MM:SS (V3 PT-duration parsed) or decimal minutes (V2). \cr
#'       PTS \tab character \tab Points scored. \cr
#'       CONTESTED_SHOTS \tab character \tab Defensively contested shots. \cr
#'       CONTESTED_SHOTS_2PT \tab character \tab Contested two-point shots. \cr
#'       CONTESTED_SHOTS_3PT \tab character \tab Contested three-point shots. \cr
#'       DEFLECTIONS \tab character \tab Defensive deflections. \cr
#'       CHARGES_DRAWN \tab character \tab Charges drawn. \cr
#'       SCREEN_ASSISTS \tab character \tab Screen assists (resulting in a basket). \cr
#'       SCREEN_AST_PTS \tab character \tab Points teammates scored off screen assists. \cr
#'       OFF_LOOSE_BALLS_RECOVERED \tab character \tab Loose balls recovered on offense. \cr
#'       DEF_LOOSE_BALLS_RECOVERED \tab character \tab Loose balls recovered on defense. \cr
#'       LOOSE_BALLS_RECOVERED \tab character \tab Loose balls recovered. \cr
#'       OFF_BOXOUTS \tab character \tab Box-outs on offense. \cr
#'       DEF_BOXOUTS \tab character \tab Box-outs on defense. \cr
#'       BOX_OUT_PLAYER_TEAM_REBS \tab character \tab Box-outs by the player that ended in a rebound for the team. \cr
#'       BOX_OUT_PLAYER_REBS \tab character \tab Box-outs by the player that ended in a rebound for the player boxing out. \cr
#'       BOX_OUTS \tab character \tab Box-outs executed. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **TeamStats** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       MINUTES \tab character \tab Minutes played, formatted MM:SS (V3 PT-duration parsed) or decimal minutes (V2). \cr
#'       PTS \tab character \tab Points scored. \cr
#'       CONTESTED_SHOTS \tab character \tab Defensively contested shots. \cr
#'       CONTESTED_SHOTS_2PT \tab character \tab Contested two-point shots. \cr
#'       CONTESTED_SHOTS_3PT \tab character \tab Contested three-point shots. \cr
#'       DEFLECTIONS \tab character \tab Defensive deflections. \cr
#'       CHARGES_DRAWN \tab character \tab Charges drawn. \cr
#'       SCREEN_ASSISTS \tab character \tab Screen assists (resulting in a basket). \cr
#'       SCREEN_AST_PTS \tab character \tab Points teammates scored off screen assists. \cr
#'       OFF_LOOSE_BALLS_RECOVERED \tab character \tab Loose balls recovered on offense. \cr
#'       DEF_LOOSE_BALLS_RECOVERED \tab character \tab Loose balls recovered on defense. \cr
#'       LOOSE_BALLS_RECOVERED \tab character \tab Loose balls recovered. \cr
#'       OFF_BOXOUTS \tab character \tab Box-outs on offense. \cr
#'       DEF_BOXOUTS \tab character \tab Box-outs on defense. \cr
#'       BOX_OUT_PLAYER_TEAM_REBS \tab character \tab Box-outs by the team that ended in a rebound for the team. \cr
#'       BOX_OUT_PLAYER_REBS \tab character \tab Box-outs by the team that ended in a rebound for the player boxing out. \cr
#'       BOX_OUTS \tab character \tab Box-outs executed. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @keywords internal
#' @export
#' @family WNBA Boxscore Functions
#' @family WNBA Hustle Functions
#' @details
#' ```r
#'   wnba_hustlestatsboxscore(game_id = "1022200034")
#' ```
wnba_hustlestatsboxscore <- function(
    game_id,
    ...){

  .args <- .capture_args()

  lifecycle::deprecate_stop(
    when = "3.0.0",
    what = "wnba_hustlestatsboxscore()",
    details = "The `hustlestatsboxscore` endpoint no longer returns data. It will be removed in a future release (no earlier than 3.2.0)."
  )
}

