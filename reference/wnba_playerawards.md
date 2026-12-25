# **Get WNBA Stats API Player Awards**

**Get WNBA Stats API Player Awards**

**Get WNBA Stats API Player Awards**

## Usage

``` r
wnba_playerawards(player_id, ...)
```

## Arguments

- player_id:

  Player ID

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Return a named list of data frames: PlayerAwards

**PlayerAwards**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| TEAM | character | Team-side label or team identifier. |
| DESCRIPTION | character | Long-form description text. |
| ALL_NBA_TEAM_NUMBER | character | Team the player was named to (1 = first team, 2 = second team), for all-league style awards. |
| SEASON | character | Season identifier (4-digit year or 'YYYY-YY' string). |
| MONTH | character | Month number. |
| WEEK | character | Week number within the season. |
| CONFERENCE | character | Filter players or teams by conference. |
| TYPE | character | Record type / category. |
| SUBTYPE1 | character | First code or label the API gives for the kind of award; often blank. |
| SUBTYPE2 | character | Second code or label for the kind of award; often blank. |
| SUBTYPE3 | character | Third code or label for the kind of award; often blank. |

## Details

Player Awards page on stats.wnba.com:
`stats.wnba.com/player/1628932/career/`

     wnba_playerawards(player_id = '1628932')

## See also

[family_wnba_player](https://wehoop.sportsdataverse.org/reference/family_wnba_player.md)
lists every function in this family.

## Author

Saiem Gilani
