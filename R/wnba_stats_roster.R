#' **Get WNBA Stats API All Players**
#' @name wnba_commonallplayers
NULL
#' @title
#' **Get WNBA Stats API All Players**
#' @rdname wnba_commonallplayers
#' @author Saiem Gilani
#' @param is_only_current_season is_only_current_season
#' @param league_id league_id
#' @param season season
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: CommonAllPlayers
#'
#'    **CommonAllPlayers** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       PERSON_ID \tab character \tab Unique player identifier (V3 endpoints). \cr
#'       DISPLAY_LAST_COMMA_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       DISPLAY_FIRST_LAST \tab character \tab Player name, such as "Alyssa Thomas". \cr
#'       ROSTERSTATUS \tab character \tab 1 when the player is on a roster, otherwise 0. \cr
#'       FROM_YEAR \tab character \tab First season the player appeared in. \cr
#'       TO_YEAR \tab character \tab Most recent season the player appeared in. \cr
#'       PLAYERCODE \tab character \tab Player code the site uses, such as "farhiya_abdi". \cr
#'       PLAYER_SLUG \tab character \tab URL-safe player identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CODE \tab character \tab Team code the site uses, such as "lynx"; blank for a player without a team. \cr
#'       TEAM_SLUG \tab character \tab URL-safe team identifier (e.g. 'lasvegas-aces' / 'aces'). \cr
#'       IS_NBA_ASSIGNED \tab character \tab 1 when an NBA team has assigned the player to the G League, otherwise 0. \cr
#'       NBA_ASSIGNED_TEAM_ID \tab character \tab Id of the NBA team that assigned the player; 0 when none. \cr
#'       GAMES_PLAYED_FLAG \tab character \tab "Y" when the player has appeared in a game, otherwise "N". \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Roster Functions
#' @details
#' ```r
#'   wnba_commonallplayers(league_id = '10', season = most_recent_wnba_season() - 1)
#' ```
wnba_commonallplayers <- function(
    is_only_current_season = 0,
    league_id = '10',
    season = most_recent_wnba_season() - 1,
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "commonallplayers"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    IsOnlyCurrentSeason = is_only_current_season,
    LeagueID = league_id,
    Season = season
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_commonallplayers", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or common all players data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' **Get WNBA Stats API Player Info**
#' @name wnba_commonplayerinfo
NULL
#' @title
#' **Get WNBA Stats API Player Info**
#' @rdname wnba_commonplayerinfo
#' @author Saiem Gilani
#' @param league_id league_id
#' @param player_id player_id
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: CommonPlayerInfo, PlayerHeadlineStats,
#'  AvailableSeasons
#'
#'    **CommonPlayerInfo** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       PERSON_ID \tab character \tab Unique player identifier (V3 endpoints). \cr
#'       FIRST_NAME \tab character \tab Player's first name. \cr
#'       LAST_NAME \tab character \tab Player's last name. \cr
#'       DISPLAY_FIRST_LAST \tab character \tab Player name, such as "Alyssa Thomas". \cr
#'       DISPLAY_LAST_COMMA_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       DISPLAY_FI_LAST \tab character \tab First initial and last name, such as "A. Thomas". \cr
#'       PLAYER_SLUG \tab character \tab URL-safe player identifier. \cr
#'       BIRTHDATE \tab character \tab Date of birth. \cr
#'       SCHOOL \tab character \tab Player's school / college (when distinct from 'college'). \cr
#'       COUNTRY \tab character \tab Country (full name or code). \cr
#'       LAST_AFFILIATION \tab character \tab Last affiliation and country, such as "Maryland/USA". \cr
#'       HEIGHT \tab character \tab Player height (string e.g. '6-2' or inches). \cr
#'       WEIGHT \tab character \tab Player weight in pounds. \cr
#'       SEASON_EXP \tab character \tab Seasons of experience. \cr
#'       JERSEY \tab character \tab Jersey number worn by the player. \cr
#'       POSITION \tab character \tab Listed roster position (G, F, C, etc.). \cr
#'       ROSTERSTATUS \tab character \tab Roster status, such as "Active". \cr
#'       GAMES_PLAYED_CURRENT_SEASON_FLAG \tab character \tab "Y" when the player has appeared in a game this season, otherwise "N". \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_CODE \tab character \tab Team code the site uses, such as "lynx". \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       PLAYERCODE \tab character \tab Player code the site uses, such as "farhiya_abdi". \cr
#'       FROM_YEAR \tab character \tab First season the player appeared in. \cr
#'       TO_YEAR \tab character \tab Most recent season the player appeared in. \cr
#'       DLEAGUE_FLAG \tab character \tab "Y" when the player has played in the G League, otherwise "N". \cr
#'       NBA_FLAG \tab character \tab "Y" when the player has played in the NBA, otherwise "N". \cr
#'       GAMES_PLAYED_FLAG \tab character \tab "Y" when the player has appeared in a game, otherwise "N". \cr
#'       DRAFT_YEAR \tab character \tab Draft year (4-digit). \cr
#'       DRAFT_ROUND \tab character \tab Round of the draft selection. \cr
#'       DRAFT_NUMBER \tab character \tab Overall pick at which the player was drafted, or "Undrafted". \cr
#'       GREATEST_75_FLAG \tab character \tab "Y" for a member of the NBA 75th Anniversary Team, otherwise "N". \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **PlayerHeadlineStats** 
#'    
#'    
#'    |col_name             |types     |description                                      |
#'    |:--------------------|:---------|:------------------------------------------------|
#'    |PLAYER_ID            |character |Unique player identifier.                        |
#'    |PLAYER_NAME          |character |Player name.                                     |
#'    |TimeFrame            |character |Season the headline stats cover, such as "2026". |
#'    |PTS                  |character |Points scored.                                   |
#'    |AST                  |character |Assists.                                         |
#'    |REB                  |character |Total rebounds.                                  |
#'    |ALL_STAR_APPEARANCES |character |Number of All-Star Game appearances.             |
#'    
#'    **AvailableSeasons** 
#'    
#'    
#'    |col_name  |types     |description               |
#'    |:---------|:---------|:-------------------------|
#'    |SEASON_ID |character |Unique season identifier. |
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Roster Functions
#' @details
#' ```r
#'  wnba_commonplayerinfo(league_id = '10', player_id = '1628932')
#' ```
wnba_commonplayerinfo <- function(
    league_id = '10',
    player_id = '1628932',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "commonplayerinfo"
  endpoint <- wnba_endpoint(version)
  
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    PlayerID = player_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_commonplayerinfo", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or common player info data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' **Get WNBA Stats API Playoff Series**
#' @name wnba_commonplayoffseries
NULL
#' @title
#' **Get WNBA Stats API Playoff Series**
#' @rdname wnba_commonplayoffseries
#' @author Saiem Gilani
#' @param league_id league_id
#' @param season season
#' @param series_id series_id
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: PlayoffSeries
#'
#'    **PlayoffSeries**
#'
#'
#'    |col_name        |types     |description                                                           |
#'    |:---------------|:---------|:---------------------------------------------------------------------|
#'    |GAME_ID         |character |Unique game identifier.                                               |
#'    |HOME_TEAM_ID    |character |Unique identifier for the home team.                                  |
#'    |VISITOR_TEAM_ID |character |Unique identifier for visitor team.                                   |
#'    |SERIES_ID       |character |Unique playoff series identifier; the game id without its last digit. |
#'    |GAME_NUM        |character |Number of the game within the series.                                 |
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @details
#' ```r
#'  wnba_commonplayoffseries(league_id = '10', season = most_recent_wnba_season() - 1)
#' ```
wnba_commonplayoffseries <- function(
    league_id = '10',
    season = most_recent_wnba_season() - 1,
    series_id = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "commonplayoffseries"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    Season = season,
    SeriesID = series_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_commonplayoffseries", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or common playoff series data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' **Get WNBA Stats API Team Roster**
#' @name wnba_commonteamroster
NULL
#' @title
#' **Get WNBA Stats API Team Roster**
#' @rdname wnba_commonteamroster
#' @author Saiem Gilani
#' @param league_id league_id
#' @param season season
#' @param team_id team_id
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: Coaches, CommonTeamRoster
#'
#'    **CommonTeamRoster**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       TeamID \tab character \tab Unique team identifier. \cr
#'       SEASON \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       LeagueID \tab character \tab League identifier. \cr
#'       PLAYER \tab character \tab Player name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       PLAYER_SLUG \tab character \tab URL-safe player identifier. \cr
#'       NUM \tab character \tab Jersey number, as text. \cr
#'       POSITION \tab character \tab Listed roster position (G, F, C, etc.). \cr
#'       HEIGHT \tab character \tab Player height (string e.g. '6-2' or inches). \cr
#'       WEIGHT \tab character \tab Player weight in pounds. \cr
#'       BIRTH_DATE \tab character \tab Date of birth (YYYY-MM-DD). \cr
#'       AGE \tab character \tab Player age (in years). \cr
#'       EXP \tab character \tab Seasons of experience, as text. \cr
#'       SCHOOL \tab character \tab Player's school / college (when distinct from 'college'). \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       HOW_ACQUIRED \tab character \tab How the team got the player, such as "Signed on 02/02/21". \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **Coaches**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       SEASON \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       COACH_ID \tab character \tab Unique identifier for coach. \cr
#'       FIRST_NAME \tab character \tab Player's first name. \cr
#'       LAST_NAME \tab character \tab Player's last name. \cr
#'       COACH_NAME \tab character \tab Coach name. \cr
#'       IS_ASSISTANT \tab character \tab Code for the kind of coach (1 = head coach, 3 = trainer); not a yes or no flag. \cr
#'       COACH_TYPE \tab character \tab Kind of coach, such as "Head Coach" or "Trainer". \cr
#'       SORT_SEQUENCE \tab character \tab Order in which the site lists the coach. \cr
#'       SUB_SORT_SEQUENCE \tab character \tab Order within coaches of the same kind. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Roster Functions
#' @details
#' ```r
#'   wnba_commonteamroster(season = most_recent_wnba_season() - 1, team_id = '1611661317')
#' ```
wnba_commonteamroster <- function(
    league_id = '10',
    season = most_recent_wnba_season() - 1,
    team_id = '1611661317',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "commonteamroster"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    Season = season,
    TeamID = team_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_commonteamroster", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or common team roster data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}
