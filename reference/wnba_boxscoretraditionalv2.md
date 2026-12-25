# **Get WNBA Stats API Boxscore Traditional V2**

**Get WNBA Stats API Boxscore Traditional V2**

**Get WNBA Stats API Boxscore Traditional V2**

**Get WNBA Stats API Boxscore Advanced V2**

**Get WNBA Stats API Boxscore Four Factors V2**

**Get WNBA Stats API Boxscore Misc V2**

**Get WNBA Stats API Boxscore Scoring V2**

**Get WNBA Stats API Boxscore Usage V2**

## Usage

``` r
wnba_boxscoretraditionalv2(
  game_id,
  start_period = 0,
  end_period = 14,
  start_range = 0,
  end_range = 0,
  range_type = 0,
  ...
)

wnba_boxscoreadvancedv2(
  game_id,
  start_period = 0,
  end_period = 14,
  start_range = 0,
  end_range = 0,
  range_type = 0,
  ...
)

wnba_boxscorefourfactorsv2(
  game_id,
  start_period = 0,
  end_period = 14,
  start_range = 0,
  end_range = 0,
  range_type = 0,
  ...
)

wnba_boxscoremiscv2(
  game_id,
  start_period = 0,
  end_period = 14,
  start_range = 0,
  end_range = 0,
  range_type = 0,
  ...
)

wnba_boxscorescoringv2(
  game_id,
  start_period = 0,
  end_period = 14,
  start_range = 0,
  end_range = 0,
  range_type = 0,
  ...
)

wnba_boxscoreusagev2(
  game_id,
  start_period = 0,
  end_period = 14,
  start_range = 0,
  end_range = 0,
  range_type = 0,
  ...
)
```

## Arguments

- game_id:

  Game ID

- start_period:

  start_period

- end_period:

  end_period

- start_range:

  start_range

- end_range:

  end_range

- range_type:

  range_type

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

A list of data frames: PlayerStats, TeamStarterBenchStats, TeamStats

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
| NICKNAME | character | Team or athlete nickname. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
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
| STL | character | Steals. |
| BLK | character | Blocks. |
| TO | character | Turnovers. |
| PF | character | Personal fouls. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |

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
| STL | character | Steals. |
| BLK | character | Blocks. |
| TO | character | Turnovers. |
| PF | character | Personal fouls. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |

**TeamStarterBenchStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| STARTERS_BENCH | character | Group of players the row covers, "Starters" or "Bench". |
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
| STL | character | Steals. |
| BLK | character | Blocks. |
| TO | character | Turnovers. |
| PF | character | Personal fouls. |
| PTS | character | Points scored. |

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
| NICKNAME | character | Team or athlete nickname. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MIN | character | Minutes played. |
| E_OFF_RATING | character | Estimated points the team scored per 100 possessions with the player on the court. |
| OFF_RATING | character | Offensive rating (points produced per 100 possessions). |
| E_DEF_RATING | character | Estimated points the team allowed per 100 possessions with the player on the court. |
| DEF_RATING | character | Defensive rating (points allowed per 100 possessions). |
| E_NET_RATING | character | Estimated net rating: offensive rating minus defensive rating. |
| NET_RATING | character | Net rating (off rating - def rating). |
| AST_PCT | character | Assist percentage (0-1). |
| AST_TOV | character | Assists per turnover. |
| AST_RATIO | character | Assist ratio (assists per 100 possessions used). |
| OREB_PCT | character | Offensive rebound percentage (0-1). |
| DREB_PCT | character | Defensive rebound percentage (0-1). |
| REB_PCT | character | Total rebound percentage (0-1). |
| TM_TOV_PCT | character | Player's turnovers relative to possessions used. |
| EFG_PCT | character | Effective field goal percentage (0-1). |
| TS_PCT | character | True shooting percentage (0-1). |
| USG_PCT | character | Usage percentage (0-1). |
| E_USG_PCT | character | Estimated share of the team's possessions the player used while on the court. |
| E_PACE | character | Estimated team possessions per game with the player on the court. |
| PACE | character | Possessions per 48 minutes. |
| PACE_PER40 | character | Pace per40. |
| POSS | character | Possessions the player was on the court for. |
| PIE | character | Player Impact Estimate (0-1). |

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
| E_OFF_RATING | character | Estimated offensive rating: points scored per 100 possessions. |
| OFF_RATING | character | Offensive rating (points produced per 100 possessions). |
| E_DEF_RATING | character | Estimated defensive rating: points allowed per 100 possessions. |
| DEF_RATING | character | Defensive rating (points allowed per 100 possessions). |
| E_NET_RATING | character | Estimated net rating: offensive rating minus defensive rating. |
| NET_RATING | character | Net rating (off rating - def rating). |
| AST_PCT | character | Assist percentage (0-1). |
| AST_TOV | character | Assists per turnover. |
| AST_RATIO | character | Assist ratio (assists per 100 possessions used). |
| OREB_PCT | character | Offensive rebound percentage (0-1). |
| DREB_PCT | character | Defensive rebound percentage (0-1). |
| REB_PCT | character | Total rebound percentage (0-1). |
| E_TM_TOV_PCT | character | Estimated turnovers as a share of possessions. |
| TM_TOV_PCT | character | Turnovers as a share of possessions. |
| EFG_PCT | character | Effective field goal percentage (0-1). |
| TS_PCT | character | True shooting percentage (0-1). |
| USG_PCT | character | Usage percentage (0-1). |
| E_USG_PCT | character | Estimated usage percentage, as the API reports it for the team. |
| E_PACE | character | Estimated pace: possessions per game. |
| PACE | character | Possessions per 48 minutes. |
| PACE_PER40 | character | Pace per40. |
| POSS | character | Number of possessions. |
| PIE | character | Player Impact Estimate (0-1). |

Returns a named list of data frames: sqlPlayersFourFactors,
sqlTeamFourFactors

**sqlPlayersFourFactors**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MIN | character | Minutes played. |
| EFG_PCT | character | Effective field goal percentage (0-1). |
| FTA_RATE | character | Free throw attempt rate (FTA / FGA). |
| TM_TOV_PCT | character | Team's turnovers as a share of possessions with the player on the court. |
| OREB_PCT | character | Offensive rebound percentage (0-1). |
| OPP_EFG_PCT | character | Opponents' effective field goal percentage with the player on the court (0-1). |
| OPP_FTA_RATE | character | Opponents' free throw attempts per field goal attempt with the player on the court. |
| OPP_TOV_PCT | character | Opponents' turnovers as a share of their possessions with the player on the court (0-1). |
| OPP_OREB_PCT | character | Opponents' offensive rebound percentage with the player on the court (0-1). |

**sqlTeamsFourFactors**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| MIN | character | Minutes played. |
| EFG_PCT | character | Effective field goal percentage (0-1). |
| FTA_RATE | character | Free throw attempt rate (FTA / FGA). |
| TM_TOV_PCT | character | Turnovers as a share of possessions. |
| OREB_PCT | character | Offensive rebound percentage (0-1). |
| OPP_EFG_PCT | character | Opponents' effective field goal percentage (0-1). |
| OPP_FTA_RATE | character | Opponents' free throw attempts per field goal attempt. |
| OPP_TOV_PCT | character | Opponents' turnovers as a share of their possessions (0-1). |
| OPP_OREB_PCT | character | Opponents' offensive rebound percentage (0-1). |

Returns a named list of data frames: sqlPlayersMisc, sqlTeamsMisc

**sqlPlayersMisc**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MIN | character | Minutes played. |
| PTS_OFF_TOV | character | Points scored off opponent turnovers. |
| PTS_2ND_CHANCE | character | Second-chance points. |
| PTS_FB | character | Fast-break points. |
| PTS_PAINT | character | Points scored in the paint. |
| OPP_PTS_OFF_TOV | character | Points opponents scored off turnovers with the player on the court. |
| OPP_PTS_2ND_CHANCE | character | Second-chance points scored by opponents with the player on the court. |
| OPP_PTS_FB | character | Fast-break points scored by opponents with the player on the court. |
| OPP_PTS_PAINT | character | Points opponents scored in the paint with the player on the court. |
| BLK | character | Blocks. |
| BLKA | character | Shots by the player that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |

**sqlTeamsMisc**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| MIN | character | Minutes played. |
| PTS_OFF_TOV | character | Points scored off opponent turnovers. |
| PTS_2ND_CHANCE | character | Second-chance points. |
| PTS_FB | character | Fast-break points. |
| PTS_PAINT | character | Points scored in the paint. |
| OPP_PTS_OFF_TOV | character | Points opponents scored off turnovers. |
| OPP_PTS_2ND_CHANCE | character | Second-chance points scored by opponents. |
| OPP_PTS_FB | character | Fast-break points scored by opponents. |
| OPP_PTS_PAINT | character | Points opponents scored in the paint. |
| BLK | character | Blocks. |
| BLKA | character | Shots by the team that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |

Returns a named list of data frames: sqlPlayersScoring, sqlTeamsScoring

**sqlPlayersScoring**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MIN | character | Minutes played. |
| PCT_FGA_2PT | character | Share of field goal attempts that were two-pointers (0-1). |
| PCT_FGA_3PT | character | Share of field goal attempts that were three-pointers (0-1). |
| PCT_PTS_2PT | character | Share of points scored on two-pointers (0-1). |
| PCT_PTS_2PT_MR | character | Share of points scored on mid-range two-pointers (0-1). |
| PCT_PTS_3PT | character | Share of points scored on three-pointers (0-1). |
| PCT_PTS_FB | character | Share of points scored on fast breaks (0-1). |
| PCT_PTS_FT | character | Share of points scored on free throws (0-1). |
| PCT_PTS_OFF_TOV | character | Share of points scored off turnovers (0-1). |
| PCT_PTS_PAINT | character | Share of points scored in the paint (0-1). |
| PCT_AST_2PM | character | Share of made two-point field goals that were assisted (0-1). |
| PCT_UAST_2PM | character | Share of made two-point field goals that were unassisted (0-1). |
| PCT_AST_3PM | character | Share of made three-point field goals that were assisted (0-1). |
| PCT_UAST_3PM | character | Share of made three-point field goals that were unassisted (0-1). |
| PCT_AST_FGM | character | Share of made field goals that were assisted (0-1). |
| PCT_UAST_FGM | character | Share of made field goals that were unassisted (0-1). |

**sqlTeamsScoring**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| MIN | character | Minutes played. |
| PCT_FGA_2PT | character | Share of field goal attempts that were two-pointers (0-1). |
| PCT_FGA_3PT | character | Share of field goal attempts that were three-pointers (0-1). |
| PCT_PTS_2PT | character | Share of points scored on two-pointers (0-1). |
| PCT_PTS_2PT_MR | character | Share of points scored on mid-range two-pointers (0-1). |
| PCT_PTS_3PT | character | Share of points scored on three-pointers (0-1). |
| PCT_PTS_FB | character | Share of points scored on fast breaks (0-1). |
| PCT_PTS_FT | character | Share of points scored on free throws (0-1). |
| PCT_PTS_OFF_TOV | character | Share of points scored off turnovers (0-1). |
| PCT_PTS_PAINT | character | Share of points scored in the paint (0-1). |
| PCT_AST_2PM | character | Share of made two-point field goals that were assisted (0-1). |
| PCT_UAST_2PM | character | Share of made two-point field goals that were unassisted (0-1). |
| PCT_AST_3PM | character | Share of made three-point field goals that were assisted (0-1). |
| PCT_UAST_3PM | character | Share of made three-point field goals that were unassisted (0-1). |
| PCT_AST_FGM | character | Share of made field goals that were assisted (0-1). |
| PCT_UAST_FGM | character | Share of made field goals that were unassisted (0-1). |

Returns a named list of data frames: sqlPlayersUsage, sqlTeamsUsage

