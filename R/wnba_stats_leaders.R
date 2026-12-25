#' **Get WNBA Stats API All-time Leaders Grid**
#' @name wnba_alltimeleadersgrids
NULL
#' @title
#' **Get WNBA Stats API All-time Leaders Grid**
#' @rdname wnba_alltimeleadersgrids
#' @author Saiem Gilani
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param per_mode Per Mode - PerGame, Totals
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param top_x Top X
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: ASTLeaders, BLKLeaders, DREBLeaders,
#'   FG3ALeaders, FG3MLeaders, FG3_PCTLeaders, FGALeaders, FGMLeaders,
#'   FG_PCTLeaders, FTALeaders, FTMLeaders, FT_PCTLeaders, GPLeaders, 
#'   OREBLeaders, PFLeaders, PTSLeaders, REBLeaders, STLLeaders, TOVLeaders
#'   
#'    **GPLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                      |
#'    |:--------------|:---------|:------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                        |
#'    |PLAYER_NAME    |character |Player name.                                     |
#'    |GP             |character |Games played.                                    |
#'    |GP_RANK        |character |All-time rank by games played (1 = highest).     |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one. |
#'    
#'    **PTSLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                      |
#'    |:--------------|:---------|:------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                        |
#'    |PLAYER_NAME    |character |Player name.                                     |
#'    |PTS            |character |Points scored.                                   |
#'    |PTS_RANK       |character |All-time rank by points (1 = highest).           |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one. |
#'    
#'    **ASTLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                      |
#'    |:--------------|:---------|:------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                        |
#'    |PLAYER_NAME    |character |Player name.                                     |
#'    |AST            |character |Assists.                                         |
#'    |AST_RANK       |character |All-time rank by assists (1 = highest).          |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one. |
#'    
#'    **STLLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                      |
#'    |:--------------|:---------|:------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                        |
#'    |PLAYER_NAME    |character |Player name.                                     |
#'    |STL            |character |Steals.                                          |
#'    |STL_RANK       |character |All-time rank by steals (1 = highest).           |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one. |
#'    
#'    **OREBLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                        |
#'    |:--------------|:---------|:--------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                          |
#'    |PLAYER_NAME    |character |Player name.                                       |
#'    |OREB           |character |Offensive rebounds.                                |
#'    |OREB_RANK      |character |All-time rank by offensive rebounds (1 = highest). |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one.   |
#'    
#'    **DREBLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                        |
#'    |:--------------|:---------|:--------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                          |
#'    |PLAYER_NAME    |character |Player name.                                       |
#'    |DREB           |character |Defensive rebounds.                                |
#'    |DREB_RANK      |character |All-time rank by defensive rebounds (1 = highest). |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one.   |
#'    
#'    **REBLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                      |
#'    |:--------------|:---------|:------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                        |
#'    |PLAYER_NAME    |character |Player name.                                     |
#'    |REB            |character |Total rebounds.                                  |
#'    |REB_RANK       |character |All-time rank by total rebounds (1 = highest).   |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one. |
#'    
#'    **BLKLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                      |
#'    |:--------------|:---------|:------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                        |
#'    |PLAYER_NAME    |character |Player name.                                     |
#'    |BLK            |character |Blocks.                                          |
#'    |BLK_RANK       |character |All-time rank by blocks (1 = highest).           |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one. |
#'    
#'    **FGMLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                      |
#'    |:--------------|:---------|:------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                        |
#'    |PLAYER_NAME    |character |Player name.                                     |
#'    |FGM            |character |Field goals made.                                |
#'    |FGM_RANK       |character |All-time rank by field goals made (1 = highest). |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one. |
#'    
#'    **FGALeaders** 
#'    
#'    
#'    |col_name       |types     |description                                         |
#'    |:--------------|:---------|:---------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                           |
#'    |PLAYER_NAME    |character |Player name.                                        |
#'    |FGA            |character |Field goal attempts.                                |
#'    |FGA_RANK       |character |All-time rank by field goal attempts (1 = highest). |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one.    |
#'    
#'    **FG_PCTLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                           |
#'    |:--------------|:---------|:-----------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                             |
#'    |PLAYER_NAME    |character |Player name.                                          |
#'    |FG_PCT         |character |Field goal percentage (0-1).                          |
#'    |FG_PCT_RANK    |character |All-time rank by field goal percentage (1 = highest). |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one.      |
#'    
#'    **TOVLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                      |
#'    |:--------------|:---------|:------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                        |
#'    |PLAYER_NAME    |character |Player name.                                     |
#'    |TOV            |character |Turnovers.                                       |
#'    |TOV_RANK       |character |All-time rank by turnovers (1 = highest).        |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one. |
#'    
#'    **FG3MLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                                  |
#'    |:--------------|:---------|:------------------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                                    |
#'    |PLAYER_NAME    |character |Player name.                                                 |
#'    |FG3M           |character |Three-point field goals made.                                |
#'    |FG3M_RANK      |character |All-time rank by three-point field goals made (1 = highest). |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one.             |
#'    
#'    **FG3ALeaders** 
#'    
#'    
#'    |col_name       |types     |description                                                     |
#'    |:--------------|:---------|:---------------------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                                       |
#'    |PLAYER_NAME    |character |Player name.                                                    |
#'    |FG3A           |character |Three-point field goal attempts.                                |
#'    |FG3A_RANK      |character |All-time rank by three-point field goal attempts (1 = highest). |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one.                |
#'    
#'    **FG3_PCTLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                            |
#'    |:--------------|:---------|:------------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                              |
#'    |PLAYER_NAME    |character |Player name.                                           |
#'    |FG3_PCT        |character |Three-point field goal percentage (0-1).               |
#'    |FG3_PCT_RANK   |character |All-time rank by three-point percentage (1 = highest). |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one.       |
#'    
#'    **PFLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                              |
#'    |:--------------|:---------|:--------------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                                |
#'    |PLAYER_NAME    |character |Player name.                                             |
#'    |PF             |character |Personal fouls.                                          |
#'    |PF_RANK        |character |All-time rank by personal fouls committed (1 = highest). |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one.         |
#'    
#'    **FTMLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                      |
#'    |:--------------|:---------|:------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                        |
#'    |PLAYER_NAME    |character |Player name.                                     |
#'    |FTM            |character |Free throws made.                                |
#'    |FTM_RANK       |character |All-time rank by free throws made (1 = highest). |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one. |
#'    
#'    **FTALeaders** 
#'    
#'    
#'    |col_name       |types     |description                                         |
#'    |:--------------|:---------|:---------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                           |
#'    |PLAYER_NAME    |character |Player name.                                        |
#'    |FTA            |character |Free throw attempts.                                |
#'    |FTA_RANK       |character |All-time rank by free throw attempts (1 = highest). |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one.    |
#'    
#'    **FT_PCTLeaders** 
#'    
#'    
#'    |col_name       |types     |description                                           |
#'    |:--------------|:---------|:-----------------------------------------------------|
#'    |PLAYER_ID      |character |Unique player identifier.                             |
#'    |PLAYER_NAME    |character |Player name.                                          |
#'    |FT_PCT         |character |Free throw percentage (0-1).                          |
#'    |FT_PCT_RANK    |character |All-time rank by free throw percentage (1 = highest). |
#'    |IS_ACTIVE_FLAG |character |"Y" for an active player, "N" for a retired one.      |
#'   
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Leaders Functions
#' @details
#' ```r
#'   wnba_alltimeleadersgrids(league_id = '10')
#' ```

