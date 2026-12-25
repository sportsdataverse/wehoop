# Shared column schema: espn basketball team leaders schema

Columns shared verbatim across: espn_wbb_team_leaders,
espn_wnba_team_leaders.

## Details

|  |  |  |
|----|----|----|
| col_name | types | description |
| team_id | character | Unique team identifier. |
| season | integer | Season identifier (4-digit year or 'YYYY-YY' string). |
| category | character | ESPN key of the statistic, such as pointsPerGame. |
| display_name | character | Name of the statistic, such as Points Per Game. |
| athlete_id | character | Unique athlete identifier (ESPN). |
| athlete_name | character | Athlete display name (ESPN). |
| value | numeric | Value of the statistic. |
| rank | integer | Place in ESPN's list for the category: players with enough games to qualify come first, so it does not always follow \`value\`. |
