# **Get WNBA Stats API Team Roster**

**Get WNBA Stats API Team Roster**

**Get WNBA Stats API Team Roster**

## Usage

``` r
wnba_commonteamroster(
  league_id = "10",
  season = most_recent_wnba_season() - 1,
  team_id = "1611661317",
  ...
)
```

## Arguments

- league_id:

  league_id

- season:

  season

- team_id:

  team_id

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Return a named list of data frames: Coaches, CommonTeamRoster

**CommonTeamRoster**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TeamID | character | Unique team identifier. |
| SEASON | character | Season identifier (4-digit year or 'YYYY-YY' string). |
| LeagueID | character | League identifier. |
| PLAYER | character | Player name. |
| NICKNAME | character | Team or athlete nickname. |
| PLAYER_SLUG | character | URL-safe player identifier. |
| NUM | character | Jersey number, as text. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| HEIGHT | character | Player height (string e.g. '6-2' or inches). |
| WEIGHT | character | Player weight in pounds. |
| BIRTH_DATE | character | Date of birth (YYYY-MM-DD). |
| AGE | character | Player age (in years). |
| EXP | character | Seasons of experience, as text. |
| SCHOOL | character | Player's school / college (when distinct from 'college'). |
| PLAYER_ID | character | Unique player identifier. |
| HOW_ACQUIRED | character | How the team got the player, such as "Signed on 02/02/21". |

**Coaches**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| SEASON | character | Season identifier (4-digit year or 'YYYY-YY' string). |
| COACH_ID | character | Unique identifier for coach. |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| COACH_NAME | character | Coach name. |
| IS_ASSISTANT | character | Code for the kind of coach (1 = head coach, 3 = trainer); not a yes or no flag. |
| COACH_TYPE | character | Kind of coach, such as "Head Coach" or "Trainer". |
| SORT_SEQUENCE | character | Order in which the site lists the coach. |
| SUB_SORT_SEQUENCE | character | Order within coaches of the same kind. |

## Details

      wnba_commonteamroster(season = most_recent_wnba_season() - 1, team_id = '1611661317')

## See also

Other WNBA Roster Functions:
[`wnba_commonallplayers()`](https://wehoop.sportsdataverse.org/reference/wnba_commonallplayers.md),
[`wnba_commonplayerinfo()`](https://wehoop.sportsdataverse.org/reference/wnba_commonplayerinfo.md)

## Author

Saiem Gilani
