# **Get WNBA Stats API Player Info**

**Get WNBA Stats API Player Info**

**Get WNBA Stats API Player Info**

## Usage

``` r
wnba_commonplayerinfo(league_id = "10", player_id = "1628932", ...)
```

## Arguments

- league_id:

  league_id

- player_id:

  player_id

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Return a named list of data frames: CommonPlayerInfo,
PlayerHeadlineStats, AvailableSeasons

**CommonPlayerInfo**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| DISPLAY_FIRST_LAST | character | Player name, such as "Alyssa Thomas". |
| DISPLAY_LAST_COMMA_FIRST | character | Player name, last name first, such as "Thomas, Alyssa". |
| DISPLAY_FI_LAST | character | First initial and last name, such as "A. Thomas". |
| PLAYER_SLUG | character | URL-safe player identifier. |
| BIRTHDATE | character | Date of birth. |
| SCHOOL | character | Player's school / college (when distinct from 'college'). |
| COUNTRY | character | Country (full name or code). |
| LAST_AFFILIATION | character | Last affiliation and country, such as "Maryland/USA". |
| HEIGHT | character | Player height (string e.g. '6-2' or inches). |
| WEIGHT | character | Player weight in pounds. |
| SEASON_EXP | character | Seasons of experience. |
| JERSEY | character | Jersey number worn by the player. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| ROSTERSTATUS | character | Roster status, such as "Active". |
| GAMES_PLAYED_CURRENT_SEASON_FLAG | character | "Y" when the player has appeared in a game this season, otherwise "N". |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CODE | character | Team code the site uses, such as "lynx". |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| PLAYERCODE | character | Player code the site uses, such as "farhiya_abdi". |
| FROM_YEAR | character | First season the player appeared in. |
| TO_YEAR | character | Most recent season the player appeared in. |
| DLEAGUE_FLAG | character | "Y" when the player has played in the G League, otherwise "N". |
| NBA_FLAG | character | "Y" when the player has played in the NBA, otherwise "N". |
| GAMES_PLAYED_FLAG | character | "Y" when the player has appeared in a game, otherwise "N". |
| DRAFT_YEAR | character | Draft year (4-digit). |
| DRAFT_ROUND | character | Round of the draft selection. |
| DRAFT_NUMBER | character | Overall pick at which the player was drafted, or "Undrafted". |
| GREATEST_75_FLAG | character | "Y" for a member of the NBA 75th Anniversary Team, otherwise "N". |

**PlayerHeadlineStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| TimeFrame | character | Season the headline stats cover, such as "2026". |
| PTS | character | Points scored. |
| AST | character | Assists. |
| REB | character | Total rebounds. |
| ALL_STAR_APPEARANCES | character | Number of All-Star Game appearances. |

**AvailableSeasons**

|           |           |                           |
|-----------|-----------|---------------------------|
| col_name  | types     | description               |
| SEASON_ID | character | Unique season identifier. |

## Details

     wnba_commonplayerinfo(league_id = '10', player_id = '1628932')

## See also

Other WNBA Roster Functions:
[`wnba_commonallplayers()`](https://wehoop.sportsdataverse.org/reference/wnba_commonallplayers.md),
[`wnba_commonteamroster()`](https://wehoop.sportsdataverse.org/reference/wnba_commonteamroster.md)

## Author

Saiem Gilani
