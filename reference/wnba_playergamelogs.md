# **Get WNBA Stats API Player Game Logs**

**Get WNBA Stats API Player Game Logs**

**Get WNBA Stats API Player Game Logs**

## Usage

``` r
wnba_playergamelogs(
  date_from = "",
  date_to = "",
  game_segment = "",
  last_n_games = 0,
  league_id = "10",
  location = "",
  measure_type = "Base",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  player_id = "1628932",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  ...
)
```

## Arguments

- date_from:

  date_from

- date_to:

  date_to

- game_segment:

  game_segment

- last_n_games:

  last_n_games

- league_id:

  League - default: '00'. Other options include '10': WNBA, '20':
  G-League

- location:

  location

- measure_type:

  measure_type

- month:

  month

- opponent_team_id:

  opponent_team_id

- outcome:

  outcome

- po_round:

  po_round

- per_mode:

  per_mode

- period:

  period

- player_id:

  Player ID

- season:

  Season - format 2020-21

- season_segment:

  season_segment

- season_type:

  Season Type - Regular Season, Playoffs, All-Star

- team_id:

  team_id

- vs_conference:

  vs_conference

- vs_division:

  vs_division

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Return a named list of data frames: PlayerGameLogs

**PlayerGameLogs**

|  |  |  |
|----|----|----|
| col_name | types | description |
| SEASON_YEAR | character | Season year string ('YYYY-YY' format). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| GAME_ID | character | Unique game identifier. |
| GAME_DATE | character | Game date (YYYY-MM-DD). |
| MATCHUP | character | Matchup. |
| WL | character | Result of the game, "W" or "L". |
| MIN | character | Minutes played. |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| FG3M | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |
| FTM | character | Free throws made. |
| FTA | character | Free throw attempts. |
| FT_PCT | character | Free throw percentage (0-1). |
| OREB | character | Offensive rebounds. |
| DREB | character | Defensive rebounds. |
| REB | character | Total rebounds. |
| AST | character | Assists. |
| TOV | character | Turnovers. |
| STL | character | Steals. |
| BLK | character | Blocks. |
| BLKA | character | Shots by the player that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| NBA_FANTASY_PTS | character | Fantasy points under the NBA's fantasy scoring. |
| DD2 | character | Number of double-doubles. |
| TD3 | character | Number of triple-doubles. |
| WNBA_FANTASY_PTS | character | Fantasy points under the WNBA's fantasy scoring. |
| GP_RANK | character | Rank by games played among the rows of this table (1 = most). |
| W_RANK | character | Rank by wins among the rows of this table (1 = most). |
| L_RANK | character | Rank by losses among the rows of this table (1 = most). |
| W_PCT_RANK | character | Rank by winning percentage among the rows of this table (1 = highest). |
| MIN_RANK | character | Rank by minutes among the rows of this table (1 = most). |
| FGM_RANK | character | Rank by field goals made among the rows of this table (1 = most). |
| FGA_RANK | character | Rank by field goal attempts among the rows of this table (1 = most). |
| FG_PCT_RANK | character | Rank by field goal percentage among the rows of this table (1 = highest). |
| FG3M_RANK | character | Rank by three-point field goals made among the rows of this table (1 = most). |
| FG3A_RANK | character | Rank by three-point field goal attempts among the rows of this table (1 = most). |
| FG3_PCT_RANK | character | Rank by three-point percentage among the rows of this table (1 = highest). |
| FTM_RANK | character | Rank by free throws made among the rows of this table (1 = most). |
| FTA_RANK | character | Rank by free throw attempts among the rows of this table (1 = most). |
| FT_PCT_RANK | character | Rank by free throw percentage among the rows of this table (1 = highest). |
| OREB_RANK | character | Rank by offensive rebounds among the rows of this table (1 = most). |
| DREB_RANK | character | Rank by defensive rebounds among the rows of this table (1 = most). |
| REB_RANK | character | Rank by total rebounds among the rows of this table (1 = most). |
| AST_RANK | character | Rank by assists among the rows of this table (1 = most). |
| TOV_RANK | character | Rank by turnovers among the rows of this table (1 = most). |
| STL_RANK | character | Rank by steals among the rows of this table (1 = most). |
| BLK_RANK | character | Rank by blocks among the rows of this table (1 = most). |
| BLKA_RANK | character | Rank by own shots blocked by opponents among the rows of this table (1 = most). |
| PF_RANK | character | Rank by personal fouls committed among the rows of this table (1 = most). |
| PFD_RANK | character | Rank by personal fouls drawn among the rows of this table (1 = most). |
| PTS_RANK | character | Rank by points among the rows of this table (1 = most). |
| PLUS_MINUS_RANK | character | Rank by plus-minus among the rows of this table (1 = highest). |
| NBA_FANTASY_PTS_RANK | character | Rank by NBA fantasy points among the rows of this table (1 = most). |
| DD2_RANK | character | Rank by double-doubles among the rows of this table (1 = most). |
| TD3_RANK | character | Rank by triple-doubles among the rows of this table (1 = most). |
| WNBA_FANTASY_PTS_RANK | character | Rank by WNBA fantasy points among the rows of this table (1 = most). |
| AVAILABLE_FLAG | character | 1 when video is available for the game, otherwise 0; empty when not reported. |

## Details

     wnba_playergamelogs(player_id = '1628932')

## See also

[family_wnba_player](https://wehoop.sportsdataverse.org/reference/family_wnba_player.md)
lists every function in this family.

## Author

Saiem Gilani
