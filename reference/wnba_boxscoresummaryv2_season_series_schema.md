# Shared column schema: wnba boxscoresummaryv2 season series schema

Columns shared verbatim across: wnba_boxscoresummaryv2, wnba_scoreboard,
wnba_scoreboardv2.

## Details

|                  |           |                                               |
|------------------|-----------|-----------------------------------------------|
| col_name         | types     | description                                   |
| GAME_ID          | character | Unique game identifier.                       |
| HOME_TEAM_ID     | character | Unique identifier for the home team.          |
| VISITOR_TEAM_ID  | character | Unique identifier for visitor team.           |
| GAME_DATE_EST    | character | Game date est.                                |
| HOME_TEAM_WINS   | character | Home team's team wins.                        |
| HOME_TEAM_LOSSES | character | Home team's team losses.                      |
| SERIES_LEADER    | character | Team that leads the season series, or "Tied". |
