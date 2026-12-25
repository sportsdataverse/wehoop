
#' **Get WNBA Stats API Player Index**
#' @name wnba_playerindex
NULL
#' @title
#' **Get WNBA Stats API Player Index**
#' @rdname wnba_playerindex
#' @author Saiem Gilani
#' @param college Player College
#' @param country Player Country
#' @param draft_pick Draft Pick
#' @param draft_round Draft Round
#' @param draft_year Draft Year
#' @param height Player Height
#' @param historical Whether to include only current players (0) or all historical (1).
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param season Season - format 2020-21
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param team_id Team ID. Default: 0 (all teams).
#' @param weight Player weight
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: PlayerIndex
#'
#'    **PlayerIndex**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       PERSON_ID \tab character \tab Unique player identifier (V3 endpoints). \cr
#'       PLAYER_LAST_NAME \tab character \tab Player's last name. \cr
#'       PLAYER_FIRST_NAME \tab character \tab Player's first name. \cr
#'       PLAYER_SLUG \tab character \tab URL-safe player identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_SLUG \tab character \tab URL-safe team identifier (e.g. 'lasvegas-aces' / 'aces'). \cr
#'       IS_DEFUNCT \tab character \tab 1 when the player's team no longer exists, otherwise 0. \cr
#'       TEAM_CITY \tab character \tab Team city or region (e.g. 'Las Vegas'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       JERSEY_NUMBER \tab character \tab Jersey number, as text. \cr
#'       POSITION \tab character \tab Listed roster position (G, F, C, etc.). \cr
#'       HEIGHT \tab character \tab Player height (string e.g. '6-2' or inches). \cr
#'       WEIGHT \tab character \tab Player weight in pounds. \cr
#'       COLLEGE \tab character \tab College or school attended. \cr
#'       COUNTRY \tab character \tab Country (full name or code). \cr
#'       DRAFT_YEAR \tab character \tab Draft year (4-digit). \cr
#'       DRAFT_ROUND \tab character \tab Round of the draft selection. \cr
#'       DRAFT_NUMBER \tab character \tab Overall pick at which the player was drafted. \cr
#'       ROSTER_STATUS \tab character \tab 1 when the player is on a current roster, otherwise empty. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       REB \tab character \tab Total rebounds. \cr
#'       AST \tab character \tab Assists. \cr
#'       STATS_TIMEFRAME \tab character \tab Period the stats in the row cover, such as "Season". \cr
#'       FROM_YEAR \tab character \tab First season the player appeared in. \cr
#'       TO_YEAR \tab character \tab Most recent season the player appeared in. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'   wnba_playerindex()
#' ```
wnba_playerindex <- function(
    college = '',
    country = '',
    draft_pick = '',
    draft_round = '',
    draft_year = '',
    height = '',
    historical = 1,
    league_id = '10',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    team_id = '0',
    weight = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playerindex"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    College = college,
    Country = country,
    DraftPick = draft_pick,
    DraftRound = draft_round,
    DraftYear = draft_year,
    Height = height,
    Historical = historical,
    LeagueID = league_id,
    Season = season,
    SeasonType = season_type,
    TeamID = team_id,
    Weight = weight
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerindex", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player index data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' **Get WNBA Stats API Player Head-shot**
#' @name wnba_playerheadshot
NULL
#' @title
#' **Get WNBA Stats API Player Head-shot**
#' @rdname wnba_playerheadshot
#' @author Saiem Gilani
#' @param player_id Player ID
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Returns a url of the png for the player_id selected
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'  wnba_playerheadshot(player_id = '1628932')
#' ```
wnba_playerheadshot <- function(
    player_id = '1628932',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  endpoint <- "https://cdn.wnba.com/headshots/wnba/latest/260x190/"
  
  full_url <- paste0(endpoint, player_id,".png")
  
  resp <- NULL

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerheadshot", {
      resp <- full_url
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player headshot for {player_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(resp)
}

#' **Get WNBA Stats API Player Awards**
#' @name wnba_playerawards
NULL
#' @title
#' **Get WNBA Stats API Player Awards**
#' @rdname wnba_playerawards
#' @author Saiem Gilani
#' @param player_id Player ID
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: PlayerAwards
#'
#'    **PlayerAwards**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       PERSON_ID \tab character \tab Unique player identifier (V3 endpoints). \cr
#'       FIRST_NAME \tab character \tab Player's first name. \cr
#'       LAST_NAME \tab character \tab Player's last name. \cr
#'       TEAM \tab character \tab Team-side label or team identifier. \cr
#'       DESCRIPTION \tab character \tab Long-form description text. \cr
#'       ALL_NBA_TEAM_NUMBER \tab character \tab Team the player was named to (1 = first team, 2 = second team), for all-league style awards. \cr
#'       SEASON \tab character \tab Season identifier (4-digit year or 'YYYY-YY' string). \cr
#'       MONTH \tab character \tab Month number. \cr
#'       WEEK \tab character \tab Week number within the season. \cr
#'       CONFERENCE \tab character \tab Filter players or teams by conference. \cr
#'       TYPE \tab character \tab Record type / category. \cr
#'       SUBTYPE1 \tab character \tab First code or label the API gives for the kind of award; often blank. \cr
#'       SUBTYPE2 \tab character \tab Second code or label for the kind of award; often blank. \cr
#'       SUBTYPE3 \tab character \tab Third code or label for the kind of award; often blank. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' Player Awards page on stats.wnba.com: \code{stats.wnba.com/player/1628932/career/}
#' ```r
#'  wnba_playerawards(player_id = '1628932')
#' ```
wnba_playerawards <- function(
    player_id,
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "playerawards"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    PlayerID = player_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerawards", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player awards data for {player_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' **Get WNBA Stats API Player Career By College**
#' @name wnba_playercareerbycollege
NULL
#' @title
#' **Get WNBA Stats API Player Career By College**
#' @rdname wnba_playercareerbycollege
#' @author Saiem Gilani
#' @param college College Name
#' @param season Season - format 2020-21
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param per_mode Per Mode - PerGame, Totals
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: PlayerCareerByCollege
#'
#'    **PlayerCareerByCollege**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       COLLEGE \tab character \tab College or school attended. \cr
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
#'       TOV \tab character \tab Turnovers. \cr
#'       STL \tab character \tab Steals. \cr
#'       BLK \tab character \tab Blocks. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PTS \tab character \tab Points scored. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'   wnba_playercareerbycollege(college = 'Florida State', per_mode = 'PerGame')
#' ```
wnba_playercareerbycollege <- function(
    college = 'Florida State',
    league_id = '10',
    per_mode = 'Totals',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  lifecycle::deprecate_stop(
    when = "3.0.0",
    what = "wnba_playercareerbycollege()",
    details = "No direct replacement is available in wehoop for this unstable endpoint. Consider using `wnba_playercareerbycollegerollup()` or `wnba_leaguedashplayerbiostats()` for aggregated career stats by college instead."
  )

  # college <- gsub(' ', '+', college)
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playercareerbycollege"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    College = college,
    LeagueID = league_id,
    PerMode = per_mode,
    Season = season,
    SeasonType = season_type
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playercareerbycollege", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or player careers by college data for {player_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Player Career By College Rollup**
#' @name wnba_playercareerbycollegerollup
NULL
#' @title
#' **Get WNBA Stats API Player Career By College Rollup**
#' @rdname wnba_playercareerbycollegerollup
#' @author Saiem Gilani
#' @param season Season - format 2020-21
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param per_mode Per Mode - PerGame, Totals
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: East, Midwest, South, West
#'
#'    **East**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       REGION \tab character \tab Region label. \cr
#'       SEED \tab character \tab Tournament seed. \cr
#'       COLLEGE \tab character \tab College or school attended. \cr
#'       PLAYERS \tab character \tab Number of players from the college. \cr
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
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **South**
#'
#'
#'    Same columns as the **East** table above.
#'
#'    **Midwest**
#'
#'
#'    Same columns as the **East** table above.
#'
#'    **West**
#'
#'
#'    Same columns as the **East** table above.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'  wnba_playercareerbycollegerollup(per_mode = 'Totals')
#' ```
wnba_playercareerbycollegerollup <- function(
    league_id = '10',
    per_mode = 'Totals',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playercareerbycollegerollup"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    PerMode = per_mode,
    Season = season,
    SeasonType = season_type
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playercareerbycollegerollup", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or player careers by college rollup data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Player Career Stats**
#' @name wnba_playercareerstats
NULL
#' @title
#' **Get WNBA Stats API Player Career Stats**
#' @rdname wnba_playercareerstats
#' @author Saiem Gilani
#' @param player_id Player ID
#' @param per_mode Per Mode - PerGame, Totals
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: CareerTotalsAllStarSeason,
#' CareerTotalsCollegeSeason, CareerTotalsPostSeason,
#' CareerTotalsRegularSeason, SeasonRankingsPostSeason,
#' SeasonRankingsRegularSeason, SeasonTotalsAllStarSeason, SeasonTotalsCollegeSeason,
#' SeasonTotalsPostSeason, SeasonTotalsRegularSeason
#'
#'    **SeasonTotalsRegularSeason**
#'
#'
#'    Columns as documented in the shared [wnba_playercareerstats_season_totals_schema] table.
#'
#'    **CareerTotalsRegularSeason**
#'
#'
#'    |col_name  |types     |description                              |
#'    |:---------|:---------|:----------------------------------------|
#'    |PLAYER_ID |character |Unique player identifier.                |
#'    |LEAGUE_ID |character |League identifier ('10' = WNBA).         |
#'    |Team_ID   |character |Unique team identifier.                  |
#'    |GP        |character |Games played.                            |
#'    |GS        |character |Games started.                           |
#'    |MIN       |character |Minutes played.                          |
#'    |FGM       |character |Field goals made.                        |
#'    |FGA       |character |Field goal attempts.                     |
#'    |FG_PCT    |character |Field goal percentage (0-1).             |
#'    |FG3M      |character |Three-point field goals made.            |
#'    |FG3A      |character |Three-point field goal attempts.         |
#'    |FG3_PCT   |character |Three-point field goal percentage (0-1). |
#'    |FTM       |character |Free throws made.                        |
#'    |FTA       |character |Free throw attempts.                     |
#'    |FT_PCT    |character |Free throw percentage (0-1).             |
#'    |OREB      |character |Offensive rebounds.                      |
#'    |DREB      |character |Defensive rebounds.                      |
#'    |REB       |character |Total rebounds.                          |
#'    |AST       |character |Assists.                                 |
#'    |STL       |character |Steals.                                  |
#'    |BLK       |character |Blocks.                                  |
#'    |TOV       |character |Turnovers.                               |
#'    |PF        |character |Personal fouls.                          |
#'    |PTS       |character |Points scored.                           |
#'
#'    **SeasonTotalsPostSeason**
#'
#'
#'    Columns as documented in the shared [wnba_playercareerstats_season_totals_schema] table.
#'
#'    **CareerTotalsPostSeason**
#'
#'
#'    Same columns as the **CareerTotalsRegularSeason** table above.
#'
#'    **SeasonTotalsAllStarSeason**
#'
#'
#'    Columns as documented in the shared [wnba_playercareerstats_season_totals_schema] table.
#'
#'    **CareerTotalsAllStarSeason**
#'
#'
#'    Same columns as the **CareerTotalsRegularSeason** table above.
#'
#'    **SeasonTotalsCollegeSeason**
#'
#'    **CareerTotalsCollegeSeason**
#'
#'    **SeasonTotalsShowcaseSeason**
#'
#'    **CareerTotalsShowcaseSeason**
#'
#'    **SeasonRankingsRegularSeason**
#'
#'
#'    Columns as documented in the shared [wnba_playercareerstats_season_rankings_schema] table.
#'
#'    **SeasonRankingsPostSeason**
#'
#'
#'    Columns as documented in the shared [wnba_playercareerstats_season_rankings_schema] table.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'   wnba_playercareerstats(player_id = '1628932')
#' ```
wnba_playercareerstats <- function(
    league_id = '10',
    per_mode = 'Totals',
    player_id = '1628932',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "playercareerstats"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    PerMode = per_mode,
    PlayerID = player_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playercareerstats", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or player career stats data for {player_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' **Get WNBA Stats API FanDuel Player Infographic**
#' @name wnba_infographicfanduelplayer
NULL
#' @title
#' **Get WNBA Stats API FanDuel Player Infographic**
#' @rdname wnba_infographicfanduelplayer
#' @author Saiem Gilani
#' @param game_id game_id
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: FanDuelPlayer
#'
#'    **FanDuelPlayer**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       JERSEY_NUM \tab character \tab Jersey number worn by the player. \cr
#'       PLAYER_POSITION \tab character \tab Player position, such as "G", "F" or "F-G". \cr
#'       LOCATION \tab character \tab Filter results by game location. \cr
#'       FAN_DUEL_PTS \tab character \tab FanDuel fantasy points. \cr
#'       NBA_FANTASY_PTS \tab character \tab Fantasy points under the NBA's fantasy scoring. \cr
#'       USG_PCT \tab character \tab Usage percentage (0-1). \cr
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
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @family WNBA Fantasy Functions
#' @details
#' ```r
#'  wnba_infographicfanduelplayer(game_id = "1022200034")
#' ```
wnba_infographicfanduelplayer <- function(
    game_id,
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  version <- "infographicfanduelplayer"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    GameID = game_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_infographicfanduelplayer", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no FanDuel player infographic data for {game_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' **Get WNBA Stats API Player Fantasy Profile**
#' @name wnba_playerfantasyprofile
NULL
#' @title
#' **Get WNBA Stats API Player Fantasy Profile**
#' @rdname wnba_playerfantasyprofile
#' @author Saiem Gilani
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param measure_type measure_type
#' @param player_id Player ID
#' @param per_mode Per Mode - PerGame, Totals
#' @param pace_adjust Pace Adjustment - Y/N
#' @param plus_minus Plus Minus - Y/N
#' @param rank Rank - Y/N
#' @param season Season - format 2020-21
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: DaysRestModified, LastNGames, Location, Opponent, Overall
#'
#'    **Overall**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GROUP_SET \tab character \tab Name of the split, "Overall". \cr
#'       GROUP_VALUE \tab character \tab Season the row covers, such as "2023". \cr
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
#'       DD2 \tab character \tab Number of double-doubles. \cr
#'       TD3 \tab character \tab Number of triple-doubles. \cr
#'       FAN_DUEL_PTS \tab character \tab FanDuel fantasy points. \cr
#'       NBA_FANTASY_PTS \tab character \tab Fantasy points under the NBA's fantasy scoring. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **Location**
#'
#'
#'    Same columns as the **Overall** table above.
#'
#'    **LastNGames**
#'
#'
#'    Same columns as the **Overall** table above.
#'
#'    **DaysRestModified**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GROUP_SET \tab character \tab Name of the split, "Days Rest". \cr
#'       GROUP_VALUE \tab character \tab Days of rest before the game, such as "0 Days Rest". \cr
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
#'       BLKA \tab character \tab Shots by the player that opponents blocked. \cr
#'       PF \tab character \tab Personal fouls. \cr
#'       PFD \tab character \tab Personal fouls drawn. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       PLUS_MINUS \tab character \tab Plus/minus point differential while on court. \cr
#'       DD2 \tab character \tab Number of double-doubles. \cr
#'       TD3 \tab character \tab Number of triple-doubles. \cr
#'       FAN_DUEL_PTS \tab character \tab FanDuel fantasy points. \cr
#'       NBA_FANTASY_PTS \tab character \tab Fantasy points under the NBA's fantasy scoring. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **Opponent**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GROUP_SET \tab character \tab Name of the split, "vs. Opponent". \cr
#'       GROUP_VALUE \tab character \tab Opponent the row covers, such as "Atlanta Dream". \cr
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
#'       DD2 \tab character \tab Number of double-doubles. \cr
#'       TD3 \tab character \tab Number of triple-doubles. \cr
#'       FAN_DUEL_PTS \tab character \tab FanDuel fantasy points. \cr
#'       NBA_FANTASY_PTS \tab character \tab Fantasy points under the NBA's fantasy scoring. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @family WNBA Fantasy Functions
#' @details
#' ```r
#'  wnba_playerfantasyprofile(player_id = '1628932')
#' ```
wnba_playerfantasyprofile <- function(
    league_id = '10',
    measure_type = 'Base',
    pace_adjust = 'N',
    per_mode = 'Totals',
    player_id = '1628932',
    plus_minus = 'N',
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playerfantasyprofile"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    MeasureType = measure_type,
    PaceAdjust = pace_adjust,
    PerMode = per_mode,
    PlayerID = player_id,
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonType = season_type
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerfantasyprofile", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player fantasy profile data for {player_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}



#' **Get WNBA Stats API Player Fantasy Profile Bar Graph**
#' @name wnba_playerfantasyprofilebargraph
NULL
#' @title
#' **Get WNBA Stats API Player Fantasy Profile Bar Graph**
#' @rdname wnba_playerfantasyprofilebargraph
#' @author Saiem Gilani
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param player_id Player ID
#' @param season Season - format 2020-21
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: LastFiveGamesAvg, SeasonAvg
#'
#'    **SeasonAvg**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       FAN_DUEL_PTS \tab character \tab FanDuel fantasy points. \cr
#'       NBA_FANTASY_PTS \tab character \tab Fantasy points under the NBA's fantasy scoring. \cr
#'       PTS \tab character \tab Points scored. \cr
#'       REB \tab character \tab Total rebounds. \cr
#'       AST \tab character \tab Assists. \cr
#'       FG3M \tab character \tab Three-point field goals made. \cr
#'       FT_PCT \tab character \tab Free throw percentage (0-1). \cr
#'       STL \tab character \tab Steals. \cr
#'       BLK \tab character \tab Blocks. \cr
#'       TOV \tab character \tab Turnovers. \cr
#'       FG_PCT \tab character \tab Field goal percentage (0-1). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **LastFiveGamesAvg**
#'
#'
#'    Same columns as the **SeasonAvg** table above.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @family WNBA Fantasy Functions
#' @details
#' ```r
#'   wnba_playerfantasyprofilebargraph(player_id = '1628932')
#' ```
wnba_playerfantasyprofilebargraph <- function(
    league_id = '10',
    player_id = '1628932',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playerfantasyprofilebargraph"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    PlayerID = player_id,
    Season = season,
    SeasonType = season_type
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerfantasyprofilebargraph", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player fantasy profile bar graph data for {player_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Player Estimated Metrics**
#' @name wnba_playerestimatedmetrics
NULL
#' @title
#' **Get WNBA Stats API Player Estimated Metrics**
#' @rdname wnba_playerestimatedmetrics
#' @author Saiem Gilani
#' @param season Season - format 2020-21
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: PlayerEstimatedMetrics
#'
#'    **PlayerEstimatedMetrics**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       GP \tab character \tab Games played. \cr
#'       W \tab character \tab Wins. \cr
#'       L \tab character \tab Losses. \cr
#'       W_PCT \tab character \tab Wins percentage (0-1 decimal). \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       E_OFF_RATING \tab character \tab Estimated points the team scored per 100 possessions with the player on the court. \cr
#'       E_DEF_RATING \tab character \tab Estimated points the team allowed per 100 possessions with the player on the court. \cr
#'       E_NET_RATING \tab character \tab Estimated net rating: offensive rating minus defensive rating. \cr
#'       E_AST_RATIO \tab character \tab Estimated assists per 100 possessions used. \cr
#'       E_OREB_PCT \tab character \tab Estimated share of available offensive rebounds grabbed (0-1). \cr
#'       E_DREB_PCT \tab character \tab Estimated share of available defensive rebounds grabbed (0-1). \cr
#'       E_REB_PCT \tab character \tab Estimated share of available rebounds grabbed (0-1). \cr
#'       E_TOV_PCT \tab character \tab Estimated turnovers per 100 possessions used. \cr
#'       E_USG_PCT \tab character \tab Estimated share of the team's possessions the player used while on the court (0-1). \cr
#'       E_PACE \tab character \tab Estimated team possessions per game with the player on the court. \cr
#'       GP_RANK \tab character \tab Rank by games played among the rows of this table (1 = most). \cr
#'       W_RANK \tab character \tab Rank by wins among the rows of this table (1 = most). \cr
#'       L_RANK \tab character \tab Rank by losses among the rows of this table (1 = fewest). \cr
#'       W_PCT_RANK \tab character \tab Rank by winning percentage among the rows of this table (1 = highest). \cr
#'       MIN_RANK \tab character \tab Rank by minutes among the rows of this table (1 = most). \cr
#'       E_OFF_RATING_RANK \tab character \tab Rank by estimated offensive rating among the rows of this table (1 = highest). \cr
#'       E_DEF_RATING_RANK \tab character \tab Rank by estimated defensive rating among the rows of this table (1 = lowest). \cr
#'       E_NET_RATING_RANK \tab character \tab Rank by estimated net rating among the rows of this table (1 = highest). \cr
#'       E_AST_RATIO_RANK \tab character \tab Rank by estimated assist ratio among the rows of this table (1 = highest). \cr
#'       E_OREB_PCT_RANK \tab character \tab Rank by estimated offensive rebound percentage among the rows of this table (1 = highest). \cr
#'       E_DREB_PCT_RANK \tab character \tab Rank by estimated defensive rebound percentage among the rows of this table (1 = highest). \cr
#'       E_REB_PCT_RANK \tab character \tab Rank by estimated rebound percentage among the rows of this table (1 = highest). \cr
#'       E_TOV_PCT_RANK \tab character \tab Rank by estimated turnover percentage among the rows of this table (1 = lowest). \cr
#'       E_USG_PCT_RANK \tab character \tab Rank by estimated usage percentage among the rows of this table (1 = highest). \cr
#'       E_PACE_RANK \tab character \tab Rank by estimated pace among the rows of this table (1 = highest). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'   wnba_playerestimatedmetrics()
#' ```
wnba_playerestimatedmetrics <- function(
    league_id = '10',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playerestimatedmetrics"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    Season = season,
    SeasonType = season_type
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerestimatedmetrics", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player estimated metrics data for {player_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Player Game Log**
#' @name wnba_playergamelog
NULL
#' @title
#' **Get WNBA Stats API Player Game Log**
#' @rdname wnba_playergamelog
#' @author Saiem Gilani
#' @param date_from date_from
#' @param date_to date_to
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param player_id Player ID
#' @param season Season - format 2020-21
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: PlayerGameLog
#'
#'    **PlayerGameLog**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       SEASON_ID \tab character \tab Unique season identifier. \cr
#'       Player_ID \tab character \tab Unique player identifier. \cr
#'       Game_ID \tab character \tab Unique game identifier. \cr
#'       GAME_DATE \tab character \tab Game date (YYYY-MM-DD). \cr
#'       MATCHUP \tab character \tab Matchup. \cr
#'       WL \tab character \tab Result of the game, "W" or "L". \cr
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
#'       PLUS_MINUS \tab character \tab Plus/minus point differential while on court. \cr
#'       VIDEO_AVAILABLE \tab character \tab Video available. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'   wnba_playergamelog(player_id = '1628932')
#' ```
wnba_playergamelog <- function(
    date_from = '',
    date_to = '',
    league_id = '10',
    player_id = '1628932',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playergamelog"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    DateFrom = date_from,
    DateTo = date_to,
    LeagueID = league_id,
    PlayerID = player_id,
    Season = season,
    SeasonType = season_type
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playergamelog", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player game log data for {player_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}

#' **Get WNBA Stats API Player Game Logs**
#' @name wnba_playergamelogs
NULL
#' @title
#' **Get WNBA Stats API Player Game Logs**
#' @rdname wnba_playergamelogs
#' @author Saiem Gilani
#' @param date_from date_from
#' @param date_to date_to
#' @param game_segment game_segment
#' @param last_n_games last_n_games
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param location location
#' @param measure_type measure_type
#' @param month month
#' @param opponent_team_id opponent_team_id
#' @param outcome outcome
#' @param po_round po_round
#' @param per_mode per_mode
#' @param period period
#' @param player_id Player ID
#' @param season Season - format 2020-21
#' @param season_segment season_segment
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param team_id team_id
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: PlayerGameLogs
#'
#'    **PlayerGameLogs**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       SEASON_YEAR \tab character \tab Season year string ('YYYY-YY' format). \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       NICKNAME \tab character \tab Team or athlete nickname. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       GAME_DATE \tab character \tab Game date (YYYY-MM-DD). \cr
#'       MATCHUP \tab character \tab Matchup. \cr
#'       WL \tab character \tab Result of the game, "W" or "L". \cr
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
#'       AVAILABLE_FLAG \tab character \tab 1 when video is available for the game, otherwise 0; empty when not reported. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'  wnba_playergamelogs(player_id = '1628932')
#' ```
wnba_playergamelogs <- function(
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
    per_mode = 'Totals',
    period = 0,
    player_id = '1628932',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    team_id = '',
    vs_conference = '',
    vs_division = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playergamelogs"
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
    PORound = po_round,
    PerMode = per_mode,
    Period = period,
    PlayerID = player_id,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    TeamID = team_id,
    VsConference = vs_conference,
    VsDivision = vs_division
  )
  
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playergamelogs", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player game logs data for {player_id} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Player Game Streak Finder**
#' @name wnba_playergamestreakfinder
NULL
#' @title
#' **Get WNBA Stats API Player Game Streak Finder**
#' @rdname wnba_playergamestreakfinder
#' @author Saiem Gilani
#' @param active_streaks_only active_streaks_only
#' @param conference conference
#' @param date_from date_from
#' @param date_to date_to
#' @param division division
#' @param draft_year draft_year
#' @param draft_team_id draft_team_id
#' @param draft_round draft_round
#' @param draft_number draft_number
#' @param et_ast et_ast
#' @param et_blk et_blk
#' @param et_dd et_dd
#' @param et_dreb et_dreb
#' @param et_fg3a et_fg3a
#' @param et_fg3m et_fg3m
#' @param et_fg3_pct et_fg3_pct
#' @param et_fga et_fga
#' @param et_fgm et_fgm
#' @param et_fg_pct et_fg_pct
#' @param et_fta et_fta
#' @param et_ftm et_ftm
#' @param et_ft_pct et_ft_pct
#' @param et_minutes et_minutes
#' @param et_oreb et_oreb
#' @param et_pf et_pf
#' @param et_pts et_pts
#' @param et_reb et_reb
#' @param et_stl et_stl
#' @param et_td et_td
#' @param et_tov et_tov
#' @param game_id game_id
#' @param gt_ast gt_ast
#' @param gt_blk gt_blk
#' @param gt_dd gt_dd
#' @param gt_dreb gt_dreb
#' @param gt_fg3a gt_fg3a
#' @param gt_fg3m gt_fg3m
#' @param gt_fg3_pct gt_fg3_pct
#' @param gt_fga gt_fga
#' @param gt_fgm gt_fgm
#' @param gt_fg_pct gt_fg_pct
#' @param gt_fta gt_fta
#' @param gt_ftm gt_ftm
#' @param gt_ft_pct gt_ft_pct
#' @param gt_minutes gt_minutes
#' @param gt_oreb gt_oreb
#' @param gt_pf gt_pf
#' @param gt_pts gt_pts
#' @param gt_reb gt_reb
#' @param gt_stl gt_stl
#' @param gt_td gt_td
#' @param gt_tov gt_tov
#' @param league_id league_id
#' @param location location
#' @param lt_ast lt_ast
#' @param lt_blk lt_blk
#' @param lt_dd lt_dd
#' @param lt_dreb lt_dreb
#' @param lt_fg3a lt_fg3a
#' @param lt_fg3m lt_fg3m
#' @param lt_fg3_pct lt_fg3_pct
#' @param lt_fga lt_fga
#' @param lt_fgm lt_fgm
#' @param lt_fg_pct lt_fg_pct
#' @param lt_fta lt_fta
#' @param lt_ftm lt_ftm
#' @param lt_ft_pct lt_ft_pct
#' @param lt_minutes lt_minutes
#' @param lt_oreb lt_oreb
#' @param lt_pf lt_pf
#' @param lt_pts lt_pts
#' @param lt_reb lt_reb
#' @param lt_stl lt_stl
#' @param lt_td lt_td
#' @param lt_tov lt_tov
#' @param min_games min_games
#' @param outcome outcome
#' @param po_round po_round
#' @param player_id player_id
#' @param rookie_year rookie_year
#' @param season season
#' @param season_segment season_segment
#' @param season_type season_type
#' @param starter_bench starter_bench
#' @param team_id team_id
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param vs_team_id vs_team_id
#' @param years_experience years_experience
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: PlayerGameStreakFinderResults
#'
#'    **PlayerGameStreakFinderResults**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       PLAYER_NAME_LAST_FIRST \tab character \tab Player name, last name first, such as "Thomas, Alyssa". \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       GAMESTREAK \tab character \tab Length of the streak, in games. \cr
#'       STARTDATE \tab character \tab Date the streak began. \cr
#'       ENDDATE \tab character \tab Date of the last game in the streak. \cr
#'       ACTIVESTREAK \tab character \tab 1 when the streak is still active, otherwise 0. \cr
#'       NUMSEASONS \tab character \tab Number of seasons the streak spans. \cr
#'       LASTSEASON \tab character \tab Season of the last game in the streak. \cr
#'       FIRSTSEASON \tab character \tab Season the streak began. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @family WNBA Game Finder Functions
#' @details
#' ```r
#'  wnba_playergamestreakfinder()
#' ```

wnba_playergamestreakfinder <- function(
    active_streaks_only = '',
    conference = '',
    date_from = '',
    date_to = '',
    division = '',
    draft_year = '',
    draft_team_id = '',
    draft_round = '',
    draft_number = '',
    et_ast = '',
    et_blk = '',
    et_dd = '',
    et_dreb = '',
    et_fg3a = '',
    et_fg3m = '',
    et_fg3_pct = '',
    et_fga = '',
    et_fgm = '',
    et_fg_pct = '',
    et_fta = '',
    et_ftm = '',
    et_ft_pct = '',
    et_minutes = '',
    et_oreb = '',
    et_pf = '',
    et_pts = '',
    et_reb = '',
    et_stl = '',
    et_td = '',
    et_tov = '',
    game_id = '',
    gt_ast = '',
    gt_blk = '',
    gt_dd = '',
    gt_dreb = '',
    gt_fg3a = '',
    gt_fg3m = '',
    gt_fg3_pct = '',
    gt_fga = '',
    gt_fgm = '',
    gt_fg_pct = '',
    gt_fta = '',
    gt_ftm = '',
    gt_ft_pct = '',
    gt_minutes = '',
    gt_oreb = '',
    gt_pf = '',
    gt_pts = '',
    gt_reb = '',
    gt_stl = '',
    gt_td = '',
    gt_tov = '',
    league_id = '10',
    location = '',
    lt_ast = '',
    lt_blk = '',
    lt_dd = '',
    lt_dreb = '',
    lt_fg3a = '',
    lt_fg3m = '',
    lt_fg3_pct = '',
    lt_fga = '',
    lt_fgm = '',
    lt_fg_pct = '',
    lt_fta = '',
    lt_ftm = '',
    lt_ft_pct = '',
    lt_minutes = '',
    lt_oreb = '',
    lt_pf = '',
    lt_pts = '',
    lt_reb = '',
    lt_stl = '',
    lt_td = '',
    lt_tov = '',
    min_games = '',
    outcome = '',
    po_round = '',
    player_id = '',
    rookie_year = '',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    starter_bench = '',
    team_id = '',
    vs_conference = '',
    vs_division = '',
    vs_team_id = '',
    years_experience = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playergamestreakfinder"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    ActiveStreaksOnly = active_streaks_only,
    Conference = conference,
    DateFrom = date_from,
    DateTo = date_to,
    Division = division,
    DraftNumber = draft_number,
    DraftRound = draft_round,
    DraftTeamID = draft_team_id,
    DraftYear = draft_year,
    EqAST = et_ast,
    EqBLK = et_blk,
    EqDD = et_dd,
    EqDREB = et_dreb,
    EqFG3A = et_fg3a,
    EqFG3M = et_fg3m,
    EqFG3_PCT = et_fg3_pct,
    EqFGA = et_fga,
    EqFGM = et_fgm,
    EqFG_PCT = et_fg_pct,
    EqFTA = et_fta,
    EqFTM = et_ftm,
    EqFT_PCT = et_ft_pct,
    EqMINUTES = et_minutes,
    EqOREB = et_oreb,
    EqPF = et_pf,
    EqPTS = et_pts,
    EqREB = et_reb,
    EqSTL = et_stl,
    EqTD = et_td,
    EqTOV = et_tov,
    GameID = game_id,
    GtAST = gt_ast,
    GtBLK = gt_blk,
    GtDD = gt_dd,
    GtDREB = gt_dreb,
    GtFG3A = gt_fg3a,
    GtFG3M = gt_fg3m,
    GtFG3_PCT = gt_fg3_pct,
    GtFGA = gt_fga,
    GtFGM = gt_fgm,
    GtFG_PCT = gt_fg_pct,
    GtFTA = gt_fta,
    GtFTM = gt_ftm,
    GtFT_PCT = gt_ft_pct,
    GtMINUTES = gt_minutes,
    GtOREB = gt_oreb,
    GtPF = gt_pf,
    GtPTS = gt_pts,
    GtREB = gt_reb,
    GtSTL = gt_stl,
    GtTD = gt_td,
    GtTOV = gt_tov,
    LeagueID = league_id,
    Location = location,
    LtAST = lt_ast,
    LtBLK = lt_blk,
    LtDD = lt_dd,
    LtDREB = lt_dreb,
    LtFG3A = lt_fg3a,
    LtFG3M = lt_fg3m,
    LtFG3_PCT = lt_fg3_pct,
    LtFGA = lt_fga,
    LtFGM = lt_fgm,
    LtFG_PCT = lt_fg_pct,
    LtFTA = lt_fta,
    LtFTM = lt_ftm,
    LtFT_PCT = lt_ft_pct,
    LtMINUTES = lt_minutes,
    LtOREB = lt_oreb,
    LtPF = lt_pf,
    LtPTS = lt_pts,
    LtREB = lt_reb,
    LtSTL = lt_stl,
    LtTD = lt_td,
    LtTOV = lt_tov,
    MinGames = min_games,
    Outcome = outcome,
    PORound = po_round,
    PlayerID = player_id,
    RookieYear = rookie_year,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    StarterBench = starter_bench,
    TeamID = team_id,
    VsConference = vs_conference,
    VsDivision = vs_division,
    VsTeamID = vs_team_id,
    YearsExperience = years_experience
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playergamestreakfinder", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player streak finder data available for the parameters selected!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Player Next N Games**
#' @name wnba_playernextngames
NULL
#' @title
#' **Get WNBA Stats API Player Next N Games**
#' @rdname wnba_playernextngames
#' @author Saiem Gilani
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param number_of_games N in number of games
#' @param player_id Player ID
#' @param season Season - format 2020-21
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: NextNGames
#'
#'    **NextNGames**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       GAME_DATE \tab character \tab Game date (YYYY-MM-DD). \cr
#'       HOME_TEAM_ID \tab character \tab Unique identifier for the home team. \cr
#'       VISITOR_TEAM_ID \tab character \tab Unique identifier for visitor team. \cr
#'       HOME_TEAM_NAME \tab character \tab Home team name. \cr
#'       VISITOR_TEAM_NAME \tab character \tab City or region of the visiting team. \cr
#'       HOME_TEAM_ABBREVIATION \tab character \tab Abbreviation of the home team. \cr
#'       VISITOR_TEAM_ABBREVIATION \tab character \tab Abbreviation of the visiting team. \cr
#'       HOME_TEAM_NICKNAME \tab character \tab Nickname of the home team. \cr
#'       VISITOR_TEAM_NICKNAME \tab character \tab Nickname of the visiting team. \cr
#'       GAME_TIME \tab character \tab Game start time. \cr
#'       HOME_WL \tab character \tab Home team's win-loss record, such as "14-5". \cr
#'       VISITOR_WL \tab character \tab Visiting team's win-loss record, such as "14-5". \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'   wnba_playernextngames(player_id = '1628932', season = most_recent_wnba_season() - 1)
#' ```
wnba_playernextngames <- function(
    league_id = '10',
    number_of_games = 2147483647,
    player_id = '1628932',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playernextngames"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    NumberOfGames = number_of_games,
    PlayerID = player_id,
    Season = season,
    SeasonType = season_type
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playernextngames", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player next n games data available for {player_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}




#' **Get WNBA Stats API Player Profile V2**
#' @name wnba_playerprofilev2
NULL
#' @title
#' **Get WNBA Stats API Player Profile V2**
#' @rdname wnba_playerprofilev2
#' @author Saiem Gilani
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param player_id Player ID
#' @param per_mode Season - format 2020-21
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: CareerHighs, CareerTotalsAllStarSeason, CareerTotalsCollegeSeason, CareerTotalsPostSeason, CareerTotalsPreseason,
#' CareerTotalsRegularSeason, NextGame, SeasonHighs, SeasonRankingsPostSeason, SeasonRankingsRegularSeason, SeasonTotalsAllStarSeason, SeasonTotalsCollegeSeason,
#'  SeasonTotalsPostSeason, SeasonTotalsPreseason, SeasonTotalsRegularSeason
#'
#'    **SeasonTotalsRegularSeason**
#'
#'
#'    Columns as documented in the shared [wnba_playercareerstats_season_totals_schema] table.
#'
#'    **CareerTotalsRegularSeason**
#'
#'
#'    |col_name  |types     |description                              |
#'    |:---------|:---------|:----------------------------------------|
#'    |PLAYER_ID |character |Unique player identifier.                |
#'    |LEAGUE_ID |character |League identifier ('10' = WNBA).         |
#'    |TEAM_ID   |character |Unique team identifier.                  |
#'    |GP        |character |Games played.                            |
#'    |GS        |character |Games started.                           |
#'    |MIN       |character |Minutes played.                          |
#'    |FGM       |character |Field goals made.                        |
#'    |FGA       |character |Field goal attempts.                     |
#'    |FG_PCT    |character |Field goal percentage (0-1).             |
#'    |FG3M      |character |Three-point field goals made.            |
#'    |FG3A      |character |Three-point field goal attempts.         |
#'    |FG3_PCT   |character |Three-point field goal percentage (0-1). |
#'    |FTM       |character |Free throws made.                        |
#'    |FTA       |character |Free throw attempts.                     |
#'    |FT_PCT    |character |Free throw percentage (0-1).             |
#'    |OREB      |character |Offensive rebounds.                      |
#'    |DREB      |character |Defensive rebounds.                      |
#'    |REB       |character |Total rebounds.                          |
#'    |AST       |character |Assists.                                 |
#'    |STL       |character |Steals.                                  |
#'    |BLK       |character |Blocks.                                  |
#'    |TOV       |character |Turnovers.                               |
#'    |PF        |character |Personal fouls.                          |
#'    |PTS       |character |Points scored.                           |
#'
#'    **SeasonTotalsPostSeason**
#'
#'
#'    Columns as documented in the shared [wnba_playercareerstats_season_totals_schema] table.
#'
#'    **CareerTotalsPostSeason**
#'
#'
#'    Same columns as the **CareerTotalsRegularSeason** table above.
#'
#'    **SeasonTotalsAllStarSeason**
#'
#'
#'    Columns as documented in the shared [wnba_playercareerstats_season_totals_schema] table.
#'
#'    **CareerTotalsAllStarSeason**
#'
#'
#'    Same columns as the **CareerTotalsRegularSeason** table above.
#'
#'    **SeasonTotalsCollegeSeason**
#'
#'    **CareerTotalsCollegeSeason**
#'
#'    **SeasonTotalsPreseason**
#'
#'
#'    Columns as documented in the shared [wnba_playercareerstats_season_totals_schema] table.
#'
#'    **CareerTotalsPreseason**
#'
#'
#'    Same columns as the **CareerTotalsRegularSeason** table above.
#'
#'    **SeasonRankingsRegularSeason**
#'
#'
#'    Columns as documented in the shared [wnba_playercareerstats_season_rankings_schema] table.
#'
#'    **SeasonRankingsPostSeason**
#'
#'
#'    Columns as documented in the shared [wnba_playercareerstats_season_rankings_schema] table.
#'
#'    **SeasonHighs**
#'
#'    For some players (e.g. one with no current-season games) the API sends an
#'    older layout of this set and of **CareerHighs** with no `GAME_ID` column.
#'
#'
#'    |col_name            |types     |description                                                |
#'    |:--------------------|:---------|:----------------------------------------------------------|
#'    |PLAYER_ID            |character |Unique player identifier.                                  |
#'    |GAME_ID              |character |Unique game identifier.                                    |
#'    |GAME_DATE            |character |Game date (YYYY-MM-DD).                                    |
#'    |VS_TEAM_ID           |character |Id of the opponent in the game the high was set.           |
#'    |VS_TEAM_CITY         |character |City or region of the opponent in that game.               |
#'    |VS_TEAM_NAME         |character |Nickname of the opponent in that game.                     |
#'    |VS_TEAM_ABBREVIATION |character |Abbreviation of the opponent in that game.                 |
#'    |STAT                 |character |Stat the high is for, such as "PTS" or "REB".              |
#'    |STAT_VALUE           |character |Stat value.                                                |
#'    |STAT_ORDER           |character |Position of the stat in the API's display order (1 = PTS). |
#'    |DATE_EST             |character |Date of the game the high was set (Eastern time).          |
#'
#'    **CareerHighs**
#'
#'
#'    Same columns as the **SeasonHighs** table above.
#'
#'    **NextGame**
#'
#'
#'    |col_name                 |types     |description                                      |
#'    |:------------------------|:---------|:------------------------------------------------|
#'    |GAME_ID                  |character |Unique game identifier.                          |
#'    |GAME_DATE                |character |Game date (YYYY-MM-DD).                          |
#'    |GAME_TIME                |character |Game start time.                                 |
#'    |LOCATION                 |character |Filter results by game location.                 |
#'    |PLAYER_TEAM_ID           |character |Id of the player's team.                         |
#'    |PLAYER_TEAM_CITY         |character |City or region of the player's team.             |
#'    |PLAYER_TEAM_NICKNAME     |character |Nickname of the player's team.                   |
#'    |PLAYER_TEAM_ABBREVIATION |character |Abbreviation of the player's team.               |
#'    |VS_TEAM_ID               |character |Id of the opponent in the next game.             |
#'    |VS_TEAM_CITY             |character |City or region of the opponent in the next game. |
#'    |VS_TEAM_NICKNAME         |character |Nickname of the opponent in the next game.       |
#'    |VS_TEAM_ABBREVIATION     |character |Abbreviation of the opponent in the next game.   |
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'   wnba_playerprofilev2(player_id = '1628932')
#' ```
wnba_playerprofilev2 <- function(
    league_id = '10',
    per_mode = 'Totals',
    player_id = '1628932',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))

  # Restored in 3.0.0 after the upstream endpoint resumed publishing populated
  # SeasonTotals*/CareerTotals*/SeasonRankings*/SeasonHighs/CareerHighs/NextGame
  # tables for WNBA players. Verified 2026-05-16 against PLAYER_ID 1628932
  # (A'ja Wilson): 9 regular seasons + career totals + 22 career highs + next
  # game info returned.

  version <- "playerprofilev2"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    PerMode = per_mode,
    PlayerID = player_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playerprofilev2", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no player profile v2 data available for {player_id}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Player vs Player**
#' @name wnba_playervsplayer
NULL
#' @title
#' **Get WNBA Stats API Player vs Player**
#' @rdname wnba_playervsplayer
#' @author Saiem Gilani
#' @param date_from date_from
#' @param date_to date_to
#' @param game_segment game_segment
#' @param last_n_games last_n_games
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param location location
#' @param measure_type measure_type
#' @param month month
#' @param opponent_team_id opponent_team_id
#' @param outcome outcome
#' @param pace_adjust pace_adjust
#' @param per_mode per_mode
#' @param period period
#' @param player_id Player ID
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season Season - format 2020-21
#' @param season_segment season_segment
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param vs_player_id vs_player_id
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: OnOffCourt, Overall, PlayerInfo, ShotAreaOffCourt,
#' ShotAreaOnCourt, ShotAreaOverall, ShotDistanceOffCourt, ShotDistanceOnCourt,
#' ShotDistanceOverall, VsPlayerInfo
#'
#'    **Overall**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GROUP_SET \tab character \tab Name of the split, "Overall". \cr
#'       GROUP_VALUE \tab character \tab Name of the player the row covers. \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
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
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **OnOffCourt**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GROUP_SET \tab character \tab Name of the split, "Vs. Player". \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       VS_PLAYER_ID \tab character \tab Id of the opposing player the split is measured against. \cr
#'       VS_PLAYER_NAME \tab character \tab Name of the opposing player, last name first. \cr
#'       COURT_STATUS \tab character \tab Whether the opposing player was on or off the court, "On" or "Off". \cr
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
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **ShotDistanceOverall**
#'
#'
#'    |col_name    |types     |description                                                  |
#'    |:-----------|:---------|:------------------------------------------------------------|
#'    |GROUP_SET   |character |Name of the split, "Shot Distance (5ft)".                    |
#'    |GROUP_VALUE |character |Shot distance range, such as "Less Than 5 ft." or "5-9 ft.". |
#'    |PLAYER_ID   |character |Unique player identifier.                                    |
#'    |PLAYER_NAME |character |Player name.                                                 |
#'    |FGM         |character |Field goals made.                                            |
#'    |FGA         |character |Field goal attempts.                                         |
#'    |FG_PCT      |character |Field goal percentage (0-1).                                 |
#'
#'    **ShotDistanceOnCourt**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GROUP_SET \tab character \tab Name of the split, "Vs. Player". \cr
#'       PLAYER_ID \tab character \tab Unique player identifier. \cr
#'       PLAYER_NAME \tab character \tab Player name. \cr
#'       VS_PLAYER_ID \tab character \tab Id of the opposing player the split is measured against. \cr
#'       VS_PLAYER_NAME \tab character \tab Name of the opposing player, last name first. \cr
#'       COURT_STATUS \tab character \tab Whether the opposing player was on or off the court, "On" or "Off". \cr
#'       GROUP_VALUE \tab character \tab Shot distance range, such as "Less Than 5 ft." or "5-9 ft.". \cr
#'       FGM \tab character \tab Field goals made. \cr
#'       FGA \tab character \tab Field goal attempts. \cr
#'       FG_PCT \tab character \tab Field goal percentage (0-1). \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **ShotDistanceOffCourt**
#'
#'
#'    Same columns as the **ShotDistanceOnCourt** table above.
#'
#'    **ShotAreaOverall**
#'
#'
#'    Same columns as the **ShotDistanceOverall** table above.
#'
#'    **ShotAreaOnCourt**
#'
#'
#'    Same columns as the **ShotDistanceOnCourt** table above.
#'
#'    **ShotAreaOffCourt**
#'
#'
#'    Same columns as the **ShotDistanceOnCourt** table above.
#'
#'    **PlayerInfo**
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
#'       BIRTHDATE \tab character \tab Date of birth. \cr
#'       SCHOOL \tab character \tab Player's school / college (when distinct from 'college'). \cr
#'       COUNTRY \tab character \tab Country (full name or code). \cr
#'       LAST_AFFILIATION \tab character \tab Last affiliation and country, such as "Maryland/USA". \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **VsPlayerInfo**
#'
#'
#'    Same columns as the **PlayerInfo** table above.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'  wnba_playervsplayer(player_id = '1628932', vs_player_id = '1629488')
#' ```
wnba_playervsplayer <- function(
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
    per_mode = 'Totals',
    period = 0,
    player_id = '1628932',
    plus_minus = 'N',
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    vs_conference = '',
    vs_division = '',
    vs_player_id = '1629488',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playervsplayer"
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
    PerMode = per_mode,
    Period = period,
    PlayerID = player_id,
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    VsConference = vs_conference,
    VsDivision = vs_division,
    VsPlayerID = vs_player_id
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playervsplayer", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or player vs player data unavailable for the parameters selected!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API Player Compare**
#' @name wnba_playercompare
NULL
#' @title
#' **Get WNBA Stats API Player Compare**
#' @rdname wnba_playercompare
#' @author Saiem Gilani
#' @param conference conference
#' @param date_from date_from
#' @param date_to date_to
#' @param game_segment game_segment
#' @param last_n_games last_n_games
#' @param league_id League - default: '00'. Other options include '10': WNBA, '20': G-League
#' @param location location
#' @param measure_type measure_type
#' @param month month
#' @param opponent_team_id opponent_team_id
#' @param outcome outcome
#' @param pace_adjust pace_adjust
#' @param per_mode per_mode
#' @param period period
#' @param player_id_list Player ID
#' @param plus_minus plus_minus
#' @param rank rank
#' @param season Season - format 2020-21
#' @param season_segment season_segment
#' @param season_type Season Type - Regular Season, Playoffs, All-Star
#' @param shot_clock_range shot_clock_range
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param vs_player_id_list vs_player_id_list
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: Individual, OverallCompare
#'
#'    **OverallCompare**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       GROUP_SET \tab character \tab Name of the split, "OVERALL". \cr
#'       DESCRIPTION \tab character \tab Long-form description text. \cr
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
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#'    **Individual**
#'
#'
#'    Same columns as the **OverallCompare** table above.
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @concept WNBA Player Functions
#' @seealso [family_wnba_player] lists every function in this family.
#' @details
#' ```r
#'  wnba_playercompare(player_id_list = '100720,202250,204319,1627668,1628931', vs_player_id_list = '202252,203399,1631022,1628878,204333')
#' ```
wnba_playercompare <- function(
    conference = '',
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
    per_mode = 'Totals',
    period = 0,
    player_id_list = '100720,202250,204319,1627668,1628931',
    plus_minus = 'N',
    rank = 'N',
    season = most_recent_wnba_season() - 1,
    season_segment = '',
    season_type = 'Regular Season',
    shot_clock_range = '',
    vs_conference = '',
    vs_division = '',
    vs_player_id_list = '202252,203399,1631022,1628878,204333',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "playercompare"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    Conference = conference,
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
    PerMode = per_mode,
    Period = period,
    PlayerIDList = URLencode(player_id_list),
    PlusMinus = plus_minus,
    Rank = rank,
    Season = season,
    SeasonSegment = season_segment,
    SeasonType = season_type,
    ShotClockRange = shot_clock_range,
    VsConference = vs_conference,
    VsDivision = vs_division,
    VsPlayerIDList = URLencode(vs_player_id_list)
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_playercompare", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or player comparison data unavailable for the parameters selected!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}