wnba_alltimeleadersgrids <- function(
    league_id = '10',
    per_mode = 'PerGame',
    season_type = 'Regular Season',
    top_x = 10,
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "alltimeleadersgrids"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    PerMode = per_mode,
    SeasonType = season_type,
    TopX = top_x
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_alltimeleadersgrids", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no all-time leaders grid data for {league_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Assist Leaders**
#' @name wnba_assistleaders
NULL
#' @title
#' **Get WNBA Stats API Assist Leaders**
#' @rdname wnba_assistleaders
#' @author Saiem Gilani
#' @param season Season - format 2020-21
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param per_mode Per Mode - PerGame, Totals
#' @param player_or_team Player or Team
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: AssistLeaders
#' 
#'    **AssistLeaders** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       RANK \tab character \tab Whether to include statistical ranks in the returned table. \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER \tab character \tab Player name. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       JERSEY_NUM \tab character \tab Jersey number worn by the player. \cr
#'       PLAYER_POSITION \tab character \tab Player position, such as "G", "F" or "F-G". \cr
#'       AST \tab character \tab Assists. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Leaders Functions
#' @details
#' ```r
#'  wnba_assistleaders(league_id = '10', player_or_team = "Player")
#'  wnba_assistleaders(league_id = '10', player_or_team = "Team")
#' ```
wnba_assistleaders <- function(
    league_id = '10',
    per_mode = 'PerGame',
    player_or_team = 'Team',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ','+',season_type)
  version <- "assistleaders"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    PerMode = per_mode,
    PlayerOrTeam = player_or_team,
    Season = season,
    SeasonType = season_type
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_assistleaders", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no assist leaders data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}
#' **Get WNBA Stats API Assist Tracker**
#' @name wnba_assisttracker
NULL
#' @title
#' **Get WNBA Stats API Assist Tracker**
#' @rdname wnba_assisttracker
#' @author Saiem Gilani
#' @param season Season - format 2020-21
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param per_mode Per Mode - PerGame, Totals
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: AssistTracker
#'  
#'    **AssistTracker** 
#'    
#'    |col_name |types   |description    |
#'    |:--------|:-------|:--------------|
#'    |ASSISTS  |numeric |Total assists. |
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Leaders Functions
#' @details
#' ```r
#'   wnba_assisttracker(league_id = '10')
#' ```
wnba_assisttracker <- function(
    league_id = '10',
    per_mode = 'PerGame',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ','+',season_type)
  version <- "assisttracker"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    PerMode = per_mode,
    Season = season,
    SeasonType = season_type)
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_assisttracker", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no assist tracker data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' **Get WNBA Stats API Homepage Leaders**
#' @name wnba_homepageleaders
NULL
#' @title
#' **Get WNBA Stats API Homepage Leaders**
#' @rdname wnba_homepageleaders
#' @author Saiem Gilani
#' @param game_scope Game Scope - Season, Last 10, ,Yesterday, Finals
#' @param season Season - format 2020-21
#' @param season_type Season Type - Regular Season, Playoffs
#' @param player_or_team Player or Team
#' @param player_scope Player Scope - All Players, Rookies
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param stat_category Stat Category: Points, Rebounds, Assists, Defense, Clutch, Playmaking, Efficiency, Fast Break, Scoring Breakdown
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: HomePageLeaders, LeagueAverage, LeagueMax
#' 
#'    **HomePageLeaders** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       RANK \tab character \tab Whether to include statistical ranks in the returned table. \cr
#'       PLAYERID \tab character \tab Unique player identifier. \cr
#'       PLAYER \tab character \tab Player name. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       PTS \tab character \tab Points scored. \cr
#'       FG_PCT \tab character \tab Field goal percentage (0-1). \cr
#'       FG3_PCT \tab character \tab Three-point field goal percentage (0-1). \cr
#'       FT_PCT \tab character \tab Free throw percentage (0-1). \cr
#'       EFG_PCT \tab character \tab Effective field goal percentage (0-1). \cr
#'       TS_PCT \tab character \tab True shooting percentage (0-1). \cr
#'       PTS_PER48 \tab character \tab Points per 48 minutes. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **LeagueAverage** 
#'    
#'    
#'    |col_name  |types   |description                              |
#'    |:---------|:-------|:----------------------------------------|
#'    |PTS       |numeric |Points scored.                           |
#'    |FG_PCT    |numeric |Field goal percentage (0-1).             |
#'    |FG3_PCT   |numeric |Three-point field goal percentage (0-1). |
#'    |FT_PCT    |numeric |Free throw percentage (0-1).             |
#'    |EFG_PCT   |numeric |Effective field goal percentage (0-1).   |
#'    |TS_PCT    |numeric |True shooting percentage (0-1).          |
#'    |PTS_PER48 |numeric |Points per 48 minutes.                   |
#'    
#'    **LeagueMax** 
#'    
#'    
#'    Same columns as the **LeagueAverage** table above.
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @keywords internal
#' @export
#' @details
#' ```r
#'   wnba_homepageleaders(league_id = '10', player_or_team = "Player")
#'   wnba_homepageleaders(league_id = '10', player_or_team = "Team")
#' ```
wnba_homepageleaders <- function(
    league_id = '10',
    game_scope = 'Season',
    player_or_team = 'Team',
    player_scope = 'All Players',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    stat_category = 'Points',
    ...){
  
  .args <- .capture_args()

  lifecycle::deprecate_stop(
    when = "2.1.0",
    what = "wnba_homepageleaders()",
    with = "wnba_homepagewidget()"
  )
  
  # player_scope <- gsub(' ','+',player_scope)
  # # Intentional
  # # season_type <- gsub(' ','+',season_type)
  # stat_category <- gsub(' ','+',stat_category)
  # version <- "homepageleaders"
  # endpoint <- wnba_endpoint(version)
  # full_url <- endpoint
  # 
  # params <- list(
  #   GameScope =  game_scope,
  #   LeagueID = league_id,
  #   PlayerOrTeam = player_or_team,
  #   PlayerScope = player_scope,
  #   Season = season,
  #   SeasonType = season_type,
  #   StatCategory = stat_category
  # )
  # 
  # tryCatch(
  #   expr = {
  #     
  #     resp <- request_with_proxy(url = full_url, params = params, ...)
  #     
  #     df_list <- wnba_stats_map_result_sets(resp)
  #     
  #   },
  #   error = function(e) {
  #     cli::cli_alert_danger("{Sys.time()}: Invalid arguments or no homepage leaders data for {season} available!")
  #     cli::cli_alert_danger("Error:\n{e}")
  #   },
  #   warning = function(w) {
  #     cli::cli_alert_warning("{Sys.time()}: Warning:\n{w}")
  #   },
  #   finally = {
  #   }
  # )
}


#' **Get WNBA Stats API HomepageV2 Leaders**
#' @name wnba_homepagev2
NULL
#' @title
#' **Get WNBA Stats API HomepageV2 Leaders**
#' @rdname wnba_homepagev2
#' @author Saiem Gilani
#' @param game_scope Game Scope - Season, Last 10, ,Yesterday, Finals
#' @param season Season - format 2020-21
#' @param season_type Season Type - Regular Season, Playoffs
#' @param player_or_team Player or Team
#' @param player_scope Player Scope - All Players, Rookies
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param stat_type Stat Type - Traditional, Advanced, Tracking
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: HomePageStat1, HomePageStat2, HomePageStat3,
#'  HomePageStat4, HomePageStat5, HomePageStat6, HomePageStat7, HomePageStat8
#'
#'    **HomePageStat1**
#'
#'
#'    Columns as documented in the shared [wnba_homepagev2_home_page_stat1_schema] table.
#'
#'    **HomePageStat2**
#'
#'
#'    |col_name          |types     |description                                                 |
#'    |:-----------------|:---------|:-----------------------------------------------------------|
#'    |RANK              |character |Whether to include statistical ranks in the returned table. |
#'    |TEAM_ID           |character |Unique team identifier.                                     |
#'    |TEAM_ABBREVIATION |character |Short team abbreviation (e.g. 'LAS').                       |
#'    |TEAM_NAME         |character |Full team display name (e.g. 'Las Vegas Aces').             |
#'    |REB               |character |Total rebounds.                                             |
#'
#'    **HomePageStat3**
#'
#'
#'    |col_name          |types     |description                                                 |
#'    |:-----------------|:---------|:-----------------------------------------------------------|
#'    |RANK              |character |Whether to include statistical ranks in the returned table. |
#'    |TEAM_ID           |character |Unique team identifier.                                     |
#'    |TEAM_ABBREVIATION |character |Short team abbreviation (e.g. 'LAS').                       |
#'    |TEAM_NAME         |character |Full team display name (e.g. 'Las Vegas Aces').             |
#'    |AST               |character |Assists.                                                    |
#'
#'    **HomePageStat4**
#'
#'
#'    |col_name          |types     |description                                                 |
#'    |:-----------------|:---------|:-----------------------------------------------------------|
#'    |RANK              |character |Whether to include statistical ranks in the returned table. |
#'    |TEAM_ID           |character |Unique team identifier.                                     |
#'    |TEAM_ABBREVIATION |character |Short team abbreviation (e.g. 'LAS').                       |
#'    |TEAM_NAME         |character |Full team display name (e.g. 'Las Vegas Aces').             |
#'    |STL               |character |Steals.                                                     |
#'
#'    **HomePageStat5**
#'
#'
#'    |col_name          |types     |description                                                 |
#'    |:-----------------|:---------|:-----------------------------------------------------------|
#'    |RANK              |character |Whether to include statistical ranks in the returned table. |
#'    |TEAM_ID           |character |Unique team identifier.                                     |
#'    |TEAM_ABBREVIATION |character |Short team abbreviation (e.g. 'LAS').                       |
#'    |TEAM_NAME         |character |Full team display name (e.g. 'Las Vegas Aces').             |
#'    |FG_PCT            |character |Field goal percentage (0-1).                                |
#'
#'    **HomePageStat6**
#'
#'
#'    |col_name          |types     |description                                                 |
#'    |:-----------------|:---------|:-----------------------------------------------------------|
#'    |RANK              |character |Whether to include statistical ranks in the returned table. |
#'    |TEAM_ID           |character |Unique team identifier.                                     |
#'    |TEAM_ABBREVIATION |character |Short team abbreviation (e.g. 'LAS').                       |
#'    |TEAM_NAME         |character |Full team display name (e.g. 'Las Vegas Aces').             |
#'    |FT_PCT            |character |Free throw percentage (0-1).                                |
#'
#'    **HomePageStat7**
#'
#'
#'    |col_name          |types     |description                                                 |
#'    |:-----------------|:---------|:-----------------------------------------------------------|
#'    |RANK              |character |Whether to include statistical ranks in the returned table. |
#'    |TEAM_ID           |character |Unique team identifier.                                     |
#'    |TEAM_ABBREVIATION |character |Short team abbreviation (e.g. 'LAS').                       |
#'    |TEAM_NAME         |character |Full team display name (e.g. 'Las Vegas Aces').             |
#'    |FG3_PCT           |character |Three-point field goal percentage (0-1).                    |
#'
#'    **HomePageStat8**
#'
#'
#'    |col_name          |types     |description                                                 |
#'    |:-----------------|:---------|:-----------------------------------------------------------|
#'    |RANK              |character |Whether to include statistical ranks in the returned table. |
#'    |TEAM_ID           |character |Unique team identifier.                                     |
#'    |TEAM_ABBREVIATION |character |Short team abbreviation (e.g. 'LAS').                       |
#'    |TEAM_NAME         |character |Full team display name (e.g. 'Las Vegas Aces').             |
#'    |BLK               |character |Blocks.                                                     |
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @keywords internal
#' @export
#' @details
#' ```r
#'  wnba_homepagev2(league_id = '10', player_or_team = "Player")
#'  wnba_homepagev2(league_id = '10', player_or_team = "Team")
#' ```

wnba_homepagev2 <- function(
    league_id = '10',
    game_scope = 'Season',
    player_or_team = 'Team',
    player_scope = 'All Players',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    stat_type = 'Traditional',
    ...){
  .args <- .capture_args()

  lifecycle::deprecate_stop(
    when = "2.1.0",
    what = "wnba_homepagev2()",
    with = "wnba_homepagewidget()"
  )
  
  # player_scope <- gsub(' ','+',player_scope)
  # # Intentional
  # # season_type <- gsub(' ','+',season_type)
  # stat_type <- gsub(' ','+',stat_type)
  # version <- "homepagev2"
  # endpoint <- wnba_endpoint(version)
  # full_url <- endpoint
  # 
  # params <- list(
  #   GameScope = game_scope,
  #   LeagueID = league_id,
  #   PlayerOrTeam = player_or_team,
  #   PlayerScope = player_scope,
  #   Season = season,
  #   SeasonType = season_type,
  #   StatType = stat_type
  # )
  # 
  # tryCatch(
  #   expr = {
  #     
  #     resp <- request_with_proxy(url = full_url, params = params, ...)
  #     
  #     df_list <- wnba_stats_map_result_sets(resp)
  #     
  #   },
  #   error = function(e) {
  #     cli::cli_alert_danger("{Sys.time()}: Invalid arguments or no homepage v2 data for {season} available!")
  #     cli::cli_alert_danger("Error:\n{e}")
  #   },
  #   warning = function(w) {
  #     cli::cli_alert_warning("{Sys.time()}: Warning:\n{w}")
  #   },
  #   finally = {
  #   }
  # )
}


#' **Get WNBA Stats API Homepage Widget Leaders**
#' @name wnba_homepagewidget
NULL
#' @title
#' **Get WNBA Stats API Homepage Widget Leaders**
#' @rdname wnba_homepagewidget
#' @author Saiem Gilani
#' @param player_or_team Player or Team
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns, for current season, a named list of data frames: PTS, REB, AST, 
#' BLK, STL, FG_PCT, FG3M, FG3_PCT, FANTASY_POINTS, TOTAL_PTS,
#'  TOTAL_REB, TOTAL_AST, ALL_TIME_TD3, TD3, GAME_FG3M, 
#'  GAME_PTS, GAME_AST, GAME_STL, GAME_BLK, PCT_PTS_3PT,
#'   PCT_PTS_2PT, PCT_PTS_2PT_MR
#'
#'    **PTS** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       RANK \tab integer \tab Whether to include statistical ranks in the returned table. \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       PTS \tab numeric \tab Points scored. \cr
#'       FIRST_NAME \tab character \tab Player's first name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       LAST_NAME \tab character \tab Player's last name. \cr
#'       JERSEY_NUM \tab character \tab Jersey number worn by the player. \cr
#'       POSITION \tab character \tab Listed roster position (G, F, C, etc.). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **REB** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       RANK \tab integer \tab Whether to include statistical ranks in the returned table. \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       REB \tab numeric \tab Total rebounds. \cr
#'       FIRST_NAME \tab character \tab Player's first name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       LAST_NAME \tab character \tab Player's last name. \cr
#'       JERSEY_NUM \tab character \tab Jersey number worn by the player. \cr
#'       POSITION \tab character \tab Listed roster position (G, F, C, etc.). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **AST** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       RANK \tab integer \tab Whether to include statistical ranks in the returned table. \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       AST \tab numeric \tab Assists. \cr
#'       FIRST_NAME \tab character \tab Player's first name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       LAST_NAME \tab character \tab Player's last name. \cr
#'       JERSEY_NUM \tab character \tab Jersey number worn by the player. \cr
#'       POSITION \tab character \tab Listed roster position (G, F, C, etc.). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **BLK** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       RANK \tab integer \tab Whether to include statistical ranks in the returned table. \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       BLK \tab numeric \tab Blocks. \cr
#'       FIRST_NAME \tab character \tab Player's first name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       LAST_NAME \tab character \tab Player's last name. \cr
#'       JERSEY_NUM \tab character \tab Jersey number worn by the player. \cr
#'       POSITION \tab character \tab Listed roster position (G, F, C, etc.). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **STL** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       RANK \tab integer \tab Whether to include statistical ranks in the returned table. \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       STL \tab numeric \tab Steals. \cr
#'       FIRST_NAME \tab character \tab Player's first name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       LAST_NAME \tab character \tab Player's last name. \cr
#'       JERSEY_NUM \tab character \tab Jersey number worn by the player. \cr
#'       POSITION \tab character \tab Listed roster position (G, F, C, etc.). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **FG_PCT** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       RANK \tab integer \tab Whether to include statistical ranks in the returned table. \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       FG_PCT \tab numeric \tab Field goal percentage (0-1). \cr
#'       FIRST_NAME \tab character \tab Player's first name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       LAST_NAME \tab character \tab Player's last name. \cr
#'       JERSEY_NUM \tab character \tab Jersey number worn by the player. \cr
#'       POSITION \tab character \tab Listed roster position (G, F, C, etc.). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **FG3M** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       RANK \tab integer \tab Whether to include statistical ranks in the returned table. \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       FG3M \tab integer \tab Three-point field goals made. \cr
#'       FIRST_NAME \tab character \tab Player's first name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       LAST_NAME \tab character \tab Player's last name. \cr
#'       JERSEY_NUM \tab character \tab Jersey number worn by the player. \cr
#'       POSITION \tab character \tab Listed roster position (G, F, C, etc.). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **FG3_PCT** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       RANK \tab integer \tab Whether to include statistical ranks in the returned table. \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       FG3_PCT \tab numeric \tab Three-point field goal percentage (0-1). \cr
#'       FIRST_NAME \tab character \tab Player's first name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       LAST_NAME \tab character \tab Player's last name. \cr
#'       JERSEY_NUM \tab character \tab Jersey number worn by the player. \cr
#'       POSITION \tab character \tab Listed roster position (G, F, C, etc.). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **FANTASY_POINTS** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       FANTASY_POINTS \tab numeric \tab Fantasy points. \cr
#'       FIRST_NAME \tab character \tab Player's first name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       LAST_NAME \tab character \tab Player's last name. \cr
#'       JERSEY_NUM \tab character \tab Jersey number worn by the player. \cr
#'       POSITION \tab character \tab Listed roster position (G, F, C, etc.). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **TOTAL_PTS** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       PLAYER_NAME_LAST_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       PTS \tab integer \tab Points scored. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **TOTAL_REB** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       PLAYER_NAME_LAST_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       REB \tab integer \tab Total rebounds. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **TOTAL_AST** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       PLAYER_NAME_LAST_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       AST \tab integer \tab Assists. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **ALL_TIME_TD3** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       PLAYER_NAME_LAST_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       TD3 \tab integer \tab Number of triple-doubles. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **TD3** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       PLAYER_NAME_LAST_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       SEASON_YEAR \tab character \tab Season year string ('YYYY-YY' format). \cr
#'       TD3 \tab integer \tab Number of triple-doubles. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **GAME_FG3M** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       PLAYER_NAME_LAST_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       FG3M \tab integer \tab Three-point field goals made. \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **GAME_PTS** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       PLAYER_NAME_LAST_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       PTS \tab integer \tab Points scored. \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **GAME_AST** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       PLAYER_NAME_LAST_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       AST \tab integer \tab Assists. \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **GAME_STL** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       PLAYER_NAME_LAST_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       STL \tab integer \tab Steals. \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **GAME_BLK** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       PLAYER_NAME_LAST_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       BLK \tab integer \tab Blocks. \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **PCT_PTS_3PT** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       PLAYER_NAME_LAST_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       PCT_PTS_3PT \tab numeric \tab Share of the player's points scored on three-pointers. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **PCT_PTS_2PT** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       PLAYER_NAME_LAST_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       PCT_PTS_2PT \tab numeric \tab Share of the player's points scored on two-pointers. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'    
#'    **PCT_PTS_2PT_MR** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       title \tab character \tab Title or label for the record. \cr
#'       deep_link \tab character \tab Deep link URL into wnba.com / espn.com. \cr
#'       name \tab character \tab Display name. \cr
#'       timestamp \tab character \tab ISO 8601 UTC timestamp. \cr
#'       permode \tab character \tab Per-mode aggregation ('Totals', 'PerGame', 'Per40', 'Per100Possessions', etc.). \cr
#'       season \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       seasontype \tab character \tab Season type ('Regular Season', 'Playoffs', 'Pre Season', 'All Star'). \cr
#'       PLAYER_ID \tab integer \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       PLAYER_NAME_LAST_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       TEAM_ID \tab integer \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       PCT_PTS_2PT_MR \tab numeric \tab Share of the player's points scored on mid-range two-pointers. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Leaders Functions
#' @details
#' ```r
#'  wnba_homepagewidget(player_or_team = "Player")
#'  wnba_homepagewidget(player_or_team = "Team")
#' ```

wnba_homepagewidget <- function(
    player_or_team = 'Player',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  full_url <- "https://stats.wnba.com/js/data/widgets/home_season.json"
  
  params <- list(
    
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_homepagewidget", {
      
      resp <- .retry_request(full_url, headers = wnba_headers_params())
      .wehoop_stop_for_http_status(resp)
      json <- resp %>%
        .resp_text() %>%
        jsonlite::fromJSON(simplifyVector = TRUE)
      
      
      categories <- json$items %>%
        as_tibble()
      
      categories$items[[1]][1,] %>% 
        tidyr::unnest("playerstats")
      players_df_list <- purrr::map(1:nrow(categories$items[[1]]), function(x){
        df <- categories$items[[1]][x,] %>% 
          tidyr::unnest("playerstats") %>%
          data.frame(stringsAsFactors = F) %>%
          as_tibble()
        return(df)
      })
      players_df_list_names <- categories$items[[1]]$name
      names(players_df_list) <- players_df_list_names
      players_df_list <- players_df_list[sapply(players_df_list, function(x) nrow(x) > 0)]
      
      players_df_list_ext <- purrr::map(1:nrow(categories$items[[3]]), function(x){
        df <- categories$items[[3]][x,] %>% 
          tidyr::unnest("playerstats") %>%
          data.frame(stringsAsFactors = F) %>%
          as_tibble() %>% 
          dplyr::select(-dplyr::any_of(c("teamstats")))
        return(df)
      })
      player_df_list_ext_names <- categories$items[[3]]$name
      # Name from the payload itself -- the widget's category list drifts
      # upstream (a hardcoded name vector broke when 19 names met 18 rows).
      names(players_df_list_ext) <- player_df_list_ext_names
      players_df_list_ext <- players_df_list_ext[sapply(players_df_list_ext, function(x) nrow(x) > 0)]
      
      players_df_list_final <- c(players_df_list, players_df_list_ext)
      
      players_df_list_final <- players_df_list_final[sapply(players_df_list_final, function(x) nrow(x) > 0)]
      
      
      teams_df_list <- purrr::map(1:nrow(categories$items[[2]]), function(x){
        df <- categories$items[[2]][x,] %>% 
          tidyr::unnest("teamstats") %>%
          data.frame(stringsAsFactors = F) %>%
          as_tibble()
        
        return(df)
      })
      teams_df_list_names <- categories$items[[2]]$name
      names(teams_df_list) <- teams_df_list_names
      teams_df_list <- teams_df_list[sapply(teams_df_list, function(x) nrow(x) > 0)]

      teams_df_list_ext <- purrr::map(1:nrow(categories$items[[3]]), function(x){
        df <- categories$items[[3]][x,] %>% 
          tidyr::unnest("teamstats") %>%
          data.frame(stringsAsFactors = F) %>%
          as_tibble() %>% 
          dplyr::select(-dplyr::any_of(c("playerstats")))
        return(df)
      })
      
      names(teams_df_list_ext) <- player_df_list_ext_names
      teams_df_list_ext <- teams_df_list_ext[sapply(teams_df_list_ext, function(x) nrow(x) > 0)]
      
      teams_df_list_final <- c(teams_df_list, teams_df_list_ext)
      teams_df_list_final <- teams_df_list_final[sapply(teams_df_list_final, function(x) nrow(x) > 0)]
      
      if(tolower(player_or_team) == "player"){
        df_list <- players_df_list_final
      } else if(tolower(player_or_team) == "team"){
        df_list <- teams_df_list_final
      }
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no homepage widget data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}



#' **Get WNBA Stats API Leaders Tiles**
#' @name wnba_leaderstiles
NULL
#' @title
#' **Get WNBA Stats API Leaders Tiles**
#' @rdname wnba_leaderstiles
#' @author Saiem Gilani
#' @param game_scope Game Scope - Season, Last 10, ,Yesterday, Finals
#' @param season Season - format 2020-21
#' @param season_type Season Type - Regular Season, Playoffs
#' @param player_or_team Player or Team
#' @param player_scope Player Scope - All Players, Rookies
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param stat Stat - PTS, REB, AST, FG_PCT, FT_PCT, FG3_PCT, STL, BLK
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: AllTimeSeasonHigh, LastSeasonHigh, 
#' LeadersTiles, LowSeasonHigh,
#'
#'    **LeadersTiles**
#'
#'
#'    Columns as documented in the shared [wnba_homepagev2_home_page_stat1_schema] table.
#'
#'    **AllTimeSeasonHigh**
#'
#'
#'    |col_name          |types     |description                                     |
#'    |:-----------------|:---------|:-----------------------------------------------|
#'    |TEAM_ID           |character |Unique team identifier.                         |
#'    |TEAM_ABBREVIATION |character |Short team abbreviation (e.g. 'LAS').           |
#'    |TEAM_NAME         |character |Full team display name (e.g. 'Las Vegas Aces'). |
#'    |SEASON_YEAR       |character |Season year string ('YYYY-YY' format).          |
#'    |PTS               |character |Points scored.                                  |
#'
#'    **LastSeasonHigh**
#'
#'
#'    Columns as documented in the shared [wnba_homepagev2_home_page_stat1_schema] table.
#'
#'    **LowSeasonHigh**
#'
#'
#'    Same columns as the **AllTimeSeasonHigh** table above.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @keywords internal
#' @export
#' @details
#' ```r
#'   wnba_leaderstiles(league_id = '10', player_or_team = "Player")
#'   wnba_leaderstiles(league_id = '10', player_or_team = "Team")
#' ```

wnba_leaderstiles <- function(
    league_id = '10',
    game_scope = 'Season',
    player_or_team = 'Team',
    player_scope = 'All Players',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    stat = 'PTS',
    ...){
  .args <- .capture_args()

  lifecycle::deprecate_stop(
    when = "2.1.0",
    what = "wnba_leaderstiles()",
    with = "wnba_homepagewidget()"
  )
  
  # player_scope <- gsub(' ','+',player_scope)
  # # season_type <- gsub(' ','+',season_type)
  # stat <- gsub(' ','+',stat)
  # version <- "leaderstiles"
  # endpoint <- wnba_endpoint(version)
  # full_url <- endpoint
  # 
  # params <- list(
  #   GameScope = game_scope,
  #   LeagueID = league_id,
  #   PlayerOrTeam = player_or_team,
  #   PlayerScope = player_scope,
  #   Season = season,
  #   SeasonType = season_type,
  #   Stat = stat
  # )
  # 
  # tryCatch(
  #   expr = {
  #     
  #     resp <- request_with_proxy(url = full_url, params = params, ...)
  #     
  #     df_list <- wnba_stats_map_result_sets(resp)
  #     
  #   },
  #   error = function(e) {
  #     cli::cli_alert_danger("{Sys.time()}: Invalid arguments or no leaders tiles data for {season} available!")
  #     cli::cli_alert_danger("Error:\n{e}")
  #   },
  #   warning = function(w) {
  #     cli::cli_alert_warning("{Sys.time()}: Warning:\n{w}")
  #   },
  #   finally = {
  #   }
  # )
}


#' **Get WNBA Stats API League Leaders**
#' @name wnba_leagueleaders
NULL
#' @title
#' **Get WNBA Stats API League Leaders**
#' @rdname wnba_leagueleaders
#' @author Saiem Gilani
#' @param active_flag Active Flag
#' @param season Season - format 2020-21
#' @param season_type Season Type - Regular Season, Playoffs
#' @param per_mode Per Mode - Totals, PerGame, Per48
#' @param scope Scope - RS, S, Rookies
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param stat_category Stat Category: PTS, REB, AST, FG_PCT, FT_PCT, FG3_PCT, STL, BLK
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: LeagueLeaders
#'
#'    **LeagueLeaders**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       RANK \tab character \tab Whether to include statistical ranks in the returned table. \cr
#'       PLAYER \tab character \tab Player name. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM \tab character \tab Team-side label or team identifier. \cr
#'       GP \tab character \tab Games played. \cr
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
#'       TOV \tab character \tab Turnovers. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       EFF \tab character \tab Efficiency, the box-score sum of positive stats minus missed shots and turnovers. \cr
#'       AST_TOV \tab character \tab Assists per turnover. \cr
#'       STL_TOV \tab character \tab Steals per turnover. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA Leaders Functions
#' @details
#' ```r
#'  wnba_leagueleaders(league_id = '10')
#' ```

wnba_leagueleaders <- function(
    active_flag = '',
    league_id = '10',
    per_mode = 'Totals',
    scope = 'S',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    stat_category = 'PTS',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  scope <- gsub(' ','+',scope)
  # season_type <- gsub(' ','+',season_type)
  stat_category <- gsub(' ','+',stat_category)
  version <- "leagueleaders"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    ActiveFlag = active_flag,
    LeagueID = league_id,
    PerMode = per_mode,
    Scope = scope,
    Season = season,
    SeasonType = season_type,
    StatCategory = stat_category
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_leagueleaders", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no league leaders data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Shot Quality Leaders**
#' @name wnba_shotqualityleaders
NULL
#' @title
#' **Get WNBA Stats API Shot Quality Leaders**
#' @rdname wnba_shotqualityleaders
#' @author Saiem Gilani
#' @description
#' Player-season shot quality from the "Inside the Game" pages on WNBA.com
#' (`stats.wnba.com/stats/shotqualityleaders`): the average shot quality of a
#' player's attempts, made and missed, by two and three, field-goal percentage
#' against the expected rate, and the average defender context of the shots,
#' each with the player's rank.
#'
#' The data starts with the 2025 season (2023 and 2024 return HTTP 500). A
#' season with no rows gives a 0-row tibble with no columns.
#' @param league_id League - default: '10'.
#' @param season Season - 4-digit year (e.g. 2025); default: [most_recent_wnba_season()].
#'   2025 is the first season with data. The default moves to the new year on
#'   May 1, before that season has any games.
#' @param season_type Season Type - Regular Season, Playoffs
#' @param team_id Team ID - default: '0' (all teams; '' or NULL also mean all). A WNBA team ID (e.g.
#'   '1611661321') keeps that team's players.
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: ShotQualityLeaders
#'
#'    **ShotQualityLeaders**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       playerid \tab character \tab Unique player identifier. \cr
#'       firstname \tab character \tab Player first name. \cr
#'       lastname \tab character \tab Player last name. \cr
#'       playername \tab character \tab Player full name. \cr
#'       jerseynum \tab character \tab Jersey number. \cr
#'       position \tab character \tab Listed position (e.g. 'G', 'F-C'). \cr
#'       teamid \tab character \tab Unique team identifier. \cr
#'       teamcity \tab character \tab Team city. \cr
#'       teamname \tab character \tab Team nickname. \cr
#'       teamabbreviation \tab character \tab Short team abbreviation (e.g. 'LVA'). \cr
#'       avgshotquality \tab character \tab Average shot quality of all the player's field-goal attempts (0-1). \cr
#'       avgmadeshotquality \tab character \tab Average shot quality of made field goals. \cr
#'       avgmissedshotquality \tab character \tab Average shot quality of missed field goals. \cr
#'       minshotqualityonmake \tab character \tab Lowest shot quality of a made field goal. \cr
#'       avgshotquality2pt \tab character \tab Average shot quality of two-point attempts. \cr
#'       avgmadeshotquality2pt \tab character \tab Average shot quality of made two-pointers. \cr
#'       avgmissedshotquality2pt \tab character \tab Average shot quality of missed two-pointers. \cr
#'       avgshotquality3pt \tab character \tab Average shot quality of three-point attempts. \cr
#'       avgmadeshotquality3pt \tab character \tab Average shot quality of made three-pointers. \cr
#'       avgmissedshotquality3pt \tab character \tab Average shot quality of missed three-pointers. \cr
#'       fg2m \tab character \tab Two-point field goals made. \cr
#'       fg2m_rank \tab character \tab Rank in fg2m. \cr
#'       fg2a \tab character \tab Two-point field goal attempts. \cr
#'       fg2a_rank \tab character \tab Rank in fg2a. \cr
#'       fg3m \tab character \tab Three-point field goals made. \cr
#'       fg3m_rank \tab character \tab Rank in fg3m. \cr
#'       fg3a \tab character \tab Three-point field goal attempts. \cr
#'       fg3a_rank \tab character \tab Rank in fg3a. \cr
#'       fgm \tab character \tab Field goals made. \cr
#'       fgm_rank \tab character \tab Rank in fgm. \cr
#'       fga \tab character \tab Field goal attempts. \cr
#'       fga_rank \tab character \tab Rank in fga. \cr
#'       fgpct \tab character \tab Field goal percentage (0-1). \cr
#'       fgpctaboveexpected \tab character \tab Field goal percentage minus the rate expected from shot quality. \cr
#'       fg3pct \tab character \tab Three-point field goal percentage (0-1). \cr
#'       fg3pctaboveexpected \tab character \tab Three-point percentage minus the rate expected from shot quality. \cr
#'       avgdefensivehandheight \tab character \tab Average defensive hand height on the player's shots, in the API's tracking units. \cr
#'       avgdefenderballdistance \tab character \tab Average defender-to-ball distance on the player's shots, in the API's tracking units. \cr
#'       avgshooterspeed \tab character \tab Average shooter speed on the player's shots, in the API's tracking units. \cr
#'       avgrotationdegrees \tab character \tab Average rotation on the player's shots, in degrees, as the API publishes it. \cr
#'       avgdefenderpressurescore \tab character \tab Average defender pressure score on the player's shots. \cr
#'       avgshotquality_rank \tab character \tab Rank in avgshotquality. \cr
#'       avgmadeshotquality_rank \tab character \tab Rank in avgmadeshotquality. \cr
#'       avgmissedshotquality_rank \tab character \tab Rank in avgmissedshotquality. \cr
#'       minshotqualityonmake_rank \tab character \tab Rank in minshotqualityonmake. \cr
#'       avgshotquality2pt_rank \tab character \tab Rank in avgshotquality2pt. \cr
#'       avgmadeshotquality2pt_rank \tab character \tab Rank in avgmadeshotquality2pt. \cr
#'       avgmissedshotquality2pt_rank \tab character \tab Rank in avgmissedshotquality2pt. \cr
#'       avgshotquality3pt_rank \tab character \tab Rank in avgshotquality3pt. \cr
#'       avgmadeshotquality3pt_rank \tab character \tab Rank in avgmadeshotquality3pt. \cr
#'       avgmissedshotquality3pt_rank \tab character \tab Rank in avgmissedshotquality3pt. \cr
#'       fgpct_rank \tab character \tab Rank in fgpct. \cr
#'       fgpctaboveexpected_rank \tab character \tab Rank in fgpctaboveexpected. \cr
#'       fg3pct_rank \tab character \tab Rank in fg3pct. \cr
#'       fg3pctaboveexpected_rank \tab character \tab Rank in fg3pctaboveexpected. \cr
#'       avgdefensivehandheight_rank \tab character \tab Rank in avgdefensivehandheight. \cr
#'       avgdefenderballdistance_rank \tab character \tab Rank in avgdefenderballdistance. \cr
#'       avgshooterspeed_rank \tab character \tab Rank in avgshooterspeed. \cr
#'       avgrotationdegrees_rank \tab character \tab Rank in avgrotationdegrees. \cr
#'       avgdefenderpressurescore_rank \tab character \tab Rank in avgdefenderpressurescore. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @export
#' @family WNBA Leaders Functions
#' @details
#' Only qualified players are returned: the API applies a minimum server-side,
#' no query parameter lifts it, and a `team_id` filter keeps the same cut.
#'
#' ```r
#'  wnba_shotqualityleaders(season = 2025)
#'  wnba_shotqualityleaders(season = 2025, season_type = "Playoffs")
#' ```

wnba_shotqualityleaders <- function(
    league_id = '10',
    season = most_recent_wnba_season(),
    season_type = 'Regular Season',
    team_id = '0',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  version <- "shotqualityleaders"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    Season = season,
    SeasonType = season_type,
    # NULL or '' means all teams: shotqualityleaders answers an empty TeamID with HTTP 400
    TeamID = if (!length(team_id) || !nzchar(team_id[[1]])) '0' else team_id
  )

  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_shotqualityleaders", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      df_list <- list(ShotQualityLeaders = .wnba_itg_rows(
        resp, "shots", "Shot Quality Leaders from WNBA.com"))

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments, or no shot quality leaders data for {season} (the endpoint starts in 2025)!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Gravity Leaders**
#' @name wnba_gravityleaders
NULL
#' @title
#' **Get WNBA Stats API Gravity Leaders**
#' @rdname wnba_gravityleaders
#' @author Saiem Gilani
#' @description
#' Player-season gravity from the "Inside the Game" pages on WNBA.com
#' (`stats.wnba.com/stats/gravityleaders`): how much a player draws the
#' defense, in total and split on/off the ball and perimeter/interior, with
#' the tracking frames behind each score and the player's per-game box line.
#'
#' The data starts with the 2025 season (2023 and 2024 return HTTP 500). A
#' season with no rows gives a 0-row tibble with no columns.
#' @param league_id League - default: '10'.
#' @param season Season - 4-digit year (e.g. 2025); default: [most_recent_wnba_season()].
#'   2025 is the first season with data. The default moves to the new year on
#'   May 1, before that season has any games.
#' @param season_type Season Type - Regular Season, Playoffs
#' @param team_id Team ID - default: '0' (all teams; '' or NULL also mean all). A WNBA team ID (e.g.
#'   '1611661321') keeps that team's players.
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a named list of data frames: GravityLeaders
#'
#'    **GravityLeaders**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       playerid \tab character \tab Unique player identifier. \cr
#'       firstname \tab character \tab Player first name. \cr
#'       lastname \tab character \tab Player last name. \cr
#'       jerseynum \tab character \tab Jersey number. \cr
#'       teamid \tab character \tab Unique team identifier. \cr
#'       teamabbreviation \tab character \tab Short team abbreviation (e.g. 'LVA'). \cr
#'       teamname \tab character \tab Team nickname. \cr
#'       teamcity \tab character \tab Team city. \cr
#'       frames \tab character \tab Tracking frames behind the gravity score. \cr
#'       gravityscore \tab character \tab Gravity score. \cr
#'       avggravityscore \tab character \tab Average gravity score. \cr
#'       onballperimeterframes \tab character \tab Tracking frames with the player on the ball on the perimeter. \cr
#'       onballperimetergravityscore \tab character \tab Gravity score on the ball on the perimeter. \cr
#'       avgonballperimetergravityscore \tab character \tab Average gravity score on the ball on the perimeter. \cr
#'       offballperimeterframes \tab character \tab Tracking frames with the player off the ball on the perimeter. \cr
#'       offballperimetergravityscore \tab character \tab Gravity score off the ball on the perimeter. \cr
#'       avgoffballperimetergravityscore \tab character \tab Average gravity score off the ball on the perimeter. \cr
#'       onballinteriorframes \tab character \tab Tracking frames with the player on the ball in the interior. \cr
#'       onballinteriorgravityscore \tab character \tab Gravity score on the ball in the interior. \cr
#'       avgonballinteriorgravityscore \tab character \tab Average gravity score on the ball in the interior. \cr
#'       offballinteriorframes \tab character \tab Tracking frames with the player off the ball in the interior. \cr
#'       offballinteriorgravityscore \tab character \tab Gravity score off the ball in the interior. \cr
#'       avgoffballinteriorgravityscore \tab character \tab Average gravity score off the ball in the interior. \cr
#'       gamesplayed \tab character \tab Games played. \cr
#'       minutes \tab character \tab Minutes per game. \cr
#'       pts \tab character \tab Points per game. \cr
#'       reb \tab character \tab Rebounds per game. \cr
#'       ast \tab character \tab Assists per game. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @export
#' @family WNBA Leaders Functions
#' @details
#' Only qualified players are returned: the API applies a minimum server-side,
#' no query parameter lifts it, and a `team_id` filter keeps the same cut.
#'
#' ```r
#'  wnba_gravityleaders(season = 2025)
#'  wnba_gravityleaders(season = 2025, team_id = "1611661321")
#' ```

wnba_gravityleaders <- function(
    league_id = '10',
    season = most_recent_wnba_season(),
    season_type = 'Regular Season',
    team_id = '0',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  version <- "gravityleaders"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint

  params <- list(
    LeagueID = league_id,
    Season = season,
    SeasonType = season_type,
    TeamID = if (!length(team_id) || !nzchar(team_id[[1]])) '0' else team_id
  )

  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_gravityleaders", {

      resp <- request_with_proxy(url = full_url, params = params, ...)

      df_list <- list(GravityLeaders = .wnba_itg_rows(
        resp, "leaders", "Gravity Leaders from WNBA.com"))

    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments, or no gravity leaders data for {season} (the endpoint starts in 2025)!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' Rows of an "Inside the Game" leaders response as a tibble
#'
#' These endpoints answer `{"params": {...}, "<key>": [ {...}, ... ]}` rather
#' than `resultSets`. Every column is kept as character, names cleaned to
#' snake case; an empty array gives a 0-row tibble, a missing one an error.
#' @param resp A response parsed by `jsonlite::fromJSON()`.
#' @param key The name of the rows array (`"shots"`, `"leaders"`).
#' @param type Label passed to `make_wehoop_data()`.
#' @keywords internal
#' @noRd
.wnba_itg_rows <- function(resp, key, type) {
  if (!key %in% names(resp)) {
    cli::cli_abort("The response has no {.field {key}} array.")
  }
  rows <- resp[[key]]
  if (length(rows) == 0L) rows <- dplyr::tibble()
  rows %>%
    dplyr::as_tibble() %>%
    dplyr::mutate(dplyr::across(dplyr::everything(), as.character)) %>%
    janitor::clean_names() %>%
    make_wehoop_data(type, Sys.time())
}


# #' **Get WNBA Stats API Defense Hub**
# #' @name wnba_defensehub
# NULL
# #' @title
# #' **Get WNBA Stats API Defense Hub**
# #' @rdname wnba_defensehub
# #' @author Saiem Gilani
# #' @param game_scope Game Scope - Season, Last 10, ,Yesterday, Finals
# #' @param season Season - format 2020-21
# #' @param season_type Season Type - Regular Season, Playoffs
# #' @param player_or_team Player or Team
# #' @param player_scope Player Scope - All Players, Rookies
# #' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
# #' @param ... Additional arguments passed to an underlying function like httr.
# #' @return Returns a named list of data frames: DefenseHubStat1, DefenseHubStat10, DefenseHubStat2, DefenseHubStat3, DefenseHubStat4, DefenseHubStat5, DefenseHubStat6,
# #' DefenseHubStat7, DefenseHubStat8, DefenseHubStat9
# #' @importFrom jsonlite fromJSON toJSON
# #' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
# #' @import rvest
# #' @export
# #' @family WNBA Leaders Functions
# #' @details
# #' (Possibly Deprecated)
# #' ```r
# #'  wnba_defensehub(league_id = '10', player_or_team = "Player")
# #'  wnba_defensehub(league_id = '10', player_or_team = "Team")
# #' ```
# 
# wnba_defensehub <- function(
    #     league_id = '10',
#     game_scope = 'Season',
#     player_or_team = 'Team',
#     player_scope = 'All Players',
#     season = most_recent_wnba_season() - 1,
#     season_type = 'Regular Season',
#     ...){
#   
#   player_scope <- gsub(' ','+',player_scope)
#   # season_type <- gsub(' ','+',season_type)
#   version <- "defensehub"
#   endpoint <- wnba_endpoint(version)
#   full_url <- endpoint
#   
#   params <- list(
#     GameScope = game_scope,
#     LeagueID = league_id,
#     PlayerOrTeam = player_or_team,
#     PlayerScope = player_scope,
#     Season = season,
#     SeasonType = season_type
#   )
#   
#   tryCatch(
#     expr = {
#       
#       resp <- request_with_proxy(url = full_url, params = params, ...)
#       
#       df_list <- wnba_stats_map_result_sets(resp)
#       
#     },
#     error = function(e) {
#       cli::cli_alert_danger("{Sys.time()}: Invalid arguments or no defense hub data for {season} available!")
#     },
#     warning = function(w) {
#     },
#     finally = {
#     }
#   )
#   return(df_list)
# }
