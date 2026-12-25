# **Get WNBA Stats API All Players**

**Get WNBA Stats API All Players**

**Get WNBA Stats API All Players**

## Usage

``` r
wnba_commonallplayers(
  is_only_current_season = 0,
  league_id = "10",
  season = most_recent_wnba_season() - 1,
  ...
)
```

## Arguments

- is_only_current_season:

  is_only_current_season

- league_id:

  league_id

- season:

  season

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Return a named list of data frames: CommonAllPlayers

**CommonAllPlayers**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| DISPLAY_LAST_COMMA_FIRST | character | Player name, last name first, such as "Thomas, Alyssa". |
| DISPLAY_FIRST_LAST | character | Player name, such as "Alyssa Thomas". |
| ROSTERSTATUS | character | 1 when the player is on a roster, otherwise 0. |
| FROM_YEAR | character | First season the player appeared in. |
| TO_YEAR | character | Most recent season the player appeared in. |
| PLAYERCODE | character | Player code the site uses, such as "farhiya_abdi". |
| PLAYER_SLUG | character | URL-safe player identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CODE | character | Team code the site uses, such as "lynx"; blank for a player without a team. |
| TEAM_SLUG | character | URL-safe team identifier (e.g. 'lasvegas-aces' / 'aces'). |
| IS_NBA_ASSIGNED | character | 1 when an NBA team has assigned the player to the G League, otherwise 0. |
| NBA_ASSIGNED_TEAM_ID | character | Id of the NBA team that assigned the player; 0 when none. |
| GAMES_PLAYED_FLAG | character | "Y" when the player has appeared in a game, otherwise "N". |

## Details

      wnba_commonallplayers(league_id = '10', season = most_recent_wnba_season() - 1)

## See also

Other WNBA Roster Functions:
[`wnba_commonplayerinfo()`](https://wehoop.sportsdataverse.org/reference/wnba_commonplayerinfo.md),
[`wnba_commonteamroster()`](https://wehoop.sportsdataverse.org/reference/wnba_commonteamroster.md)

## Author

Saiem Gilani
