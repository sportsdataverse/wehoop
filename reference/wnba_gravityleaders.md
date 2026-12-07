# **Get WNBA Stats API Gravity Leaders**

Player-season gravity from the "Inside the Game" pages on WNBA.com
(`stats.wnba.com/stats/gravityleaders`): how much a player draws the
defense, in total and split on/off the ball and perimeter/interior, with
the tracking frames behind each score and the player's per-game box
line.

The data starts with the 2025 season (2023 and 2024 return HTTP 500). A
season with no rows gives a 0-row tibble with no columns.

## Usage

``` r
wnba_gravityleaders(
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

Returns a named list of data frames: GravityLeaders

**GravityLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| playerid | character | Unique player identifier. |
| firstname | character | Player first name. |
| lastname | character | Player last name. |
| jerseynum | character | Jersey number. |
| teamid | character | Unique team identifier. |
| teamabbreviation | character | Short team abbreviation (e.g. 'LVA'). |
| teamname | character | Team nickname. |
| teamcity | character | Team city. |
| frames | character | Tracking frames behind the gravity score. |
| gravityscore | character | Gravity score. |
| avggravityscore | character | Average gravity score. |
| onballperimeterframes | character | Tracking frames with the player on the ball on the perimeter. |
| onballperimetergravityscore | character | Gravity score on the ball on the perimeter. |
| avgonballperimetergravityscore | character | Average gravity score on the ball on the perimeter. |
| offballperimeterframes | character | Tracking frames with the player off the ball on the perimeter. |
| offballperimetergravityscore | character | Gravity score off the ball on the perimeter. |
| avgoffballperimetergravityscore | character | Average gravity score off the ball on the perimeter. |
| onballinteriorframes | character | Tracking frames with the player on the ball in the interior. |
| onballinteriorgravityscore | character | Gravity score on the ball in the interior. |
| avgonballinteriorgravityscore | character | Average gravity score on the ball in the interior. |
| offballinteriorframes | character | Tracking frames with the player off the ball in the interior. |
| offballinteriorgravityscore | character | Gravity score off the ball in the interior. |
| avgoffballinteriorgravityscore | character | Average gravity score off the ball in the interior. |
| gamesplayed | character | Games played. |
| minutes | character | Minutes per game. |
| pts | character | Points per game. |
| reb | character | Rebounds per game. |
| ast | character | Assists per game. |

## Details

Only qualified players are returned: the API applies a minimum
server-side, no query parameter lifts it, and a `team_id` filter keeps
the same cut.

     wnba_gravityleaders(season = 2025)
     wnba_gravityleaders(season = 2025, team_id = "1611661321")

## See also

Other WNBA Leaders Functions:
[`wnba_alltimeleadersgrids()`](https://wehoop.sportsdataverse.org/reference/wnba_alltimeleadersgrids.md),
[`wnba_assistleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_assistleaders.md),
[`wnba_assisttracker()`](https://wehoop.sportsdataverse.org/reference/wnba_assisttracker.md),
[`wnba_homepagewidget()`](https://wehoop.sportsdataverse.org/reference/wnba_homepagewidget.md),
[`wnba_leagueleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_leagueleaders.md),
[`wnba_shotqualityleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_shotqualityleaders.md)

## Author

Saiem Gilani
