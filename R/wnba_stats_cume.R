#' **Get WNBA Stats API Cumulative Player Stats**
#' @name wnba_cumestatsplayer
NULL
#' @title
#' **Get WNBA Stats API Cumulative Player Stats**
#' @rdname wnba_cumestatsplayer
#' @author Saiem Gilani
#' @param game_ids game_ids
#' @param league_id league_id
#' @param player_id player_id
#' @param season season
#' @param season_type season_type
#' @param team_id team_id
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: GameByGameStats, TotalPlayerStats
#'
#'    **GameByGameStats**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       DATE_EST \tab character \tab Date of the game (Eastern time). \cr
#'       VISITOR_TEAM \tab character \tab Nickname of the visiting team. \cr
#'       HOME_TEAM \tab character \tab Nickname of the home team. \cr
#'       GP \tab character \tab Games played. \cr
#'       GS \tab character \tab Games started. \cr
#'       ACTUAL_MINUTES \tab character \tab Whole minutes played. \cr
#'       ACTUAL_SECONDS \tab character \tab Seconds played beyond the whole minutes in `ACTUAL_MINUTES`. \cr
#'       FG \tab character \tab Field goals made. \cr
#'       FGA \tab character \tab Field goal attempts. \cr
#'       FG_PCT \tab character \tab Field goal percentage (0-1). \cr
#'       FG3 \tab character \tab Three-point field goals made. \cr
#'       FG3A \tab character \tab Three-point field goal attempts. \cr
#'       FG3_PCT \tab character \tab Three-point field goal percentage (0-1). \cr
#'       FT \tab character \tab Free throws made. \cr
#'       FTA \tab character \tab Free throw attempts. \cr
#'       FT_PCT \tab character \tab Free throw percentage (0-1). \cr
#'       OFF_REB \tab character \tab Offensive rebounds. \cr
#'       DEF_REB \tab character \tab Defensive rebounds. \cr
#'       TOT_REB \tab character \tab Total rebounds. \cr
#'       AVG_TOT_REB \tab character \tab Average rebounds per game over the games requested. \cr
#'       AST \tab character \tab Assists. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       DQ \tab character \tab Disqualifications (fouling out). \cr
#'       STL \tab character \tab Steals. \cr
#'       TURNOVERS \tab character \tab Total turnovers. \cr
#'       BLK \tab character \tab Blocks. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       AVG_PTS \tab character \tab Average points per game over the games requested. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **TotalPlayerStats**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       DISPLAY_FI_LAST \tab character \tab First initial and last name, such as "A. Thomas". \cr
#'       PERSON_ID \tab character \tab Unique player identifier (V3 endpoints). \cr
#'       JERSEY_NUM \tab character \tab Jersey number worn by the player. \cr
#'       GP \tab character \tab Games played. \cr
#'       GS \tab character \tab Games started. \cr
#'       ACTUAL_MINUTES \tab character \tab Whole minutes played. \cr
#'       ACTUAL_SECONDS \tab character \tab Seconds played beyond the whole minutes in `ACTUAL_MINUTES`. \cr
#'       FG \tab character \tab Field goals made. \cr
#'       FGA \tab character \tab Field goal attempts. \cr
#'       FG_PCT \tab character \tab Field goal percentage (0-1). \cr
#'       FG3 \tab character \tab Three-point field goals made. \cr
#'       FG3A \tab character \tab Three-point field goal attempts. \cr
#'       FG3_PCT \tab character \tab Three-point field goal percentage (0-1). \cr
#'       FT \tab character \tab Free throws made. \cr
#'       FTA \tab character \tab Free throw attempts. \cr
#'       FT_PCT \tab character \tab Free throw percentage (0-1). \cr
#'       OFF_REB \tab character \tab Offensive rebounds. \cr
#'       DEF_REB \tab character \tab Defensive rebounds. \cr
#'       TOT_REB \tab character \tab Total rebounds. \cr
#'       AST \tab character \tab Assists. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       DQ \tab character \tab Disqualifications (fouling out). \cr
#'       STL \tab character \tab Steals. \cr
#'       TURNOVERS \tab character \tab Total turnovers. \cr
#'       BLK \tab character \tab Blocks. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       MAX_ACTUAL_MINUTES \tab character \tab Most whole minutes played in one of the games. \cr
#'       MAX_ACTUAL_SECONDS \tab character \tab Seconds beyond the whole minutes in `MAX_ACTUAL_MINUTES`. \cr
#'       MAX_REB \tab character \tab Most rebounds in one of the games. \cr
#'       MAX_AST \tab character \tab Most assists in one of the games. \cr
#'       MAX_STL \tab character \tab Most steals in one of the games. \cr
#'       MAX_TURNOVERS \tab character \tab Most turnovers in one of the games. \cr
#'       MAX_BLK \tab character \tab Most blocks in one of the games. \cr
#'       MAX_PTS \tab character \tab Most points in one of the games. \cr
#'       AVG_ACTUAL_MINUTES \tab character \tab Whole minutes of the average playing time per game. \cr
#'       AVG_ACTUAL_SECONDS \tab character \tab Seconds of the average playing time beyond `AVG_ACTUAL_MINUTES`. \cr
#'       AVG_TOT_REB \tab character \tab Average rebounds per game over the games requested. \cr
#'       AVG_AST \tab character \tab Average assists per game over the games requested. \cr
#'       AVG_STL \tab character \tab Average steals per game over the games requested. \cr
#'       AVG_TURNOVERS \tab character \tab The average turnovers committed per game. \cr
#'       AVG_BLK \tab character \tab Average blocks per game over the games requested. \cr
#'       AVG_PTS \tab character \tab Average points per game over the games requested. \cr
#'       PER_MIN_TOT_REB \tab character \tab Rebounds per 40 minutes played. \cr
#'       PER_MIN_AST \tab character \tab Assists per 40 minutes played. \cr
#'       PER_MIN_STL \tab character \tab Steals per 40 minutes played. \cr
#'       PER_MIN_TURNOVERS \tab character \tab Turnovers per 40 minutes played. \cr
#'       PER_MIN_BLK \tab character \tab Blocks per 40 minutes played. \cr
#'       PER_MIN_PTS \tab character \tab Points per 40 minutes played. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Cume Functions
#' @details
#' ```r
#'   wnba_cumestatsplayer(game_ids = "1022200018", player_id = "204319", season = "2021-22")
#' ```

