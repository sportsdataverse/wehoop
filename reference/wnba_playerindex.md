# **Get WNBA Stats API Player Index**

**Get WNBA Stats API Player Index**

**Get WNBA Stats API Player Index**

## Usage

``` r
wnba_playerindex(
  college = "",
  country = "",
  draft_pick = "",
  draft_round = "",
  draft_year = "",
  height = "",
  historical = 1,
  league_id = "10",
  season = most_recent_wnba_season() - 1,
  season_type = "Regular Season",
  team_id = "0",
  weight = "",
  ...
)
```

## Arguments

- college:

  Player College

- country:

  Player Country

- draft_pick:

  Draft Pick

- draft_round:

  Draft Round

- draft_year:

  Draft Year

- height:

  Player Height

- historical:

  Whether to include only current players (0) or all historical (1).

- league_id:

  League - default: '00'. Other options include '10': WNBA, '20':
  G-League

- season:

  Season - format 2020-21

- season_type:

  Season Type - Regular Season, Playoffs, All-Star

- team_id:

  Team ID. Default: 0 (all teams).

- weight:

  Player weight

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Return a named list of data frames: PlayerIndex

**PlayerIndex**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PERSON_ID | character | Unique player identifier (V3 endpoints). |
| PLAYER_LAST_NAME | character | Player's last name. |
| PLAYER_FIRST_NAME | character | Player's first name. |
| PLAYER_SLUG | character | URL-safe player identifier. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_SLUG | character | URL-safe team identifier (e.g. 'lasvegas-aces' / 'aces'). |
| IS_DEFUNCT | character | 1 when the player's team no longer exists, otherwise 0. |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| JERSEY_NUMBER | character | Jersey number, as text. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| HEIGHT | character | Player height (string e.g. '6-2' or inches). |
| WEIGHT | character | Player weight in pounds. |
| COLLEGE | character | College or school attended. |
| COUNTRY | character | Country (full name or code). |
| DRAFT_YEAR | character | Draft year (4-digit). |
| DRAFT_ROUND | character | Round of the draft selection. |
| DRAFT_NUMBER | character | Overall pick at which the player was drafted. |
| ROSTER_STATUS | character | 1 when the player is on a current roster, otherwise empty. |
| PTS | character | Points scored. |
| REB | character | Total rebounds. |
| AST | character | Assists. |
| STATS_TIMEFRAME | character | Period the stats in the row cover, such as "Season". |
| FROM_YEAR | character | First season the player appeared in. |
| TO_YEAR | character | Most recent season the player appeared in. |

## Details

      wnba_playerindex()

## See also

[family_wnba_player](https://wehoop.sportsdataverse.org/reference/family_wnba_player.md)
lists every function in this family.

## Author

Saiem Gilani
