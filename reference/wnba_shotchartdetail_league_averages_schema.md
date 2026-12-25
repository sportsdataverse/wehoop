# Shared column schema: wnba shotchartdetail league averages schema

Columns shared verbatim across: wnba_shotchartdetail,
wnba_shotchartleaguewide, wnba_shotchartlineupdetail.

## Details

|  |  |  |
|----|----|----|
| col_name | types | description |
| GRID_TYPE | character | Kind of row; "League Averages" in this table. |
| SHOT_ZONE_BASIC | character | Shot zone (e.g. 'Restricted Area', 'Mid-Range', 'Above the Break 3'). |
| SHOT_ZONE_AREA | character | Shot zone area ('Left Side', 'Right Side', 'Center'). |
| SHOT_ZONE_RANGE | character | Shot zone range ('Less Than 8 ft.', '8-16 ft.', '16-24 ft.', etc.). |
| FGA | character | Field goal attempts. |
| FGM | character | Field goals made. |
| FG_PCT | character | Field goal percentage (0-1). |