wnba_cumestatsplayer <- function(
  game_ids = '1022200018',
  league_id = '10',
  player_id = '204319',
  season = '2021-22',
  season_type = 'Regular Season',
  team_id = '',
  ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  #intentional
  # season_type <- gsub(' ','+',season_type)
  version <- "cumestatsplayer"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    GameIDs = game_ids,
    LeagueID = league_id,
    PlayerID = player_id,
    Season = season,
    SeasonType = season_type,
    TeamID = team_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_cumestatsplayer", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no cumulative player stats data available for {player_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' **Get WNBA Stats API Cumulative Player Game Stats**
#' @name wnba_cumestatsplayergames
NULL
#' @title
#' **Get WNBA Stats API Cumulative Player Game Stats**
#' @rdname wnba_cumestatsplayergames
#' @author Saiem Gilani
#' @param league_id league_id
#' @param location location
#' @param outcome outcome
#' @param player_id player_id
#' @param season season
#' @param season_type season_type
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param vs_team_id vs_team_id
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: CumeStatsPlayerGames
#' 
#'    **CumeStatsPlayerGames** 
#'    
#'    
#'    |col_name |types     |description             |
#'    |:--------|:---------|:-----------------------|
#'    |MATCHUP  |character |Matchup.                |
#'    |GAME_ID  |character |Unique game identifier. |
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Cume Functions
#' @details
#' ```r
#'   wnba_cumestatsplayergames(player_id = "204319", season = "2021-22")
#' ```
wnba_cumestatsplayergames <- function(
  league_id = '10',
  location = '',
  outcome = '',
  player_id = '204319',
  season = '2021-22',
  season_type = 'Regular Season',
  vs_conference = '',
  vs_division = '',
  vs_team_id = '',
  ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  #intentional
  # season_type <- gsub(' ','+',season_type)
  version <- "cumestatsplayergames"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    Location = location,
    Outcome = outcome,
    PlayerID = player_id,
    Season = season,
    SeasonType = season_type,
    VsConference = vs_conference,
    VsDivision = vs_division,
    VsTeamID = vs_team_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_cumestatsplayergames", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no cumulative player game stats data available for {player_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' **Get WNBA Stats API Cumulative Team Stats**
#' @name wnba_cumestatsteam
NULL
#' @title
#' **Get WNBA Stats API Cumulative Team Stats**
#' @rdname wnba_cumestatsteam
#' @author Saiem Gilani
#' @param game_ids game_ids
#' @param league_id league_id
#' @param season season
#' @param season_type season_type
#' @param team_id team_id
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: GameByGameStats, TotalTeamStats
#' 
#'    **GameByGameStats** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       JERSEY_NUM \tab character \tab Jersey number worn by the player. \cr
#'       PLAYER \tab character \tab Player name. \cr
#'       PERSON_ID \tab character \tab Unique player identifier (V3 endpoints). \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       GP \tab character \tab Games played. \cr
#'       GS \tab character \tab Games started. \cr
#'       ACTUAL_MINUTES \tab character \tab Whole minutes played. \cr
#'       ACTUAL_SECONDS \tab character \tab Seconds played beyond the whole minutes in `ACTUAL_MINUTES`. \cr
#'       FG \tab character \tab Field goals made. \cr
#'       FGA \tab character \tab Field goal attempts. \cr
#'       FG_PCT \tab character \tab Field goal percentage (0-1). \cr
#'       FG3 \tab character \tab Three-point field goals made. \cr
#'       FG3A \tab character \tab Three-point field goal attempts. \cr
#'       FG3_PCT \tab character \tab Three-point field goal percentage (0-1). \cr
#'       FT \tab character \tab Free throws made. \cr
#'       FTA \tab character \tab Free throw attempts. \cr
#'       FT_PCT \tab character \tab Free throw percentage (0-1). \cr
#'       OFF_REB \tab character \tab Offensive rebounds. \cr
#'       DEF_REB \tab character \tab Defensive rebounds. \cr
#'       TOT_REB \tab character \tab Total rebounds. \cr
#'       AST \tab character \tab Assists. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       DQ \tab character \tab Disqualifications (fouling out). \cr
#'       STL \tab character \tab Steals. \cr
#'       TURNOVERS \tab character \tab Total turnovers. \cr
#'       BLK \tab character \tab Blocks. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       MAX_ACTUAL_MINUTES \tab character \tab Most whole minutes played in one of the games. \cr
#'       MAX_ACTUAL_SECONDS \tab character \tab Seconds beyond the whole minutes in `MAX_ACTUAL_MINUTES`. \cr
#'       MAX_REB \tab character \tab Most rebounds in one of the games. \cr
#'       MAX_AST \tab character \tab Most assists in one of the games. \cr
#'       MAX_STL \tab character \tab Most steals in one of the games. \cr
#'       MAX_TURNOVERS \tab character \tab Most turnovers in one of the games. \cr
#'       MAX_BLKP \tab character \tab Most blocks in one of the games. \cr
#'       MAX_PTS \tab character \tab Most points in one of the games. \cr
#'       AVG_ACTUAL_MINUTES \tab character \tab Whole minutes of the average playing time per game. \cr
#'       AVG_ACTUAL_SECONDS \tab character \tab Seconds of the average playing time beyond `AVG_ACTUAL_MINUTES`. \cr
#'       AVG_REB \tab character \tab Average rebounds per game over the games requested. \cr
#'       AVG_AST \tab character \tab Average assists per game over the games requested. \cr
#'       AVG_STL \tab character \tab Average steals per game over the games requested. \cr
#'       AVG_TURNOVERS \tab character \tab The average turnovers committed per game. \cr
#'       AVG_BLKP \tab character \tab Average blocks per game over the games requested. \cr
#'       AVG_PTS \tab character \tab Average points per game over the games requested. \cr
#'       PER_MIN_REB \tab character \tab Rebounds per 40 minutes played. \cr
#'       PER_MIN_AST \tab character \tab Assists per 40 minutes played. \cr
#'       PER_MIN_STL \tab character \tab Steals per 40 minutes played. \cr
#'       PER_MIN_TURNOVERS \tab character \tab Turnovers per 40 minutes played. \cr
#'       PER_MIN_BLK \tab character \tab Blocks per 40 minutes played. \cr
#'       PER_MIN_PTS \tab character \tab Points per 40 minutes played. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **TotalTeamStats** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       CITY \tab character \tab City. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       W \tab character \tab Wins. \cr
#'       L \tab character \tab Losses. \cr
#'       W_HOME \tab character \tab Home wins in the games requested. \cr
#'       L_HOME \tab character \tab Home losses in the games requested. \cr
#'       W_ROAD \tab character \tab Road wins in the games requested. \cr
#'       L_ROAD \tab character \tab Road losses in the games requested. \cr
#'       TEAM_TURNOVERS \tab character \tab Team turnovers (turnovers credited to the team rather than a player). \cr
#'       TEAM_REBOUNDS \tab character \tab Team rebounds (rebounds credited to the team rather than a player). \cr
#'       GP \tab character \tab Games played. \cr
#'       GS \tab character \tab Games started. \cr
#'       ACTUAL_MINUTES \tab character \tab Whole minutes played by all the team's players together. \cr
#'       ACTUAL_SECONDS \tab character \tab Seconds played beyond the whole minutes in `ACTUAL_MINUTES`. \cr
#'       FG \tab character \tab Field goals made. \cr
#'       FGA \tab character \tab Field goal attempts. \cr
#'       FG_PCT \tab character \tab Field goal percentage (0-1). \cr
#'       FG3 \tab character \tab Three-point field goals made. \cr
#'       FG3A \tab character \tab Three-point field goal attempts. \cr
#'       FG3_PCT \tab character \tab Three-point field goal percentage (0-1). \cr
#'       FT \tab character \tab Free throws made. \cr
#'       FTA \tab character \tab Free throw attempts. \cr
#'       FT_PCT \tab character \tab Free throw percentage (0-1). \cr
#'       OFF_REB \tab character \tab Offensive rebounds. \cr
#'       DEF_REB \tab character \tab Defensive rebounds. \cr
#'       TOT_REB \tab character \tab Total rebounds. \cr
#'       AST \tab character \tab Assists. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       STL \tab character \tab Steals. \cr
#'       TOTAL_TURNOVERS \tab character \tab Total turnovers (player + team). \cr
#'       BLK \tab character \tab Blocks. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       AVG_REB \tab character \tab Average rebounds per game over the games requested. \cr
#'       AVG_PTS \tab character \tab Average points per game over the games requested. \cr
#'       DQ \tab character \tab Players disqualified (fouled out). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Cume Functions
#' @details 
#' ```r
#'   wnba_cumestatsteam(game_ids = "1022200018", season = "2021-22", team_id = "1611661317")
#' ```
wnba_cumestatsteam <- function(
  game_ids = '1022200018',
  league_id = '10',
  season = '2021-22',
  season_type = 'Regular Season',
  team_id = '1611661317',
  ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  #intentional
  # season_type <- gsub(' ','+',season_type)
  version <- "cumestatsteam"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    GameIDs = game_ids,
    LeagueID = league_id,
    Season = season,
    SeasonType = season_type,
    TeamID = team_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_cumestatsteam", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no cumulative team stats data available for {team_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}
#' **Get WNBA Stats API Cumulative Team Game Stats**
#' @name wnba_cumestatsteamgames
NULL
#' @title
#' **Get WNBA Stats API Cumulative Team Game Stats**
#' @rdname wnba_cumestatsteamgames
#' @author Saiem Gilani
#' @param league_id league_id
#' @param location location
#' @param outcome outcome
#' @param season season
#' @param season_id season_id
#' @param season_type season_type
#' @param team_id team_id
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param vs_team_id vs_team_id
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: CumeStatsTeamGames
#' 
#'    **CumeStatsTeamGames** 
#'    
#'    
#'    |col_name |types     |description             |
#'    |:--------|:---------|:-----------------------|
#'    |MATCHUP  |character |Matchup.                |
#'    |GAME_ID  |character |Unique game identifier. |
#'    
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Cume Functions
#' @details
#' ```r
#'   wnba_cumestatsteamgames(team_id = 1611661317, season = "2021-22")
#' ``
wnba_cumestatsteamgames <- function(
  league_id = '10',
  location = '',
  outcome = '',
  season = '2021-22',
  season_id = '',
  season_type = 'Regular Season',
  team_id = 1611661317,
  vs_conference = '',
  vs_division = '',
  vs_team_id = '',
  ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  #intentional
  # season_type <- gsub(' ','+',season_type)
  version <- "cumestatsteamgames"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    Location = location,
    Outcome = outcome,
    Season = season,
    SeasonID = season_id,
    SeasonType = season_type,
    TeamID = team_id,
    VsConference = vs_conference,
    VsDivision = vs_division,
    VsTeamID = vs_team_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_cumestatsteamgames", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no cumulative team game stats data available for {team_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}
