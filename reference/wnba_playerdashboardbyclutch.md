# **Get WNBA Stats API Player Dashboard by Clutch Splits**

**Get WNBA Stats API Player Dashboard by Clutch Splits**

**Get WNBA Stats API Player Dashboard by Clutch Splits**

**Get WNBA Stats API Player Dashboard by Game Splits**

**Get WNBA Stats API Player Dashboard by General Splits**

**Get WNBA Stats API Player Dashboard by Last N Games**

**Get WNBA Stats API Player Dashboard by Opponent**

**Get WNBA Stats API Player Dashboard by Shooting Splits**

**Get WNBA Stats API Player Dashboard by Team Performance**

**Get WNBA Stats API Player Dashboard Year over Year**

## Usage

``` r
wnba_playerdashboardbyclutch(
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
  pace_adjust = "N",
  per_mode = "Totals",
  period = 0,
  player_id = "1628932",
  plus_minus = "N",
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  vs_conference = "",
  vs_division = "",
  ...
)

wnba_playerdashboardbygamesplits(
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
  pace_adjust = "N",
  per_mode = "Totals",
  period = 0,
  player_id = "1628932",
  plus_minus = "N",
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  vs_conference = "",
  vs_division = "",
  ...
)

wnba_playerdashboardbygeneralsplits(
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
  pace_adjust = "N",
  per_mode = "Totals",
  period = 0,
  player_id = "1628932",
  plus_minus = "N",
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  vs_conference = "",
  vs_division = "",
  ...
)

wnba_playerdashboardbylastngames(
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
  pace_adjust = "N",
  per_mode = "Totals",
  period = 0,
  player_id = "1628932",
  plus_minus = "N",
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  vs_conference = "",
  vs_division = "",
  ...
)

wnba_playerdashboardbyopponent(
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
  pace_adjust = "N",
  per_mode = "Totals",
  period = 0,
  player_id = "1628932",
  plus_minus = "N",
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  vs_conference = "",
  vs_division = "",
  ...
)

wnba_playerdashboardbyshootingsplits(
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
  pace_adjust = "N",
  per_mode = "Totals",
  period = 0,
  player_id = "1628932",
  plus_minus = "N",
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  vs_conference = "",
  vs_division = "",
  ...
)

wnba_playerdashboardbyteamperformance(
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
  pace_adjust = "N",
  per_mode = "Totals",
  period = 0,
  player_id = "1628932",
  plus_minus = "N",
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  vs_conference = "",
  vs_division = "",
  ...
)

wnba_playerdashboardbyyearoveryear(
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
  pace_adjust = "N",
  per_mode = "Totals",
  period = 0,
  player_id = "1628932",
  plus_minus = "N",
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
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

- po_round:

  po_round

- pace_adjust:

  pace_adjust

- per_mode:

  per_mode

- period:

  period

- player_id:

  player_id

- plus_minus:

  plus_minus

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

- vs_conference:

  vs_conference

- vs_division:

  vs_division

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Return a named list of data frames: Last10Sec3Point2PlayerDashboard,
Last10Sec3PointPlayerDashboard, Last1Min5PointPlayerDashboard,
Last1MinPlusMinus5PointPlayerDashboard, Last30Sec3Point2PlayerDashboard,
Last30Sec3PointPlayerDashboard, Last3Min5PointPlayerDashboard,
Last3MinPlusMinus5PointPlayerDashboard, Last5Min5PointPlayerDashboard,
Last5MinPlusMinus5PointPlayerDashboard, OverallPlayerDashboard

**OverallPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**Last5Min5PointPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**Last3Min5PointPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**Last1Min5PointPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**Last30Sec3PointPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**Last10Sec3PointPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**Last5MinPlusMinus5PointPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**Last3MinPlusMinus5PointPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**Last1MinPlusMinus5PointPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**Last30Sec3Point2PlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**Last10Sec3Point2PlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

Return a named list of data frames: ByActualMarginPlayerDashboard,
ByHalfPlayerDashboard, ByPeriodPlayerDashboard,
ByScoreMarginPlayerDashboard, OverallPlayerDashboard

**OverallPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**ByHalfPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**ByPeriodPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**ByScoreMarginPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**ByActualMarginPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

Return a named list of data frames: DaysRestPlayerDashboard,
LocationPlayerDashboard, MonthPlayerDashboard, OverallPlayerDashboard,
PrePostAllStarPlayerDashboard, StartingPosition,
WinsLossesPlayerDashboard

**OverallPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**LocationPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**WinsLossesPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**MonthPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**PrePostAllStarPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**StartingPosition**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**DaysRestPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

Return a named list of data frames: GameNumberPlayerDashboard,
Last10PlayerDashboard, Last15PlayerDashboard, Last20PlayerDashboard,
Last5PlayerDashboard, OverallPlayerDashboard

**OverallPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**Last5PlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**Last10PlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**Last15PlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**Last20PlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**GameNumberPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

Return a named list of data frames: ConferencePlayerDashboard,
DivisionPlayerDashboard, OpponentPlayerDashboard, OverallPlayerDashboard

**OverallPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**ConferencePlayerDashboard**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "vs. Conference". |
| GROUP_VALUE | character | Opponent conference, "East" or "West". |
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
| WNBA_FANTASY_PTS_RANK | character | Rank by WNBA fantasy points among the rows of this table (1 = most). |
| DD2_RANK | character | Rank by double-doubles among the rows of this table (1 = most). |
| TD3_RANK | character | Rank by triple-doubles among the rows of this table (1 = most). |
| WNBA_FANTASY_PTS_RANK | character | Rank by WNBA fantasy points among the rows of this table (1 = most). |

**DivisionPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**OpponentPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

Return a named list of data frames: AssistedBy,
AssitedShotPlayerDashboard, OverallPlayerDashboard,
Shot5FTPlayerDashboard, Shot8FTPlayerDashboard, ShotAreaPlayerDashboard,
ShotTypePlayerDashboard, ShotTypeSummaryPlayerDashboard

**OverallPlayerDashboard**

Columns as documented in the shared
[wnba_shooting_splits_schema](https://wehoop.sportsdataverse.org/reference/wnba_shooting_splits_schema.md)
table.

**Shot5FTPlayerDashboard**

Columns as documented in the shared
[wnba_shooting_splits_schema](https://wehoop.sportsdataverse.org/reference/wnba_shooting_splits_schema.md)
table.

**Shot8FTPlayerDashboard**

Columns as documented in the shared
[wnba_shooting_splits_schema](https://wehoop.sportsdataverse.org/reference/wnba_shooting_splits_schema.md)
table.

**ShotAreaPlayerDashboard**

Columns as documented in the shared
[wnba_shooting_splits_schema](https://wehoop.sportsdataverse.org/reference/wnba_shooting_splits_schema.md)
table.

**AssitedShotPlayerDashboard**

Columns as documented in the shared
[wnba_shooting_splits_schema](https://wehoop.sportsdataverse.org/reference/wnba_shooting_splits_schema.md)
table.

**ShotTypeSummaryPlayerDashboard**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Shot Type Summary". |
| GROUP_VALUE | character | Shot type, such as "Alley Oop" or "Bank Shot". |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| FG3M | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |
| EFG_PCT | character | Effective field goal percentage (0-1). |
| BLKA | character | Shots by the player that opponents blocked. |
| PCT_AST_2PM | character | Share of made two-point field goals that were assisted (0-1). |
| PCT_UAST_2PM | character | Share of made two-point field goals that were unassisted (0-1). |
| PCT_AST_3PM | character | Share of made three-point field goals that were assisted (0-1). |
| PCT_UAST_3PM | character | Share of made three-point field goals that were unassisted (0-1). |
| PCT_AST_FGM | character | Share of made field goals that were assisted (0-1). |
| PCT_UAST_FGM | character | Share of made field goals that were unassisted (0-1). |

**ShotTypePlayerDashboard**

Columns as documented in the shared
[wnba_shooting_splits_schema](https://wehoop.sportsdataverse.org/reference/wnba_shooting_splits_schema.md)
table.

**AssistedBy**

Columns as documented in the shared
[wnba_shooting_splits_assisted_by_schema](https://wehoop.sportsdataverse.org/reference/wnba_shooting_splits_assisted_by_schema.md)
table.

Return a named list of data frames: OverallPlayerDashboard,
PointsScoredPlayerDashboard, PointsAgainstPlayerDashboard,
ScoreDifferentialPlayerDashboard

**OverallPlayerDashboard**

Columns as documented in the shared
[wnba_player_dashboard_schema](https://wehoop.sportsdataverse.org/reference/wnba_player_dashboard_schema.md)
table.

**ScoreDifferentialPlayerDashboard**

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

**PointsScoredPlayerDashboard**

Same columns as the **ScoreDifferentialPlayerDashboard** table above.

**PontsAgainstPlayerDashboard**

Same columns as the **ScoreDifferentialPlayerDashboard** table above.

Return a named list of data frames: ByYearPlayerDashboard,
OverallPlayerDashboard

**OverallPlayerDashboard**

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, "Overall". |
| GROUP_VALUE | character | Season the row covers, such as "2023". |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| MAX_GAME_DATE | character | Date of the latest game counted in the row. |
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

**ByYearPlayerDashboard**

Same columns as the **OverallPlayerDashboard** table above.

## Details

     wnba_playerdashboardbyclutch(player_id = '1628932', season = most_recent_wnba_season() - 1)

     wnba_playerdashboardbygamesplits(player_id = '1628932', season = most_recent_wnba_season() - 1)

     wnba_playerdashboardbygeneralsplits(player_id = '1628932', season = most_recent_wnba_season() - 1)

     wnba_playerdashboardbylastngames(player_id = '1628932', season = most_recent_wnba_season() - 1)

     wnba_playerdashboardbyopponent(player_id = '1628932', season = most_recent_wnba_season() - 1)

     wnba_playerdashboardbyshootingsplits(player_id = '1628932', season = most_recent_wnba_season() - 1)

     wnba_playerdashboardbyteamperformance(player_id = '1628932', season = most_recent_wnba_season() - 1)

     wnba_playerdashboardbyyearoveryear(player_id = '1628932', season = most_recent_wnba_season() - 1)

## See also

[family_wnba_player](https://wehoop.sportsdataverse.org/reference/family_wnba_player.md)
lists every function in this family.

Other WNBA Clutch Functions:
[`wnba_leaguedashteamclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashteamclutch.md),
[`wnba_teamdashboardbyclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdashboardbyclutch.md)

Other WNBA Shooting Functions:
[`wnba_leaguedashplayershotlocations()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayershotlocations.md),
[`wnba_leaguedashteamshotlocations()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashteamshotlocations.md),
[`wnba_shotchartdetail()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartdetail.md),
[`wnba_shotchartleaguewide()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartleaguewide.md),
[`wnba_shotchartlineupdetail()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartlineupdetail.md),
[`wnba_teamdashboardbyclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdashboardbyclutch.md)

## Author

Saiem Gilani