**sqlPlayersUsage**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| START_POSITION | character | Starting position: "G", "F" or "C"; blank for a player who did not start. |
| COMMENT | character | Player status / inactive reason (e.g. 'DNP - Coach's Decision', 'Inactive'). |
| MIN | character | Minutes played. |
| USG_PCT | character | Usage percentage (0-1). |
| PCT_FGM | character | Player's share of the team's field goals made while on the court (0-1). |
| PCT_FGA | character | Player's share of the team's field goal attempts while on the court (0-1). |
| PCT_FG3M | character | Player's share of the team's three-point field goals made while on the court (0-1). |
| PCT_FG3A | character | Player's share of the team's three-point field goal attempts while on the court (0-1). |
| PCT_FTM | character | Player's share of the team's free throws made while on the court (0-1). |
| PCT_FTA | character | Player's share of the team's free throw attempts while on the court (0-1). |
| PCT_OREB | character | Player's share of the team's offensive rebounds while on the court (0-1). |
| PCT_DREB | character | Player's share of the team's defensive rebounds while on the court (0-1). |
| PCT_REB | character | Player's share of the team's rebounds while on the court (0-1). |
| PCT_AST | character | Player's share of the team's assists while on the court (0-1). |
| PCT_TOV | character | Player's share of the team's turnovers while on the court (0-1). |
| PCT_STL | character | Player's share of the team's steals while on the court (0-1). |
| PCT_BLK | character | Player's share of the team's blocks while on the court (0-1). |
| PCT_BLKA | character | Player's share of the team's own shots blocked by opponents while on the court (0-1). |
| PCT_PF | character | Player's share of the team's personal fouls while on the court (0-1). |
| PCT_PFD | character | Player's share of the team's personal fouls drawn while on the court (0-1). |
| PCT_PTS | character | Player's share of the team's points while on the court (0-1). |

**sqlTeamsUsage**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GAME_ID | character | Unique game identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| MIN | character | Minutes played. |
| USG_PCT | character | Usage percentage (0-1). |
| PCT_FGM | character | Share of the team's field goals made (0-1). |
| PCT_FGA | character | Share of the team's field goal attempts (0-1). |
| PCT_FG3M | character | Share of the team's three-point field goals made (0-1). |
| PCT_FG3A | character | Share of the team's three-point field goal attempts (0-1). |
| PCT_FTM | character | Share of the team's free throws made (0-1). |
| PCT_FTA | character | Share of the team's free throw attempts (0-1). |
| PCT_OREB | character | Share of the team's offensive rebounds (0-1). |
| PCT_DREB | character | Share of the team's defensive rebounds (0-1). |
| PCT_REB | character | Share of the team's rebounds (0-1). |
| PCT_AST | character | Share of the team's assists (0-1). |
| PCT_TOV | character | Share of the team's turnovers (0-1). |
| PCT_STL | character | Share of the team's steals (0-1). |
| PCT_BLK | character | Share of the team's blocks (0-1). |
| PCT_BLKA | character | Share of the team's own shots blocked by opponents (0-1). |
| PCT_PF | character | Share of the team's personal fouls (0-1). |
| PCT_PFD | character | Share of the team's personal fouls drawn (0-1). |
| PCT_PTS | character | Share of the team's points (0-1). |

## Details

      wnba_boxscoretraditionalv2(game_id = "1022200034")

      wnba_boxscoreadvancedv2(game_id = "1022200034")

      wnba_boxscorefourfactorsv2(game_id = "1022200034")

      wnba_boxscoremiscv2(game_id = "1022200034")

      wnba_boxscorescoringv2(game_id = "1022200034")

      wnba_boxscoreusagev2(game_id = "1022200034")

## See also

Other WNBA Boxscore Functions:
[`wnba_boxscoresummaryv2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoreplayertrackv2.md),
[`wnba_gamerotation()`](https://wehoop.sportsdataverse.org/reference/wnba_gamerotation.md)

## Author

Saiem Gilani
