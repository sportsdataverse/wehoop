# Shared column schema: wnba player dashboard schema

Columns shared verbatim across: wnba_playerdashboardbyclutch,
wnba_playerdashboardbygamesplits, wnba_playerdashboardbygeneralsplits,
wnba_playerdashboardbylastngames, wnba_playerdashboardbyopponent,
wnba_playerdashboardbyteamperformance.

## Details

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, such as "Overall" or "Days Rest". |
| GROUP_VALUE | character | Value of the split the row covers, such as "2023" or "1 Days Rest". |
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
