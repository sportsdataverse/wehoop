# **Get WNBA Stats API Cumulative Player Stats**

**Get WNBA Stats API Cumulative Player Stats**

**Get WNBA Stats API Cumulative Player Stats**

## Usage

``` r
wnba_cumestatsplayer(
  game_ids = "1022200018",
  league_id = "10",
  player_id = "204319",
  season = "2021-22",
  season_type = "Regular Season",
  team_id = "",
  ...
)
```

## Arguments

- game_ids:

  game_ids

- league_id:

  league_id

- player_id:

  player_id

- season:

  season

- season_type:

  season_type

- team_id:

  team_id

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Return a named list of data frames: GameByGameStats, TotalPlayerStats

**GameByGameStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| DATE_EST | character | Date of the game (Eastern time). |
| VISITOR_TEAM | character | Nickname of the visiting team. |
| HOME_TEAM | character | Nickname of the home team. |
| GP | character | Games played. |
| GS | character | Games started. |
| ACTUAL_MINUTES | character | Whole minutes played. |
| ACTUAL_SECONDS | character | Seconds played beyond the whole minutes in \`ACTUAL_MINUTES\`. |
| FG | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| FG3 | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |
| FT | character | Free throws made. |
| FTA | character | Free throw attempts. |
| FT_PCT | character | Free throw percentage (0-1). |
| OFF_REB | character | Offensive rebounds. |
| DEF_REB | character | Defensive rebounds. |
| TOT_REB | character | Total rebounds. |
| AVG_TOT_REB | character | Average rebounds per game over the games requested. |
| AST | character | Assists. |
| PF | character | Personal fouls. |
| DQ | character | Disqualifications (fouling out). |
| STL | character | Steals. |
| TURNOVERS | character | Total turnovers. |
| BLK | character | Blocks. |
| PTS | character | Points scored. |
| AVG_PTS | character | Average points per game over the games requested. |

**TotalPlayerStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| DISPLAY_FI_LAST | character | First initial and last name, such as "A. Thomas". |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| JERSEY_NUM | character | Jersey number worn by the player. |
| GP | character | Games played. |
| GS | character | Games started. |
| ACTUAL_MINUTES | character | Whole minutes played. |
| ACTUAL_SECONDS | character | Seconds played beyond the whole minutes in \`ACTUAL_MINUTES\`. |
| FG | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| FG3 | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |
| FT | character | Free throws made. |
| FTA | character | Free throw attempts. |
| FT_PCT | character | Free throw percentage (0-1). |
| OFF_REB | character | Offensive rebounds. |
| DEF_REB | character | Defensive rebounds. |
| TOT_REB | character | Total rebounds. |
| AST | character | Assists. |
| PF | character | Personal fouls. |
| DQ | character | Disqualifications (fouling out). |
| STL | character | Steals. |
| TURNOVERS | character | Total turnovers. |
| BLK | character | Blocks. |
| PTS | character | Points scored. |
| MAX_ACTUAL_MINUTES | character | Most whole minutes played in one of the games. |
| MAX_ACTUAL_SECONDS | character | Seconds beyond the whole minutes in \`MAX_ACTUAL_MINUTES\`. |
| MAX_REB | character | Most rebounds in one of the games. |
| MAX_AST | character | Most assists in one of the games. |
| MAX_STL | character | Most steals in one of the games. |
| MAX_TURNOVERS | character | Most turnovers in one of the games. |
| MAX_BLK | character | Most blocks in one of the games. |
| MAX_PTS | character | Most points in one of the games. |
| AVG_ACTUAL_MINUTES | character | Whole minutes of the average playing time per game. |
| AVG_ACTUAL_SECONDS | character | Seconds of the average playing time beyond \`AVG_ACTUAL_MINUTES\`. |
| AVG_TOT_REB | character | Average rebounds per game over the games requested. |
| AVG_AST | character | Average assists per game over the games requested. |
| AVG_STL | character | Average steals per game over the games requested. |
| AVG_TURNOVERS | character | The average turnovers committed per game. |
| AVG_BLK | character | Average blocks per game over the games requested. |
| AVG_PTS | character | Average points per game over the games requested. |
| PER_MIN_TOT_REB | character | Rebounds per 40 minutes played. |
| PER_MIN_AST | character | Assists per 40 minutes played. |
| PER_MIN_STL | character | Steals per 40 minutes played. |
| PER_MIN_TURNOVERS | character | Turnovers per 40 minutes played. |
| PER_MIN_BLK | character | Blocks per 40 minutes played. |
| PER_MIN_PTS | character | Points per 40 minutes played. |

## Details

      wnba_cumestatsplayer(game_ids = "1022200018", player_id = "204319", season = "2021-22")

## See also

Other WNBA Cume Functions:
[`wnba_cumestatsplayergames()`](https://wehoop.sportsdataverse.org/reference/wnba_cumestatsplayergames.md),
[`wnba_cumestatsteam()`](https://wehoop.sportsdataverse.org/reference/wnba_cumestatsteam.md),
[`wnba_cumestatsteamgames()`](https://wehoop.sportsdataverse.org/reference/wnba_cumestatsteamgames.md)

## Author

Saiem Gilani
