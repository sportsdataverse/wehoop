# **Get WNBA Stats API Team Common Info**

**Get WNBA Stats API Team Common Info**

**Get WNBA Stats API Team Common Info**

## Usage

``` r
wnba_teaminfocommon(
  league_id = "10",
  season = most_recent_wnba_season() - 1,
  season_type = "Regular Season",
  team_id = "1611661328",
  ...
)
```

## Arguments

- league_id:

  League - default: '10'. Other options include '00': NBA, '20':
  G-League

- season:

  Season - format 2020-21

- season_type:

  Season Type - Regular Season, Playoffs, All-Star

- team_id:

  Team ID

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Return a named list of data frames: AvailableSeasons, TeamInfoCommon,
TeamSeasonRanks

**TeamInfoCommon**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| SEASON_YEAR | character | Season year string ('YYYY-YY' format). |
| TEAM_CITY | character | Team city or region (e.g. 'Las Vegas'). |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| TEAM_CONFERENCE | character | Conference the team plays in, such as "West". |
| TEAM_DIVISION | character | Division the team plays in; empty when the league has none. |
| TEAM_CODE | character | Team code the site uses, such as "lynx". |
| TEAM_SLUG | character | URL-safe team identifier (e.g. 'lasvegas-aces' / 'aces'). |
| W | character | Wins. |
| L | character | Losses. |
| PCT | character | Winning percentage (0-1). |
| CONF_RANK | character | Team's standing in its conference. |
| DIV_RANK | character | Team's standing in its division. |
| MIN_YEAR | character | First season of the team. |
| MAX_YEAR | character | Latest season of the team. |

**TeamSeasonRanks**

|              |           |                                                |
|--------------|-----------|------------------------------------------------|
| col_name     | types     | description                                    |
| LEAGUE_ID    | character | League identifier ('10' = WNBA).               |
| SEASON_ID    | character | Unique season identifier.                      |
| TEAM_ID      | character | Unique team identifier.                        |
| PTS_RANK     | character | Team's league rank by points scored per game.  |
| PTS_PG       | character | Points scored per game.                        |
| REB_RANK     | character | Team's league rank by rebounds per game.       |
| REB_PG       | character | Rebounds per game.                             |
| AST_RANK     | character | Team's league rank by assists per game.        |
| AST_PG       | character | Assists per game.                              |
| OPP_PTS_RANK | character | Team's league rank by points allowed per game. |
| OPP_PTS_PG   | character | Points allowed per game.                       |

**AvailableSeasons**

|           |           |                           |
|-----------|-----------|---------------------------|
| col_name  | types     | description               |
| SEASON_ID | character | Unique season identifier. |

## Details

      wnba_teaminfocommon(team_id = '1611661328')

## See also

[family_wnba_team](https://wehoop.sportsdataverse.org/reference/family_wnba_team.md)
lists every function in this family.

## Author

Saiem Gilani
