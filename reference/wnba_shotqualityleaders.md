# **Get WNBA Stats API Shot Quality Leaders**

Player-season shot quality from the "Inside the Game" pages on WNBA.com
(`stats.wnba.com/stats/shotqualityleaders`): the average shot quality of
a player's attempts, made and missed, by two and three, field-goal
percentage against the expected rate, and the average defender context
of the shots, each with the player's rank.

The data starts with the 2025 season (2023 and 2024 return HTTP 500). A
season with no rows gives a 0-row tibble with no columns.

## Usage

``` r
wnba_shotqualityleaders(
  league_id = "10",
  season = most_recent_wnba_season(),
  season_type = "Regular Season",
  team_id = "0",
  ...
)
```

## Arguments

- league_id:

  League - default: '10'.

- season:

  Season - 4-digit year (e.g. 2025); default:
  [`most_recent_wnba_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wnba_season.md).
  2025 is the first season with data. The default moves to the new year
  on May 1, before that season has any games.

- season_type:

  Season Type - Regular Season, Playoffs

- team_id:

  Team ID - default: '0' (all teams; ” or NULL also mean all). A WNBA
  team ID (e.g. '1611661321') keeps that team's players.

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Returns a named list of data frames: ShotQualityLeaders

**ShotQualityLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| playerid | character | Unique player identifier. |
| firstname | character | Player first name. |
| lastname | character | Player last name. |
| playername | character | Player full name. |
| jerseynum | character | Jersey number. |
| position | character | Listed position (e.g. 'G', 'F-C'). |
| teamid | character | Unique team identifier. |
| teamcity | character | Team city. |
| teamname | character | Team nickname. |
| teamabbreviation | character | Short team abbreviation (e.g. 'LVA'). |
| avgshotquality | character | Average shot quality of all the player's field-goal attempts (0-1). |
| avgmadeshotquality | character | Average shot quality of made field goals. |
| avgmissedshotquality | character | Average shot quality of missed field goals. |
| minshotqualityonmake | character | Lowest shot quality of a made field goal. |
| avgshotquality2pt | character | Average shot quality of two-point attempts. |
| avgmadeshotquality2pt | character | Average shot quality of made two-pointers. |
| avgmissedshotquality2pt | character | Average shot quality of missed two-pointers. |
| avgshotquality3pt | character | Average shot quality of three-point attempts. |
| avgmadeshotquality3pt | character | Average shot quality of made three-pointers. |
| avgmissedshotquality3pt | character | Average shot quality of missed three-pointers. |
| fg2m | character | Two-point field goals made. |
| fg2m_rank | character | Rank in fg2m. |
| fg2a | character | Two-point field goal attempts. |
| fg2a_rank | character | Rank in fg2a. |
| fg3m | character | Three-point field goals made. |
| fg3m_rank | character | Rank in fg3m. |
| fg3a | character | Three-point field goal attempts. |
| fg3a_rank | character | Rank in fg3a. |
| fgm | character | Field goals made. |
| fgm_rank | character | Rank in fgm. |
| fga | character | Field goal attempts. |
| fga_rank | character | Rank in fga. |
| fgpct | character | Field goal percentage (0-1). |
| fgpctaboveexpected | character | Field goal percentage minus the rate expected from shot quality. |
| fg3pct | character | Three-point field goal percentage (0-1). |
| fg3pctaboveexpected | character | Three-point percentage minus the rate expected from shot quality. |
| avgdefensivehandheight | character | Average defensive hand height on the player's shots, in the API's tracking units. |
| avgdefenderballdistance | character | Average defender-to-ball distance on the player's shots, in the API's tracking units. |
| avgshooterspeed | character | Average shooter speed on the player's shots, in the API's tracking units. |
| avgrotationdegrees | character | Average rotation on the player's shots, in degrees, as the API publishes it. |
| avgdefenderpressurescore | character | Average defender pressure score on the player's shots. |
| avgshotquality_rank | character | Rank in avgshotquality. |
| avgmadeshotquality_rank | character | Rank in avgmadeshotquality. |
| avgmissedshotquality_rank | character | Rank in avgmissedshotquality. |
| minshotqualityonmake_rank | character | Rank in minshotqualityonmake. |
| avgshotquality2pt_rank | character | Rank in avgshotquality2pt. |
| avgmadeshotquality2pt_rank | character | Rank in avgmadeshotquality2pt. |
| avgmissedshotquality2pt_rank | character | Rank in avgmissedshotquality2pt. |
| avgshotquality3pt_rank | character | Rank in avgshotquality3pt. |
| avgmadeshotquality3pt_rank | character | Rank in avgmadeshotquality3pt. |
| avgmissedshotquality3pt_rank | character | Rank in avgmissedshotquality3pt. |
| fgpct_rank | character | Rank in fgpct. |
| fgpctaboveexpected_rank | character | Rank in fgpctaboveexpected. |
| fg3pct_rank | character | Rank in fg3pct. |
| fg3pctaboveexpected_rank | character | Rank in fg3pctaboveexpected. |
| avgdefensivehandheight_rank | character | Rank in avgdefensivehandheight. |
| avgdefenderballdistance_rank | character | Rank in avgdefenderballdistance. |
| avgshooterspeed_rank | character | Rank in avgshooterspeed. |
| avgrotationdegrees_rank | character | Rank in avgrotationdegrees. |
| avgdefenderpressurescore_rank | character | Rank in avgdefenderpressurescore. |

## Details

Only qualified players are returned: the API applies a minimum
server-side, no query parameter lifts it, and a `team_id` filter keeps
the same cut.

     wnba_shotqualityleaders(season = 2025)
     wnba_shotqualityleaders(season = 2025, season_type = "Playoffs")

## See also

Other WNBA Leaders Functions:
[`wnba_alltimeleadersgrids()`](https://wehoop.sportsdataverse.org/reference/wnba_alltimeleadersgrids.md),
[`wnba_assistleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_assistleaders.md),
[`wnba_assisttracker()`](https://wehoop.sportsdataverse.org/reference/wnba_assisttracker.md),
[`wnba_gravityleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_gravityleaders.md),
[`wnba_homepagewidget()`](https://wehoop.sportsdataverse.org/reference/wnba_homepagewidget.md),
[`wnba_leagueleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_leagueleaders.md)

## Author

Saiem Gilani
