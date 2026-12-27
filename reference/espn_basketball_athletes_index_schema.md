# Shared column schema: espn basketball athletes index schema

Columns shared verbatim across: espn_wbb_athletes_index,
espn_wnba_athletes_index.

## Details

|  |  |  |
|----|----|----|
| col_name | types | description |
| athlete_id | character | Unique athlete identifier (ESPN). |
| full_name | character | Player's full name. |
| jersey | character | Jersey number on the player's latest team. |
| position | character | Position of the player, abbreviated (G, F, C, ...). |
| team_id | character | ESPN id of the player's latest team, which may not be the team of `season`. |
| headshot | character | Address of the player's headshot; `NA` when ESPN has none. |
| status | character | Status of the player today: `active`, `inactive` or `free-agent`. |
| link | character | Address of the player's page on ESPN.com. |
| ref_url | character | Address of the player's record in ESPN's API. |
