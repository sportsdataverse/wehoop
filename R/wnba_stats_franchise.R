#' **Get WNBA Stats API Franchise Leaders**
#' @name wnba_franchiseleaders
NULL
#' @title
#' **Get WNBA Stats API Franchise Leaders**
#' @rdname wnba_franchiseleaders
#' @author Saiem Gilani
#' @param league_id league_id
#' @param team_id team_id
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: FranchiseLeaders
#' 
#'    **FranchiseLeaders** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       PTS_PERSON_ID \tab character \tab Player id of the franchise's career leader in points. \cr
#'       PTS_PLAYER \tab character \tab Name of the franchise's career leader in points. \cr
#'       AST \tab character \tab Assists. \cr
#'       AST_PERSON_ID \tab character \tab Player id of the franchise's career leader in assists. \cr
#'       AST_PLAYER \tab character \tab Name of the franchise's career leader in assists. \cr
#'       REB \tab character \tab Total rebounds. \cr
#'       REB_PERSON_ID \tab character \tab Player id of the franchise's career leader in rebounds. \cr
#'       REB_PLAYER \tab character \tab Name of the franchise's career leader in rebounds. \cr
#'       BLK \tab character \tab Blocks. \cr
#'       BLK_PERSON_ID \tab character \tab Player id of the franchise's career leader in blocks. \cr
#'       BLK_PLAYER \tab character \tab Name of the franchise's career leader in blocks. \cr
#'       STL \tab character \tab Steals. \cr
#'       STL_PERSON_ID \tab character \tab Player id of the franchise's career leader in steals. \cr
#'       STL_PLAYER \tab character \tab Name of the franchise's career leader in steals. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Franchise Functions
#' @details
#' Franchise Leaders page on stats.wnba.com: \code{stats.wnba.com/team/1611661324/franchise-leaders}
#' ```r
#'   wnba_franchiseleaders(league_id = '10', team_id = '1611661324')
#' ```
wnba_franchiseleaders <- function(
    league_id = '10',
    team_id = '1611661324',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "franchiseleaders"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    TeamID = team_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_franchiseleaders", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no franchise leaders data available for {team_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' **Get WNBA Stats API Franchise Leaders with Rank**
#' @name wnba_franchiseleaderswrank
NULL
#' @title
#' **Get WNBA Stats API Franchise Leaders with Rank**
#' @rdname wnba_franchiseleaderswrank
#' @author Saiem Gilani
#' @param league_id league_id
#' @param per_mode per_mode
#' @param season_type season_type
#' @param team_id team_id
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: FranchiseLeaderswRank
#'
#'    **FranchiseLeaderswRank**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       LEAGUE_ID \tab character \tab League identifier ('10' = WNBA). \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM \tab character \tab Team-side label or team identifier. \cr
#'       PERSON_ID \tab character \tab Unique player identifier (V3 endpoints). \cr
#'       PLAYER \tab character \tab Player name. \cr
#'       SEASON_TYPE \tab character \tab Season type (1=pre-season, 2=regular season, 3=postseason, 4=off-season for ESPN; or string label for WNBA Stats). \cr
#'       ACTIVE_WITH_TEAM \tab character \tab 1 when the player is active with the team, otherwise 0. \cr
#'       GP \tab character \tab Games played. \cr
#'       MINUTES \tab character \tab Minutes played, formatted MM:SS (V3 PT-duration parsed) or decimal minutes (V2). \cr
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
#'       PF \tab character \tab Personal fouls. \cr
#'       STL \tab character \tab Steals. \cr
#'       TOV \tab character \tab Turnovers. \cr
#'       BLK \tab character \tab Blocks. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       F_RANK_GP \tab character \tab Player's rank in franchise history by games played (1 = most). \cr
#'       F_RANK_MINUTES \tab character \tab Player's rank in franchise history by minutes (1 = most). \cr
#'       F_RANK_FGM \tab character \tab Player's rank in franchise history by field goals made (1 = most). \cr
#'       F_RANK_FGA \tab character \tab Player's rank in franchise history by field goal attempts (1 = most). \cr
#'       F_RANK_FG_PCT \tab character \tab Player's rank in franchise history by field goal percentage (1 = highest); empty for a player below the minimum attempts. \cr
#'       F_RANK_FG3M \tab character \tab Player's rank in franchise history by three-point field goals made (1 = most). \cr
#'       F_RANK_FG3A \tab character \tab Player's rank in franchise history by three-point field goal attempts (1 = most). \cr
#'       F_RANK_FG3_PCT \tab character \tab Player's rank in franchise history by three-point percentage (1 = highest); empty for a player below the minimum attempts. \cr
#'       F_RANK_FTM \tab character \tab Player's rank in franchise history by free throws made (1 = most). \cr
#'       F_RANK_FTA \tab character \tab Player's rank in franchise history by free throw attempts (1 = most). \cr
#'       F_RANK_FT_PCT \tab character \tab Player's rank in franchise history by free throw percentage (1 = highest); empty for a player below the minimum attempts. \cr
#'       F_RANK_OREB \tab character \tab Player's rank in franchise history by offensive rebounds (1 = most). \cr
#'       F_RANK_DREB \tab character \tab Player's rank in franchise history by defensive rebounds (1 = most). \cr
#'       F_RANK_REB \tab character \tab Player's rank in franchise history by total rebounds (1 = most). \cr
#'       F_RANK_AST \tab character \tab Player's rank in franchise history by assists (1 = most). \cr
#'       F_RANK_PF \tab character \tab Player's rank in franchise history by personal fouls committed (1 = most). \cr
#'       F_RANK_STL \tab character \tab Player's rank in franchise history by steals (1 = most). \cr
#'       F_RANK_TOV \tab character \tab Player's rank in franchise history by turnovers (1 = most). \cr
#'       F_RANK_BLK \tab character \tab Player's rank in franchise history by blocks (1 = most). \cr
#'       F_RANK_PTS \tab character \tab Player's rank in franchise history by points (1 = most). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Franchise Functions
#' @details
#' Franchise Leaders page on stats.wnba.com: \code{stats.wnba.com/team/1611661324/franchise-leaders}
#' ```r
#'  wnba_franchiseleaderswrank(league_id = '10', team_id = '1611661324')
#' ```
wnba_franchiseleaderswrank <- function(
    league_id = '10',
    per_mode = 'Totals',
    season_type = 'Regular Season',
    team_id = '1611661324',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # season_type <- gsub(' ','+',season_type)
  version <- "franchiseleaderswrank"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    PerMode = per_mode,
    SeasonType = season_type,
    TeamID = team_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_franchiseleaderswrank", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no franchise players data available for {team_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Franchise Players**
#' @name wnba_franchiseplayers
NULL
#' @title
#' **Get WNBA Stats API Franchise Players**
#' @rdname wnba_franchiseplayers
#' @author Saiem Gilani
#' @param league_id league_id
#' @param per_mode per_mode
#' @param season_type season_type
#' @param team_id team_id
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: FranchisePlayers
#' 
#'    **FranchisePlayers** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       LEAGUE_ID \tab character \tab League identifier ('10' = WNBA). \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM \tab character \tab Team-side label or team identifier. \cr
#'       PERSON_ID \tab character \tab Unique player identifier (V3 endpoints). \cr
#'       PLAYER \tab character \tab Player name. \cr
#'       SEASON_TYPE \tab character \tab Season type (1=pre-season, 2=regular season, 3=postseason, 4=off-season for ESPN; or string label for WNBA Stats). \cr
#'       ACTIVE_WITH_TEAM \tab character \tab 1 when the player is active with the team, otherwise 0. \cr
#'       GP \tab character \tab Games played. \cr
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
#'       PF \tab character \tab Personal fouls. \cr
#'       STL \tab character \tab Steals. \cr
#'       TOV \tab character \tab Turnovers. \cr
#'       BLK \tab character \tab Blocks. \cr
#'       PTS \tab character \tab Points scored. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Franchise Functions
#' @details
#' Franchise Players page on stats.wnba.com: \code{stats.wnba.com/team/1611661319/franchise-leaders/}
#' ```r
#'  wnba_franchiseplayers(league_id = '10', team_id = '1611661319')
#'  wnba_franchiseplayers(league_id = '10', season_type = 'Playoffs', team_id = '1611661319')
#' ```
wnba_franchiseplayers <- function(
    league_id = '10',
    per_mode = 'Totals',
    season_type = 'Regular Season',
    team_id = '1611661319',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ','+',season_type)
  version <- "franchiseplayers"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    PerMode = per_mode,
    SeasonType = season_type,
    TeamID = team_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_franchiseplayers", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no franchise players data available for {team_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Franchise History**
#' @name wnba_franchisehistory
NULL
#' @title
#' **Get WNBA Stats API Franchise History**
#' @rdname wnba_franchisehistory
#' @author Saiem Gilani
#' @param league_id league_id
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: DefunctTeams, FranchiseHistory
#' 
#'    **FranchiseHistory** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       LEAGUE_ID \tab character \tab League identifier ('10' = WNBA). \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       START_YEAR \tab character \tab First year the row covers. \cr
#'       END_YEAR \tab character \tab Last year the row covers. \cr
#'       YEARS \tab character \tab Years. \cr
#'       GAMES \tab character \tab Games played. \cr
#'       WINS \tab character \tab Total wins. \cr
#'       LOSSES \tab character \tab Total losses. \cr
#'       WIN_PCT \tab character \tab Win percentage (0-1 decimal). \cr
#'       PO_APPEARANCES \tab character \tab Number of playoff appearances. \cr
#'       DIV_TITLES \tab character \tab Number of division titles. \cr
#'       CONF_TITLES \tab character \tab Number of conference titles. \cr
#'       LEAGUE_TITLES \tab character \tab Number of league championships. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **DefunctTeams** 
#'    
#'    
#'    Same columns as the **FranchiseHistory** table above.
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Franchise Functions
#' @details
#' Franchise History page on stats.wnba.com: \code{stats.wnba.com/history/}
#' ```r
#'   wnba_franchisehistory(league_id = '10')
#' ```
wnba_franchisehistory <- function(
    league_id = '10',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "franchisehistory"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_franchisehistory", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no franchise history data available for {team_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}
