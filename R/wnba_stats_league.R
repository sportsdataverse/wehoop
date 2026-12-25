#' **Get WNBA Stats API League Game Log**
#' @name wnba_leaguegamelog
NULL
#' @title
#' **Get WNBA Stats API League Game Log**
#' @rdname wnba_leaguegamelog
#' @author Saiem Gilani
#' @param counter counter
#' @param date_from date_from
#' @param date_to date_to
#' @param direction direction
#' @param league_id league_id. Default `'10'` (WNBA). Use `'00'` for NBA or
#'   `'20'` for G-League data on the same endpoint.
#' @param player_or_team player_or_team
#' @param season season
#' @param season_type season_type
#' @param sorter sorter
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: LeagueGameLog
#'
#'    **LeagueGameLog**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       SEASON_ID \tab character \tab Unique season identifier. \cr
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
#' @family WNBA League Functions
#' @details
#' Player/Team Boxscores page on stats.wnba.com: \code{stats.wnba.com/players/boxscores-traditional/}
#' ```r
#'   wnba_leaguegamelog(league_id = '10', season = most_recent_wnba_season() - 1)
#' ```
wnba_leaguegamelog <- function(
    counter = 0,
    date_from = '',
    date_to = '',
    direction = 'ASC',
    league_id = '10',
    player_or_team = 'T',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    sorter = 'DATE',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ', '+', season_type)
  version <- "leaguegamelog"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  # Param order matters here. As of 2026, the WNBA Stats API rejects
  # the alphabetical ordering (Counter first) with a Cloudflare HTML error
  # page; the LeagueID-first ordering matches what the wnba.com client sends
  # and parses successfully. Verified 2026-05-16: same param values,
  # alphabetical-first returns HTML, LeagueID-first returns 16,588 rows.
  params <- list(
    LeagueID     = league_id,
    Season       = season,
    SeasonType   = season_type,
    PlayerOrTeam = player_or_team,
    Counter      = counter,
    Direction    = direction,
    Sorter       = sorter,
    DateFrom     = date_from,
    DateTo       = date_to
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_leaguegamelog", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no league game log data for {season} available!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}



#' **Get WNBA Stats API League Standings V3**
#' @name wnba_leaguestandingsv3
NULL
#' @title
#' **Get WNBA Stats API League Standings V3**
#' @rdname wnba_leaguestandingsv3
#' @author Saiem Gilani
#' @param league_id league_id
#' @param season season
#' @param season_type season_type
#' @param season_year season_year
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: Standings
#' 
#'    **Standings** 
#'    
#'    
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       LeagueID \tab character \tab League identifier ("10" for the WNBA). \cr
#'       SeasonID \tab character \tab Season type digit followed by the year, such as "22023". \cr
#'       TeamID \tab character \tab Unique team identifier. \cr
#'       TeamCity \tab character \tab Team city or region. \cr
#'       TeamName \tab character \tab Team nickname. \cr
#'       TeamSlug \tab character \tab Lower-case team name used in site addresses, such as "aces". \cr
#'       Conference \tab character \tab Filter players or teams by conference. \cr
#'       ConferenceRecord \tab character \tab Win-loss record against the team's own conference, such as "7-3". \cr
#'       PlayoffRank \tab character \tab Playoff seeding position. \cr
#'       ClinchIndicator \tab character \tab Letter marking what the team has clinched, such as " - x"; blank when nothing. \cr
#'       Division \tab character \tab Team division. \cr
#'       DivisionRecord \tab character \tab Win-loss record against the team's own division, such as "7-3". \cr
#'       DivisionRank \tab character \tab Standing in the division; 0 when the league has no divisions. \cr
#'       WINS \tab character \tab Total wins. \cr
#'       LOSSES \tab character \tab Total losses. \cr
#'       WinPCT \tab character \tab Winning percentage (0-1). \cr
#'       LeagueRank \tab character \tab Standing in the whole league. \cr
#'       Record \tab character \tab Record string (e.g. '12-4'). \cr
#'       HOME \tab character \tab Home. \cr
#'       ROAD \tab character \tab Road. \cr
#'       L10 \tab character \tab L10. \cr
#'       Last10Home \tab character \tab Win-loss record in the last 10 home games, such as "7-3". \cr
#'       Last10Road \tab character \tab Win-loss record in the last 10 road games, such as "7-3". \cr
#'       OT \tab character \tab Win-loss record in overtime games, such as "7-3". \cr
#'       ThreePTSOrLess \tab character \tab Win-loss record in games decided by 3 points or fewer, such as "7-3". \cr
#'       TenPTSOrMore \tab character \tab Win-loss record in games decided by 10 points or more, such as "7-3". \cr
#'       LongHomeStreak \tab character \tab Longest home streak in games; positive for wins, negative for losses. \cr
#'       strLongHomeStreak \tab character \tab Longest home streak as text, such as "W 3" or "L 1". \cr
#'       LongRoadStreak \tab character \tab Longest road streak in games; positive for wins, negative for losses. \cr
#'       strLongRoadStreak \tab character \tab Longest road streak as text, such as "W 3" or "L 1". \cr
#'       LongWinStreak \tab character \tab Longest winning streak, in games. \cr
#'       LongLossStreak \tab character \tab Longest losing streak, in games. \cr
#'       CurrentHomeStreak \tab character \tab Current home streak in games; positive for wins, negative for losses. \cr
#'       strCurrentHomeStreak \tab character \tab Current home streak as text, such as "W 3" or "L 1". \cr
#'       CurrentRoadStreak \tab character \tab Current road streak in games; positive for wins, negative for losses. \cr
#'       strCurrentRoadStreak \tab character \tab Current road streak as text, such as "W 3" or "L 1". \cr
#'       CurrentStreak \tab character \tab Current streak in games; positive for wins, negative for losses. \cr
#'       strCurrentStreak \tab character \tab Strcurrentstreak. \cr
#'       ConferenceGamesBack \tab character \tab Games behind the conference leader. \cr
#'       DivisionGamesBack \tab character \tab Games behind the division leader. \cr
#'       ClinchedConferenceTitle \tab character \tab 1 when the team has clinched the conference title, otherwise 0. \cr
#'       ClinchedDivisionTitle \tab character \tab 1 when the team has clinched the division title, otherwise 0. \cr
#'       ClinchedPlayoffBirth \tab character \tab 1 when the team has clinched a playoff berth, otherwise 0 (the API spells it Birth). \cr
#'       ClinchedPlayIn \tab character \tab 1 when the team has clinched a play-in place, otherwise 0. \cr
#'       EliminatedConference \tab character \tab 1 when the team is out of the conference race, otherwise 0. \cr
#'       EliminatedDivision \tab character \tab 1 when the team is out of the division race, otherwise 0. \cr
#'       AheadAtHalf \tab character \tab Win-loss record when ahead at halftime, such as "7-3". \cr
#'       BehindAtHalf \tab character \tab Win-loss record when behind at halftime, such as "7-3". \cr
#'       TiedAtHalf \tab character \tab Win-loss record when tied at halftime, such as "7-3". \cr
#'       AheadAtThird \tab character \tab Win-loss record when ahead after three quarters, such as "7-3". \cr
#'       BehindAtThird \tab character \tab Win-loss record when behind after three quarters, such as "7-3". \cr
#'       TiedAtThird \tab character \tab Win-loss record when tied after three quarters, such as "7-3". \cr
#'       Score100PTS \tab character \tab Win-loss record when scoring 100 points or more, such as "7-3". \cr
#'       OppScore100PTS \tab character \tab Win-loss record when the opponent scores 100 points or more, such as "7-3". \cr
#'       OppOver500 \tab character \tab Win-loss record against teams with a winning record, such as "7-3". \cr
#'       LeadInFGPCT \tab character \tab Win-loss record when shooting a better field goal percentage than the opponent, such as "7-3". \cr
#'       LeadInReb \tab character \tab Win-loss record when outrebounding the opponent, such as "7-3". \cr
#'       FewerTurnovers \tab character \tab Win-loss record when committing fewer turnovers than the opponent, such as "7-3". \cr
#'       PointsPG \tab character \tab Points scored per game. \cr
#'       OppPointsPG \tab character \tab Points allowed per game. \cr
#'       DiffPointsPG \tab character \tab Point differential per game. \cr
#'       vsEast \tab character \tab Win-loss record against the Eastern Conference, such as "7-3". \cr
#'       vsAtlantic \tab character \tab Win-loss record against the Atlantic Division, such as "7-3". \cr
#'       vsCentral \tab character \tab Win-loss record against the Central Division, such as "7-3". \cr
#'       vsSoutheast \tab character \tab Win-loss record against the Southeast Division, such as "7-3". \cr
#'       vsWest \tab character \tab Win-loss record against the Western Conference, such as "7-3". \cr
#'       vsNorthwest \tab character \tab Win-loss record against the Northwest Division, such as "7-3". \cr
#'       vsPacific \tab character \tab Win-loss record against the Pacific Division, such as "7-3". \cr
#'       vsSouthwest \tab character \tab Win-loss record against the Southwest Division, such as "7-3". \cr
#'       Jan \tab character \tab Win-loss record in January; empty when the team played no games that month. \cr
#'       Feb \tab character \tab Win-loss record in February; empty when the team played no games that month. \cr
#'       Mar \tab character \tab Win-loss record in March; empty when the team played no games that month. \cr
#'       Apr \tab character \tab Win-loss record in April; empty when the team played no games that month. \cr
#'       May \tab character \tab Win-loss record in May; empty when the team played no games that month. \cr
#'       Jun \tab character \tab Win-loss record in June; empty when the team played no games that month. \cr
#'       Jul \tab character \tab Win-loss record in July; empty when the team played no games that month. \cr
#'       Aug \tab character \tab Win-loss record in August; empty when the team played no games that month. \cr
#'       Sep \tab character \tab Win-loss record in September; empty when the team played no games that month. \cr
#'       Oct \tab character \tab Win-loss record in October; empty when the team played no games that month. \cr
#'       Nov \tab character \tab Win-loss record in November; empty when the team played no games that month. \cr
#'       Dec \tab character \tab Win-loss record in December; empty when the team played no games that month. \cr
#'       Score_80_Plus \tab character \tab Win-loss record when scoring 80 points or more, such as "7-3". \cr
#'       Opp_Score_80_Plus \tab character \tab Win-loss record when the opponent scores 80 points or more, such as "7-3". \cr
#'       Score_Below_80 \tab character \tab Win-loss record when scoring fewer than 80 points, such as "7-3". \cr
#'       Opp_Score_Below_80 \tab character \tab Win-loss record when the opponent scores fewer than 80 points, such as "7-3". \cr
#'       TotalPoints \tab character \tab Total points scored. \cr
#'       OppTotalPoints \tab character \tab Total points allowed. \cr
#'       DiffTotalPoints \tab character \tab Total point differential. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#' 
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA League Functions
#' @details
#' [League Standings](https://www.wnba.com/standings/#?season=2022)
#' ```r
#'   wnba_leaguestandingsv3(league_id = '10', season = most_recent_wnba_season() - 1)
#' ```
wnba_leaguestandingsv3 <- function(
    league_id = '10',
    season = most_recent_wnba_season() - 1,
    season_type = 'Regular Season',
    season_year = '',
    ...){
  .args <- mget(setdiff(names(formals()), "..."))
  
  # Intentional
  # season_type <- gsub(' ','+',season_type)
  version <- "leaguestandingsv3"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
    LeagueID = league_id,
    Season = season,
    SeasonType = season_type,
    SeasonYear = season_year
  )
  
  df_list <- list()

  tryCatch(
    expr = .wehoop_with_warnings("wnba_leaguestandingsv3", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no league standings v3 data available for {season}!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


#' **Get WNBA Stats API League Game Streak Finder**
#' @name wnba_leaguegamefinder
NULL
#' @title
#' **Get WNBA Stats API League Game Streak Finder**
#' @rdname wnba_leaguegamefinder
#' @author Saiem Gilani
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
#' @param outcome outcome
#' @param po_round po_round
#' @param player_or_team player_or_team
#' @param player_id player_id
#' @param rookie_year rookie_year
#' @param season season - Min: '1983-84'
#' @param season_segment season_segment
#' @param season_type season_type
#' @param starter_bench starter_bench
#' @param team_id team_id
#' @param vs_conference vs_conference
#' @param vs_division vs_division
#' @param vs_team_id vs_team_id
#' @param years_experience years_experience
#' @param ... Additional arguments passed to an underlying function like httr.
#' @return Return a named list of data frames: LeagueGameFinderResults
#'
#'    **LeagueGameFinderResults**
#'
#'
#'    \if{html}{\tabular{lll}{
#'       col_name \tab types \tab description \cr
#'       SEASON_ID \tab character \tab Unique season identifier. \cr
#'       TEAM_ID \tab character \tab Unique team identifier. \cr
#'       TEAM_ABBREVIATION \tab character \tab Short team abbreviation (e.g. 'LAS'). \cr
#'       TEAM_NAME \tab character \tab Full team display name (e.g. 'Las Vegas Aces'). \cr
#'       GAME_ID \tab character \tab Unique game identifier. \cr
#'       GAME_DATE \tab character \tab Game date (YYYY-MM-DD). \cr
#'       MATCHUP \tab character \tab Matchup. \cr
#'       WL \tab character \tab Result of the game, "W" or "L". \cr
#'       MIN \tab character \tab Minutes played. \cr
#'       PTS \tab character \tab Points scored. \cr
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
#'       PLUS_MINUS \tab character \tab Plus/minus point differential while on court. \cr
#'    }}
#'    \if{latex}{See the HTML help or pkgdown reference for the column table.}
#'
#' @importFrom jsonlite fromJSON toJSON
#' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#' @import rvest
#' @export
#' @family WNBA League Functions
#' @family WNBA Game Finder Functions
#' @details
#' ```r
#'  wnba_leaguegamefinder(league_id = '10', season = most_recent_wnba_season() - 1)
#' ```
wnba_leaguegamefinder <- function(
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
    outcome = '',
    po_round = '',
    player_id = '',
    player_or_team = 'T',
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
  
  # season_type <- gsub(' ','+',season_type)
  version <- "leaguegamefinder"
  endpoint <- wnba_endpoint(version)
  full_url <- endpoint
  
  params <- list(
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
    Outcome = outcome,
    PORound = po_round,
    PlayerID = player_id,
    PlayerOrTeam = player_or_team,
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
    expr = .wehoop_with_warnings("wnba_leaguegamefinder", {
      
      resp <- request_with_proxy(url = full_url, params = params, ...)
      
      df_list <- wnba_stats_map_result_sets(resp)
      
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no league game finder data available for the given parameters!",
      args = .args
    ),
    finally = {
    }
  )
  return(df_list)
}


## wnba_playoffpicture

#  #' **Get WNBA Stats API Playoff Picture**
#  #' @name wnba_playoffpicture
#  NULL
#  #' @title
#  #' **Get WNBA Stats API Playoff Picture**
#  #' @rdname wnba_playoffpicture
#  #' @author Saiem Gilani
#  #' @param league_id league_id
#  #' @param season_id season_id
#  #' @param ... Additional arguments passed to an underlying function like httr.
#  #' @return Return a named list of data frames: EastConfPlayoffPicture,
#  #' EastConfRemainingGames, EastConfStandings, WestConfPlayoffPicture,
#  #' WestConfRemainingGames, WestConfStandings
#  #'
#  #'    **EastConfPlayoffPicture**
#  #'
#  #'
#  #'    |col_name                          |types     |
#  #'    |:---------------------------------|:---------|
#  #'    |CONFERENCE                        |character |
#  #'    |HIGH_SEED_RANK                    |character |
#  #'    |HIGH_SEED_TEAM                    |character |
#  #'    |HIGH_SEED_TEAM_ID                 |character |
#  #'    |LOW_SEED_RANK                     |character |
#  #'    |LOW_SEED_TEAM                     |character |
#  #'    |LOW_SEED_TEAM_ID                  |character |
#  #'    |HIGH_SEED_SERIES_W                |character |
#  #'    |HIGH_SEED_SERIES_L                |character |
#  #'    |HIGH_SEED_SERIES_REMAINING_G      |character |
#  #'    |HIGH_SEED_SERIES_REMAINING_HOME_G |character |
#  #'    |HIGH_SEED_SERIES_REMAINING_AWAY_G |character |
#  #'
#  #'    **WestConfPlayoffPicture**
#  #'
#  #'
#  #'    |col_name                          |types     |
#  #'    |:---------------------------------|:---------|
#  #'    |CONFERENCE                        |character |
#  #'    |HIGH_SEED_RANK                    |character |
#  #'    |HIGH_SEED_TEAM                    |character |
#  #'    |HIGH_SEED_TEAM_ID                 |character |
#  #'    |LOW_SEED_RANK                     |character |
#  #'    |LOW_SEED_TEAM                     |character |
#  #'    |LOW_SEED_TEAM_ID                  |character |
#  #'    |HIGH_SEED_SERIES_W                |character |
#  #'    |HIGH_SEED_SERIES_L                |character |
#  #'    |HIGH_SEED_SERIES_REMAINING_G      |character |
#  #'    |HIGH_SEED_SERIES_REMAINING_HOME_G |character |
#  #'    |HIGH_SEED_SERIES_REMAINING_AWAY_G |character |
#  #'
#  #'    **EastConfStandings**
#  #'
#  #'
#  #'    |col_name            |types     |
#  #'    |:-------------------|:---------|
#  #'    |CONFERENCE          |character |
#  #'    |RANK                |character |
#  #'    |TEAM                |character |
#  #'    |TEAM_SLUG           |character |
#  #'    |TEAM_ID             |character |
#  #'    |WINS                |character |
#  #'    |LOSSES              |character |
#  #'    |PCT                 |character |
#  #'    |DIV                 |character |
#  #'    |CONF                |character |
#  #'    |HOME                |character |
#  #'    |AWAY                |character |
#  #'    |GB                  |character |
#  #'    |GR_OVER_500         |character |
#  #'    |GR_OVER_500_HOME    |character |
#  #'    |GR_OVER_500_AWAY    |character |
#  #'    |GR_UNDER_500        |character |
#  #'    |GR_UNDER_500_HOME   |character |
#  #'    |GR_UNDER_500_AWAY   |character |
#  #'    |RANKING_CRITERIA    |character |
#  #'    |CLINCHED_PLAYOFFS   |character |
#  #'    |CLINCHED_CONFERENCE |character |
#  #'    |CLINCHED_DIVISION   |character |
#  #'    |ELIMINATED_PLAYOFFS |character |
#  #'    |SOSA_REMAINING      |character |
#  #'
#  #'    **WestConfStandings**
#  #'
#  #'
#  #'    |col_name            |types     |
#  #'    |:-------------------|:---------|
#  #'    |CONFERENCE          |character |
#  #'    |RANK                |character |
#  #'    |TEAM                |character |
#  #'    |TEAM_SLUG           |character |
#  #'    |TEAM_ID             |character |
#  #'    |WINS                |character |
#  #'    |LOSSES              |character |
#  #'    |PCT                 |character |
#  #'    |DIV                 |character |
#  #'    |CONF                |character |
#  #'    |HOME                |character |
#  #'    |AWAY                |character |
#  #'    |GB                  |character |
#  #'    |GR_OVER_500         |character |
#  #'    |GR_OVER_500_HOME    |character |
#  #'    |GR_OVER_500_AWAY    |character |
#  #'    |GR_UNDER_500        |character |
#  #'    |GR_UNDER_500_HOME   |character |
#  #'    |GR_UNDER_500_AWAY   |character |
#  #'    |RANKING_CRITERIA    |character |
#  #'    |CLINCHED_PLAYOFFS   |character |
#  #'    |CLINCHED_CONFERENCE |character |
#  #'    |CLINCHED_DIVISION   |character |
#  #'    |ELIMINATED_PLAYOFFS |character |
#  #'    |SOSA_REMAINING      |character |
#  #'
#  #'    **EastConfRemainingGames**
#  #'
#  #'
#  #'    |col_name         |types     |
#  #'    |:----------------|:---------|
#  #'    |TEAM             |character |
#  #'    |TEAM_ID          |character |
#  #'    |REMAINING_G      |character |
#  #'    |REMAINING_HOME_G |character |
#  #'    |REMAINING_AWAY_G |character |
#  #'
#  #'    **WestConfRemainingGames**
#  #'
#  #'
#  #'    |col_name         |types     |
#  #'    |:----------------|:---------|
#  #'    |TEAM             |character |
#  #'    |TEAM_ID          |character |
#  #'    |REMAINING_G      |character |
#  #'    |REMAINING_HOME_G |character |
#  #'    |REMAINING_AWAY_G |character |
#  #'
#  #' @importFrom jsonlite fromJSON toJSON
#  #' @importFrom dplyr filter select rename bind_cols bind_rows as_tibble
#  #' @import rvest
#  #' @export
#  #' @family WNBA League Functions
#  #' @details
#  #' ```r
#  #'  wnba_playoffpicture(league_id = '10', season_id = paste0(2, most_recent_wnba_season()))
#  #' ```
#  wnba_playoffpicture <- function(
    #      league_id = '10',
#      season_id = '22022',
#      ...){
#    
#    version <- "playoffpicture"
#    endpoint <- wnba_endpoint(version)
#    full_url <- endpoint
#    
#    params <- list(
#      LeagueID = league_id,
#      SeasonID = season_id
#    )
#    
#    tryCatch(
#      expr = {
#        
#        resp <- request_with_proxy(url = full_url, params = params, ...)
#        
#        df_list <- wnba_stats_map_result_sets(resp)
#        
#      },
#      error = function(e) {
#        cli::cli_alert_danger("{Sys.time()}: Invalid arguments or no playoff picture data available for {season}!")
#      },
#      warning = function(w) {
#      },
#      finally = {
#      }
#    )
#    return(df_list)
#  }
