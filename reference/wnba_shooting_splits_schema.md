# Shared column schema: wnba shooting splits schema

Columns shared verbatim across: wnba_playerdashboardbyshootingsplits,
wnba_teamdashboardbyshootingsplits.

## Details

|  |  |  |
|----|----|----|
| col_name | types | description |
| GROUP_SET | character | Name of the split, such as "Shot Distance (5ft)" or "Shot Area". |
| GROUP_VALUE | character | Shot group the row covers, such as "Less Than 5 ft.". |
| FGM | character | Field goals made. |
| FGA | character | Field goal attempts. |
| FG_PCT | character | Field goal percentage (0-1). |
| FG3M | character | Three-point field goals made. |
| FG3A | character | Three-point field goal attempts. |
| FG3_PCT | character | Three-point field goal percentage (0-1). |
| EFG_PCT | character | Effective field goal percentage (0-1). |
| BLKA | character | Shots that opponents blocked. |
| PCT_AST_2PM | character | Share of made two-point field goals that were assisted (0-1). |
| PCT_UAST_2PM | character | Share of made two-point field goals that were unassisted (0-1). |
| PCT_AST_3PM | character | Share of made three-point field goals that were assisted (0-1). |
| PCT_UAST_3PM | character | Share of made three-point field goals that were unassisted (0-1). |
| PCT_AST_FGM | character | Share of made field goals that were assisted (0-1). |
| PCT_UAST_FGM | character | Share of made field goals that were unassisted (0-1). |
| FGM_RANK | character | Rank by field goals made among the rows of this table (1 = most). |
| FGA_RANK | character | Rank by field goal attempts among the rows of this table (1 = most). |
| FG_PCT_RANK | character | Rank by field goal percentage among the rows of this table (1 = highest). |
| FG3M_RANK | character | Rank by three-point field goals made among the rows of this table (1 = most). |
| FG3A_RANK | character | Rank by three-point field goal attempts among the rows of this table (1 = most). |
| FG3_PCT_RANK | character | Rank by three-point percentage among the rows of this table (1 = highest). |
| EFG_PCT_RANK | character | Rank by effective field goal percentage among the rows of this table (1 = highest). |
| BLKA_RANK | character | Rank by own shots blocked by opponents among the rows of this table (1 = fewest). |
| PCT_AST_2PM_RANK | character | Rank by share of made two-point field goals that were assisted among the rows of this table (1 = highest). |
| PCT_UAST_2PM_RANK | character | Rank by share of made two-point field goals that were unassisted among the rows of this table (1 = highest). |
| PCT_AST_3PM_RANK | character | Rank by share of made three-point field goals that were assisted among the rows of this table (1 = highest). |
| PCT_UAST_3PM_RANK | character | Rank by share of made three-point field goals that were unassisted among the rows of this table (1 = highest). |
| PCT_AST_FGM_RANK | character | Rank by share of made field goals that were assisted among the rows of this table (1 = highest). |
| PCT_UAST_FGM_RANK | character | Rank by share of made field goals that were unassisted among the rows of this table (1 = highest). |
