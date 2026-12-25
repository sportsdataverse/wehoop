# **Get WNBA Stats API Team Dashboard by Clutch Splits**

**Get WNBA Stats API Team Dashboard by Clutch Splits**

**Get WNBA Stats API Team Dashboard by Clutch Splits**

**Get WNBA Stats API Team Dashboard by Game Splits**

**Get WNBA Stats API Team Dashboard by General Splits**

**Get WNBA Stats API Team Dashboard by Last N Games**

**Get WNBA Stats API Team Dashboard by Opponent**

**Get WNBA Stats API Team Dashboard by Shooting Splits**

**Get WNBA Stats API Team Dashboard by Team Performance**

**Get WNBA Stats API Team Dashboard Year over Year**

## Usage

``` r
wnba_teamdashboardbyclutch(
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
  pace_adjust = "N",
  plus_minus = "N",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  team_id = "1611661328",
  vs_conference = "",
  vs_division = "",
  ...
)

wnba_teamdashboardbygamesplits(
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
  pace_adjust = "N",
  plus_minus = "N",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  team_id = "1611661328",
  vs_conference = "",
  vs_division = "",
  ...
)

wnba_teamdashboardbygeneralsplits(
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
  pace_adjust = "N",
  plus_minus = "N",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  team_id = "1611661328",
  vs_conference = "",
  vs_division = "",
  ...
)

wnba_teamdashboardbylastngames(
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
  pace_adjust = "N",
  plus_minus = "N",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  team_id = "1611661328",
  vs_conference = "",
  vs_division = "",
  ...
)

wnba_teamdashboardbyopponent(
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
  pace_adjust = "N",
  plus_minus = "N",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  team_id = "1611661328",
  vs_conference = "",
  vs_division = "",
  ...
)

wnba_teamdashboardbyshootingsplits(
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
  pace_adjust = "N",
  plus_minus = "N",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  team_id = "1611661328",
  vs_conference = "",
  vs_division = "",
  ...
)

wnba_teamdashboardbyteamperformance(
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
  pace_adjust = "N",
  plus_minus = "N",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  team_id = "1611661328",
  vs_conference = "",
  vs_division = "",
  ...
)

wnba_teamdashboardbyyearoveryear(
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
  pace_adjust = "N",
  plus_minus = "N",
  po_round = "",
  per_mode = "Totals",
  period = 0,
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  team_id = "1611661328",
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

  league_id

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

- pace_adjust:

  pace_adjust

- plus_minus:

  plus_minus

- po_round:

  po_round

- per_mode:

  per_mode

- period:

  period

- rank:

  rank

- season:

  season

- season_segment:

  season_segment

- season_type:

  season_type

- shot_clock_range:

  shot_clock_range

- team_id:

  team_id

- vs_conference:

  vs_conference

- vs_division:

  vs_division

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Return a named list of data frames: Last10Sec3Point2TeamDashboard,
Last10Sec3PointTeamDashboard, Last1Min5PointTeamDashboard,
Last1MinPlusMinus5PointTeamDashboard, Last30Sec3Point2TeamDashboard,
Last30Sec3PointTeamDashboard, Last3Min5PointTeamDashboard,
Last3MinPlusMinus5PointTeamDashboard, Last5Min5PointTeamDashboard,
Last5MinPlusMinus5PointTeamDashboard, OverallTeamDashboard

**OverallTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**Last5Min5PointTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**Last3Min5PointTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**Last1Min5PointTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**Last30Sec3PointTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**Last10Sec3PointTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**Last5MinPlusMinus5PointTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**Last3MinPlusMinus5PointTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**Last1MinPlusMinus5PointTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**Last30Sec3Point2TeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**Last10Sec3Point2TeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

Return a named list of data frames: ByActualMarginTeamDashboard,
ByHalfTeamDashboard, ByPeriodTeamDashboard, ByScoreMarginTeamDashboard,
OverallTeamDashboard

**OverallTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**ByHalfTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**ByPeriodTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**ByScoreMarginTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**ByActualMarginTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

Return a named list of data frames: DaysRestTeamDashboard,
LocationTeamDashboard, MonthTeamDashboard, OverallTeamDashboard,
PrePostAllStarTeamDashboard, WinsLossesTeamDashboard

**OverallTeamDashboard**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Overall". |
| GROUP_VALUE | character | Season the row covers, such as "2023". |
| SEASON_YEAR | character | Season year string ('YYYY-YY' format). |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| W_PCT | character | Wins percentage (0-1 decimal). |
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
| BLKA | character | Shots by the team that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| GP_RANK | character | Rank by games played among the rows of this table (1 = most). |
| W_RANK | character | Rank by wins among the rows of this table (1 = most). |
| L_RANK | character | Rank by losses among the rows of this table (1 = fewest). |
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
| TOV_RANK | character | Rank by turnovers among the rows of this table (1 = fewest). |
| STL_RANK | character | Rank by steals among the rows of this table (1 = most). |
| BLK_RANK | character | Rank by blocks among the rows of this table (1 = most). |
| BLKA_RANK | character | Rank by own shots blocked by opponents among the rows of this table (1 = fewest). |
| PF_RANK | character | Rank by personal fouls committed among the rows of this table (1 = fewest). |
| PFD_RANK | character | Rank by personal fouls drawn among the rows of this table (1 = most). |
| PTS_RANK | character | Rank by points among the rows of this table (1 = most). |
| PLUS_MINUS_RANK | character | Rank by plus-minus among the rows of this table (1 = highest). |

**LocationTeamDashboard**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Location". |
| GROUP_VALUE | character | Where the games were played, "Home" or "Road". |
| TEAM_GAME_LOCATION | character | Where the games were played, "Home" or "Road". |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| W_PCT | character | Wins percentage (0-1 decimal). |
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
| BLKA | character | Shots by the team that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| GP_RANK | character | Rank by games played among the rows of this table (1 = most). |
| W_RANK | character | Rank by wins among the rows of this table (1 = most). |
| L_RANK | character | Rank by losses among the rows of this table (1 = fewest). |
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
| TOV_RANK | character | Rank by turnovers among the rows of this table (1 = fewest). |
| STL_RANK | character | Rank by steals among the rows of this table (1 = most). |
| BLK_RANK | character | Rank by blocks among the rows of this table (1 = most). |
| BLKA_RANK | character | Rank by own shots blocked by opponents among the rows of this table (1 = fewest). |
| PF_RANK | character | Rank by personal fouls committed among the rows of this table (1 = fewest). |
| PFD_RANK | character | Rank by personal fouls drawn among the rows of this table (1 = most). |
| PTS_RANK | character | Rank by points among the rows of this table (1 = most). |
| PLUS_MINUS_RANK | character | Rank by plus-minus among the rows of this table (1 = highest). |

**WinsLossesTeamDashboard**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Wins/Losses". |
| GROUP_VALUE | character | Result of the games, "Wins" or "Losses". |
| GAME_RESULT | character | Result of the games, "Wins" or "Losses". |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| W_PCT | character | Wins percentage (0-1 decimal). |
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
| BLKA | character | Shots by the team that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| GP_RANK | character | Rank by games played among the rows of this table (1 = most). |
| W_RANK | character | Rank by wins among the rows of this table (1 = most). |
| L_RANK | character | Rank by losses among the rows of this table (1 = fewest). |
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
| TOV_RANK | character | Rank by turnovers among the rows of this table (1 = fewest). |
| STL_RANK | character | Rank by steals among the rows of this table (1 = most). |
| BLK_RANK | character | Rank by blocks among the rows of this table (1 = most). |
| BLKA_RANK | character | Rank by own shots blocked by opponents among the rows of this table (1 = fewest). |
| PF_RANK | character | Rank by personal fouls committed among the rows of this table (1 = fewest). |
| PFD_RANK | character | Rank by personal fouls drawn among the rows of this table (1 = most). |
| PTS_RANK | character | Rank by points among the rows of this table (1 = most). |
| PLUS_MINUS_RANK | character | Rank by plus-minus among the rows of this table (1 = highest). |

**MonthTeamDashboard**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Month". |
| GROUP_VALUE | character | Month the games were played in, such as "June". |
| SEASON_MONTH_NAME | character | Month the games were played in, such as "June". |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| W_PCT | character | Wins percentage (0-1 decimal). |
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
| BLKA | character | Shots by the team that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| GP_RANK | character | Rank by games played among the rows of this table (1 = most). |
| W_RANK | character | Rank by wins among the rows of this table (1 = most). |
| L_RANK | character | Rank by losses among the rows of this table (1 = fewest). |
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
| TOV_RANK | character | Rank by turnovers among the rows of this table (1 = fewest). |
| STL_RANK | character | Rank by steals among the rows of this table (1 = most). |
| BLK_RANK | character | Rank by blocks among the rows of this table (1 = most). |
| BLKA_RANK | character | Rank by own shots blocked by opponents among the rows of this table (1 = fewest). |
| PF_RANK | character | Rank by personal fouls committed among the rows of this table (1 = fewest). |
| PFD_RANK | character | Rank by personal fouls drawn among the rows of this table (1 = most). |
| PTS_RANK | character | Rank by points among the rows of this table (1 = most). |
| PLUS_MINUS_RANK | character | Rank by plus-minus among the rows of this table (1 = highest). |

**PrePostAllStarTeamDashboard**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Pre/Post All-Star". |
| GROUP_VALUE | character | Part of the season, "Pre All-Star" or "Post All-Star". |
| SEASON_SEGMENT | character | Season segment filter ('Pre All-Star' / 'Post All-Star'). |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| W_PCT | character | Wins percentage (0-1 decimal). |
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
| BLKA | character | Shots by the team that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| GP_RANK | character | Rank by games played among the rows of this table (1 = most). |
| W_RANK | character | Rank by wins among the rows of this table (1 = most). |
| L_RANK | character | Rank by losses among the rows of this table (1 = fewest). |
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
| TOV_RANK | character | Rank by turnovers among the rows of this table (1 = fewest). |
| STL_RANK | character | Rank by steals among the rows of this table (1 = most). |
| BLK_RANK | character | Rank by blocks among the rows of this table (1 = most). |
| BLKA_RANK | character | Rank by own shots blocked by opponents among the rows of this table (1 = fewest). |
| PF_RANK | character | Rank by personal fouls committed among the rows of this table (1 = fewest). |
| PFD_RANK | character | Rank by personal fouls drawn among the rows of this table (1 = most). |
| PTS_RANK | character | Rank by points among the rows of this table (1 = most). |
| PLUS_MINUS_RANK | character | Rank by plus-minus among the rows of this table (1 = highest). |

**DaysRestTeamDashboard**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Days Rest". |
| GROUP_VALUE | character | Days of rest before the game, such as "0 Days Rest". |
| TEAM_DAYS_REST_RANGE | character | Days of rest before the game, such as "0 Days Rest". |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| W_PCT | character | Wins percentage (0-1 decimal). |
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
| BLKA | character | Shots by the team that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| GP_RANK | character | Rank by games played among the rows of this table (1 = most). |
| W_RANK | character | Rank by wins among the rows of this table (1 = most). |
| L_RANK | character | Rank by losses among the rows of this table (1 = fewest). |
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
| TOV_RANK | character | Rank by turnovers among the rows of this table (1 = fewest). |
| STL_RANK | character | Rank by steals among the rows of this table (1 = most). |
| BLK_RANK | character | Rank by blocks among the rows of this table (1 = most). |
| BLKA_RANK | character | Rank by own shots blocked by opponents among the rows of this table (1 = fewest). |
| PF_RANK | character | Rank by personal fouls committed among the rows of this table (1 = fewest). |
| PFD_RANK | character | Rank by personal fouls drawn among the rows of this table (1 = most). |
| PTS_RANK | character | Rank by points among the rows of this table (1 = most). |
| PLUS_MINUS_RANK | character | Rank by plus-minus among the rows of this table (1 = highest). |

Return a named list of data frames: GameNumberTeamDashboard,
Last10TeamDashboard, Last15TeamDashboard, Last20TeamDashboard,
Last5TeamDashboard, OverallTeamDashboard

**OverallTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**Last5TeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**Last10TeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**Last15TeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**Last20TeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**GameNumberTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

Return a named list of data frames: ConferenceTeamDashboard,
DivisionTeamDashboard, OpponentTeamDashboard, OverallTeamDashboard

**OverallTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**ConferenceTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**DivisionTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**OpponentTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

Return a named list of data frames: AssistedBy,
AssitedShotTeamDashboard, OverallTeamDashboard, Shot5FTTeamDashboard,
Shot8FTTeamDashboard, ShotAreaTeamDashboard, ShotTypeTeamDashboard

**OverallTeamDashboard**

Columns as documented in the shared
[wnba_shooting_splits_schema](https://wehoop.sportsdataverse.org/reference/wnba_shooting_splits_schema.md)
table.

**Shot5FTTeamDashboard**

Columns as documented in the shared
[wnba_shooting_splits_schema](https://wehoop.sportsdataverse.org/reference/wnba_shooting_splits_schema.md)
table.

**Shot8FTTeamDashboard**

Columns as documented in the shared
[wnba_shooting_splits_schema](https://wehoop.sportsdataverse.org/reference/wnba_shooting_splits_schema.md)
table.

**ShotAreaTeamDashboard**

Columns as documented in the shared
[wnba_shooting_splits_schema](https://wehoop.sportsdataverse.org/reference/wnba_shooting_splits_schema.md)
table.

**AssitedShotTeamDashboard**

Columns as documented in the shared
[wnba_shooting_splits_schema](https://wehoop.sportsdataverse.org/reference/wnba_shooting_splits_schema.md)
table.

**ShotTypeTeamDashboard**

Columns as documented in the shared
[wnba_shooting_splits_schema](https://wehoop.sportsdataverse.org/reference/wnba_shooting_splits_schema.md)
table.

**AssistedBy**

Columns as documented in the shared
[wnba_shooting_splits_assisted_by_schema](https://wehoop.sportsdataverse.org/reference/wnba_shooting_splits_assisted_by_schema.md)
table.

Return a named list of data frames: OverallTeamDashboard,
PointsScoredTeamDashboard, PontsAgainstTeamDashboard,
ScoreDifferentialTeamDashboard

**OverallTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**ScoreDifferentialTeamDashboard**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Score Differential". |
| GROUP_VALUE_ORDER | character | Sort order the API gives the row; filled on the "All" rows, otherwise null. |
| GROUP_VALUE | character | Game result the row covers, "W" or "L". |
| GROUP_VALUE_2 | character | Final margin range, such as "6-10 Points", or "All" for every margin. |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| W_PCT | character | Wins percentage (0-1 decimal). |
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
| BLKA | character | Shots by the team that opponents blocked. |
| PF | character | Personal fouls. |
| PFD | character | Personal fouls drawn. |
| PTS | character | Points scored. |
| PLUS_MINUS | character | Plus/minus point differential while on court. |
| GP_RANK | character | Rank by games played among the rows of this table (1 = most). |
| W_RANK | character | Rank by wins among the rows of this table (1 = most). |
| L_RANK | character | Rank by losses among the rows of this table (1 = fewest). |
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
| TOV_RANK | character | Rank by turnovers among the rows of this table (1 = fewest). |
| STL_RANK | character | Rank by steals among the rows of this table (1 = most). |
| BLK_RANK | character | Rank by blocks among the rows of this table (1 = most). |
| BLKA_RANK | character | Rank by own shots blocked by opponents among the rows of this table (1 = fewest). |
| PF_RANK | character | Rank by personal fouls committed among the rows of this table (1 = fewest). |
| PFD_RANK | character | Rank by personal fouls drawn among the rows of this table (1 = most). |
| PTS_RANK | character | Rank by points among the rows of this table (1 = most). |
| PLUS_MINUS_RANK | character | Rank by plus-minus among the rows of this table (1 = highest). |

**PointsScoredTeamDashboard**

Same columns as the **ScoreDifferentialTeamDashboard** table above.

**PontsAgainstTeamDashboard**

Same columns as the **ScoreDifferentialTeamDashboard** table above.

Return a named list of data frames: ByYearTeamDashboard,
OverallTeamDashboard

**OverallTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

**ByYearTeamDashboard**

Columns as documented in the shared
[wnba_team_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_team_dashboard_schema.md)
table.

## Details

      wnba_teamdashboardbyclutch(team_id = '1611661328', season = most_recent_wnba_season() - 1)

      wnba_teamdashboardbygamesplits(team_id = '1611661328', season = most_recent_wnba_season() - 1)

      wnba_teamdashboardbygeneralsplits(team_id = '1611661328', season = most_recent_wnba_season() - 1)

      wnba_teamdashboardbylastngames(team_id = '1611661328', season = most_recent_wnba_season() - 1)

      wnba_teamdashboardbyopponent(team_id = '1611661328', season = most_recent_wnba_season() - 1)

Team Dashboard by Shooting Splits page on stats.wnba.com:
`stats.wnba.com/team/1611661328/shooting/`

      wnba_teamdashboardbyshootingsplits(team_id = '1611661328', season = most_recent_wnba_season() - 1)

      wnba_teamdashboardbyteamperformance(team_id = '1611661328', season = most_recent_wnba_season() - 1)

      wnba_teamdashboardbyyearoveryear(team_id = '1611661328', season = most_recent_wnba_season() - 1)

## See also

[family_wnba_team](https://wehoop.sportsdataverse.org/reference/family_wnba_team.md)
lists every function in this family.

Other WNBA Clutch Functions:
[`wnba_leaguedashteamclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashteamclutch.md),
[`wnba_playerdashboardbyclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_playerdashboardbyclutch.md)

Other WNBA Shooting Functions:
[`wnba_leaguedashplayershotlocations()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayershotlocations.md),
[`wnba_leaguedashteamshotlocations()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashteamshotlocations.md),
[`wnba_playerdashboardbyclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_playerdashboardbyclutch.md),
[`wnba_shotchartdetail()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartdetail.md),
[`wnba_shotchartleaguewide()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartleaguewide.md),
[`wnba_shotchartlineupdetail()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartlineupdetail.md)

## Author

Saiem Gilani
