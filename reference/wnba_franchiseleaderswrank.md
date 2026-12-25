# **Get WNBA Stats API Franchise Leaders with Rank**

**Get WNBA Stats API Franchise Leaders with Rank**

**Get WNBA Stats API Franchise Leaders with Rank**

## Usage

``` r
wnba_franchiseleaderswrank(
  league_id = "10",
  per_mode = "Totals",
  season_type = "Regular Season",
  team_id = "1611661324",
  ...
)
```

## Arguments

- league_id:

  league_id

- per_mode:

  per_mode

- season_type:

  season_type

- team_id:

  team_id

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Returns a named list of data frames: FranchiseLeaderswRank

**FranchiseLeaderswRank**

|  |  |  |
|----|----|----|
| col_name | types | description |
| LEAGUE_ID | character | League identifier ('10' = WNBA). |
| TEAM_ID | character | Unique team identifier. |
| TEAM | character | Team-side label or team identifier. |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| PLAYER | character | Player name. |
| SEASON_TYPE | character | Season type (1=pre-season, 2=regular season, 3=postseason, 4=off-season for ESPN; or string label for WNBA Stats). |
| ACTIVE_WITH_TEAM | character | 1 when the player is active with the team, otherwise 0. |
| GP | character | Games played. |
| MINUTES | character | Minutes played, formatted MM:SS (V3 PT-duration parsed) or decimal minutes (V2). |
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
| PF | character | Personal fouls. |
| STL | character | Steals. |
| TOV | character | Turnovers. |
| BLK | character | Blocks. |
| PTS | character | Points scored. |
| F_RANK_GP | character | Player's rank in franchise history by games played (1 = most). |
| F_RANK_MINUTES | character | Player's rank in franchise history by minutes (1 = most). |
| F_RANK_FGM | character | Player's rank in franchise history by field goals made (1 = most). |
| F_RANK_FGA | character | Player's rank in franchise history by field goal attempts (1 = most). |
| F_RANK_FG_PCT | character | Player's rank in franchise history by field goal percentage (1 = highest); empty for a player below the minimum attempts. |
| F_RANK_FG3M | character | Player's rank in franchise history by three-point field goals made (1 = most). |
| F_RANK_FG3A | character | Player's rank in franchise history by three-point field goal attempts (1 = most). |
| F_RANK_FG3_PCT | character | Player's rank in franchise history by three-point percentage (1 = highest); empty for a player below the minimum attempts. |
| F_RANK_FTM | character | Player's rank in franchise history by free throws made (1 = most). |
| F_RANK_FTA | character | Player's rank in franchise history by free throw attempts (1 = most). |
| F_RANK_FT_PCT | character | Player's rank in franchise history by free throw percentage (1 = highest); empty for a player below the minimum attempts. |
| F_RANK_OREB | character | Player's rank in franchise history by offensive rebounds (1 = most). |
| F_RANK_DREB | character | Player's rank in franchise history by defensive rebounds (1 = most). |
| F_RANK_REB | character | Player's rank in franchise history by total rebounds (1 = most). |
| F_RANK_AST | character | Player's rank in franchise history by assists (1 = most). |
| F_RANK_PF | character | Player's rank in franchise history by personal fouls committed (1 = most). |
| F_RANK_STL | character | Player's rank in franchise history by steals (1 = most). |
| F_RANK_TOV | character | Player's rank in franchise history by turnovers (1 = most). |
| F_RANK_BLK | character | Player's rank in franchise history by blocks (1 = most). |
| F_RANK_PTS | character | Player's rank in franchise history by points (1 = most). |

## Details

Franchise Leaders page on stats.wnba.com:
`stats.wnba.com/team/1611661324/franchise-leaders`

     wnba_franchiseleaderswrank(league_id = '10', team_id = '1611661324')

## See also

Other WNBA Franchise Functions:
[`wnba_franchisehistory()`](https://wehoop.sportsdataverse.org/reference/wnba_franchisehistory.md),
[`wnba_franchiseleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_franchiseleaders.md),
[`wnba_franchiseplayers()`](https://wehoop.sportsdataverse.org/reference/wnba_franchiseplayers.md)

## Author

Saiem Gilani
