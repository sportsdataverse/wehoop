# **Get WNBA Stats API Boxscore Summary V2**

**Get WNBA Stats API Boxscore Summary V2 and Boxscore Player Tracking
V2**

`wnba_hustlestatsboxscore()` is defunct since wehoop 3.0.0: the WNBA
Stats endpoint no longer returns data, so it raises an error. It stays
exported for now and will be removed in a future release (no earlier
than 3.2.0).

## Usage

``` r
wnba_boxscoresummaryv2(game_id, ...)

wnba_boxscoreplayertrackv2(game_id, ...)

wnba_hustlestatsboxscore(game_id, ...)
```

## Arguments

- game_id:

  Game ID

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Returns a named list of data frames: AvailableVideo, GameInfo,
GameSummary, InactivePlayers, LastMeeting, LineScore, Officials,
OtherStats, SeasonSeries

**GameSummary**

Columns as documented in the shared
[wnba_boxscoresummaryv2_game_summary_schema](https://wehoop.sportsdataverse.org/reference/wnba_boxscoresummaryv2_game_summary_schema.md)
table.

**OtherStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| LEAGUE_ID | character | League identifier ('10' = WNBA). |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| PTS_PAINT | character | Points scored in the paint. |
| PTS_2ND_CHANCE | character | Second-chance points. |
| PTS_FB | character | Fast-break points. |
| LARGEST_LEAD | character | Largest lead during the game. |
| LEAD_CHANGES | character | Lead changes. |
| TIMES_TIED | character | Times tied. |
| TEAM_TURNOVERS | character | Team turnovers (turnovers credited to the team rather than a player). |
| TOTAL_TURNOVERS | character | Total turnovers (player + team). |
| TEAM_REBOUNDS | character | Team rebounds (rebounds credited to the team rather than a player). |
| PTS_OFF_TO | character | Points scored off turnovers. |

**Officials**

|             |           |                                       |
|-------------|-----------|---------------------------------------|
| col_name    | types     | description                           |
| OFFICIAL_ID | character | Unique official / referee identifier. |
| FIRST_NAME  | character | Player's first name.                  |
| LAST_NAME   | character | Player's last name.                   |
| JERSEY_NUM  | character | Jersey number worn by the player.     |

**InactivePlayers**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| JERSEY_NUM | character | Jersey number worn by the player. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |

**GameInfo**

|            |           |                         |
|------------|-----------|-------------------------|
| col_name   | types     | description             |
| GAME_DATE  | character | Game date (YYYY-MM-DD). |
| ATTENDANCE | character | Reported attendance.    |
| GAME_TIME  | character | Game start time.        |

**LineScore**

|                   |           |                                       |
|-------------------|-----------|---------------------------------------|
| col_name          | types     | description                           |
| GAME_DATE_EST     | character | Game date est.                        |
| GAME_SEQUENCE     | character | Game sequence.                        |
| GAME_ID           | character | Unique game identifier.               |
| TEAM_ID           | character | Unique team identifier.               |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY_NAME    | character | Team city name.                       |
| TEAM_NICKNAME     | character | Team nickname.                        |
| TEAM_WINS_LOSSES  | character | Team wins losses.                     |
| PTS_QTR1          | character | Pts qtr1.                             |
| PTS_QTR2          | character | Pts qtr2.                             |
| PTS_QTR3          | character | Pts qtr3.                             |
| PTS_QTR4          | character | Pts qtr4.                             |
| PTS_OT1           | character | Points scored in overtime 1.          |
| PTS_OT2           | character | Points scored in overtime 2.          |
| PTS_OT3           | character | Points scored in overtime 3.          |
| PTS_OT4           | character | Points scored in overtime 4.          |
| PTS_OT5           | character | Points scored in overtime 5.          |
| PTS_OT6           | character | Points scored in overtime 6.          |
| PTS_OT7           | character | Points scored in overtime 7.          |
| PTS_OT8           | character | Points scored in overtime 8.          |
| PTS_OT9           | character | Points scored in overtime 9.          |
| PTS_OT10          | character | Points scored in overtime 10.         |
| PTS               | character | Points scored.                        |

**LastMeeting**

Columns as documented in the shared
[wnba_boxscoresummaryv2_last_meeting_schema](https://wehoop.sportsdataverse.org/reference/wnba_boxscoresummaryv2_last_meeting_schema.md)
table.

**SeasonSeries**

Columns as documented in the shared
[wnba_boxscoresummaryv2_season_series_schema](https://wehoop.sportsdataverse.org/reference/wnba_boxscoresummaryv2_season_series_schema.md)
table.

**AvailableVideo**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| VIDEO_AVAILABLE_FLAG | character | Video available flag. |
| PT_AVAILABLE | character | 1 when player tracking data is available for the game, otherwise 0. |
| PT_XYZ_AVAILABLE | character | 1 when player tracking coordinates are available for the game, otherwise 0. |
| WH_STATUS | character | Wh status. |
| HUSTLE_STATUS | character | 1 when hustle stats are available for the game, otherwise 0. |
| HISTORICAL_STATUS | character | Historical availability flag for the game (0 or 1), as the API returns it. |

Returns a named list of data frames: PlayerStats, TeamStats

**PlayerStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MIN | character | Minutes played. |
| SPD | character | Average speed on the court, in miles per hour. |
| DIST | character | Distance covered, in miles. |
| ORBC | character | Offensive rebound chances. |
| DRBC | character | Defensive rebound chances. |
| RBC | character | Rebound chances, offensive and defensive. |
| TCHS | character | Touches (times in possession of the ball). |
| SAST | character | Secondary assists. |
| FTAST | character | Free throw assists. |
| PASS | character | Passes made. |
| AST | character | Assists. |
| CFGM | character | Contested field goals made. |
| CFGA | character | Contested field goal attempts. |
| CFG_PCT | character | Field goal percentage on contested shots (0-1). |
| UFGM | character | Uncontested field goals made. |
| UFGA | character | Uncontested field goal attempts. |
| UFG_PCT | character | Field goal percentage on uncontested shots (0-1). |
| FG_PCT | character | Field goal percentage (0-1). |
| DFGM | character | Opponent field goals made at the rim while defended by the player. |
| DFGA | character | Opponent field goal attempts at the rim while defended by the player. |
| DFG_PCT | character | Opponent field goal percentage at the rim while defended by the player (0-1). |

**TeamStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| MIN | character | Minutes played. |
| DIST | character | Distance covered, in miles. |
| ORBC | character | Offensive rebound chances. |
| DRBC | character | Defensive rebound chances. |
| RBC | character | Rebound chances, offensive and defensive. |
| TCHS | character | Touches (times in possession of the ball). |
| SAST | character | Secondary assists. |
| FTAST | character | Free throw assists. |
| PASS | character | Passes made. |
| AST | character | Assists. |
| CFGM | character | Contested field goals made. |
| CFGA | character | Contested field goal attempts. |
| CFG_PCT | character | Field goal percentage on contested shots (0-1). |
| UFGM | character | Uncontested field goals made. |
| UFGA | character | Uncontested field goal attempts. |
| UFG_PCT | character | Field goal percentage on uncontested shots (0-1). |
| FG_PCT | character | Field goal percentage (0-1). |
| DFGM | character | Opponent field goals made at the rim while defended by the team. |
| DFGA | character | Opponent field goal attempts at the rim while defended by the team. |
| DFG_PCT | character | Opponent field goal percentage at the rim while defended by the team (0-1). |

Returns a named list of data frames: HustleStatsAvailable, PlayerStats,
TeamStats

**HustleStatsAvailable**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| HUSTLE_STATUS | character | 1 when hustle stats are available for the game, otherwise 0. |

**PlayerStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MINUTES | character | Minutes played, formatted MM:SS (V3 PT-duration parsed) or decimal minutes (V2). |
| PTS | character | Points scored. |
| CONTESTED_SHOTS | character | Defensively contested shots. |
| CONTESTED_SHOTS_2PT | character | Contested two-point shots. |
| CONTESTED_SHOTS_3PT | character | Contested three-point shots. |
| DEFLECTIONS | character | Defensive deflections. |
| CHARGES_DRAWN | character | Charges drawn. |
| SCREEN_ASSISTS | character | Screen assists (resulting in a basket). |
| SCREEN_AST_PTS | character | Points teammates scored off screen assists. |
| OFF_LOOSE_BALLS_RECOVERED | character | Loose balls recovered on offense. |
| DEF_LOOSE_BALLS_RECOVERED | character | Loose balls recovered on defense. |
| LOOSE_BALLS_RECOVERED | character | Loose balls recovered. |
| OFF_BOXOUTS | character | Box-outs on offense. |
| DEF_BOXOUTS | character | Box-outs on defense. |
| BOX_OUT_PLAYER_TEAM_REBS | character | Box-outs by the player that ended in a rebound for the team. |
| BOX_OUT_PLAYER_REBS | character | Box-outs by the player that ended in a rebound for the player boxing out. |
| BOX_OUTS | character | Box-outs executed. |

**TeamStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| MINUTES | character | Minutes played, formatted MM:SS (V3 PT-duration parsed) or decimal minutes (V2). |
| PTS | character | Points scored. |
| CONTESTED_SHOTS | character | Defensively contested shots. |
| CONTESTED_SHOTS_2PT | character | Contested two-point shots. |
| CONTESTED_SHOTS_3PT | character | Contested three-point shots. |
| DEFLECTIONS | character | Defensive deflections. |
| CHARGES_DRAWN | character | Charges drawn. |
| SCREEN_ASSISTS | character | Screen assists (resulting in a basket). |
| SCREEN_AST_PTS | character | Points teammates scored off screen assists. |
| OFF_LOOSE_BALLS_RECOVERED | character | Loose balls recovered on offense. |
| DEF_LOOSE_BALLS_RECOVERED | character | Loose balls recovered on defense. |
| LOOSE_BALLS_RECOVERED | character | Loose balls recovered. |
| OFF_BOXOUTS | character | Box-outs on offense. |
| DEF_BOXOUTS | character | Box-outs on defense. |
| BOX_OUT_PLAYER_TEAM_REBS | character | Box-outs by the team that ended in a rebound for the team. |
| BOX_OUT_PLAYER_REBS | character | Box-outs by the team that ended in a rebound for the player boxing out. |
| BOX_OUTS | character | Box-outs executed. |

## Details

      wnba_boxscoresummaryv2(game_id = "1022200034")

      wnba_boxscoreplayertrackv2(game_id = "1022200034")

      wnba_hustlestatsboxscore(game_id = "1022200034")

## See also

Other WNBA Boxscore Functions:
[`wnba_boxscoretraditionalv2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv2.md),
[`wnba_gamerotation()`](https://wehoop.sportsdataverse.org/reference/wnba_gamerotation.md)

Other WNBA Hustle Functions:
[`wnba_leaguehustlestatsplayer()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguehustlestatsplayer.md)

## Author

Saiem Gilani
