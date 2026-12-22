# **FEB Schedule**

**Full schedule of one group (phase) of a FEB competition season: every
round, game, result and team-season id.**

Endpoint:
`GET https://baloncestoenvivo.feb.es/calendario.aspx?g={group}&t={season - 1}`

Played games carry no date or time on this page: use `round_date` or
[`feb_game_info()`](https://wehoop.sportsdataverse.org/reference/feb_game_info.md)'s
`start_time`. The page renders only the FIRST phase of the group
(Segunda FEB shows group A); other phases and the playoffs need an
ASP.NET postback and are not modeled. A page for another group or season
is refused (`wehoop_asset_fetch`), an unknown group is `wehoop_no_data`.

## Usage

``` r
feb_schedule(group = 4, season)
```

## Arguments

- group:

  (*integer* default `4`, Liga Femenina Endesa): The site's menu group:
  1 Primera FEB, 2 Segunda FEB, 4 Liga Femenina Endesa, 9 and 10 LF-2,
  67 LF Challenge, 73 Copa de Espana, 74 Liga U. A group is not a
  competition id (see `comp_id`).

- season:

  (*integer* required): Season END year (`2027` = 2026-27), sent to the
  site as its START-year key `t = season - 1`.

## Value

A `wehoop_data` tibble with these columns:

|  |  |  |
|----|----|----|
| col_name | type | description |
| group | integer | The site's menu group (1 Primera FEB, 2 Segunda FEB, 4 Liga Femenina Endesa); not a competition id. |
| season | integer | Season END year (2027 = 2026-27), the site's START-year key plus one. |
| competition | character | Competition name on the page header ('PRIMERA FEB'). |
| round | integer | Round number (jornada) the game belongs to. |
| round_label | character | Round heading as printed ('Jornada 4 16/10/2026'). |
| round_date | Date | Date of the round (the heading's date); played games carry no date of their own on this page. |
| game_id | integer | FEB game id (one global sequence): the {gameId} of every LiveStats route and the p= of Partido.aspx. Game bodies do not print it, so it comes from the request. |
| home_team_id | integer | Home team-season id (new every season; joins feb_overview and the game wrappers). |
| home_team | character | Home team name, uppercase. |
| away_team_id | integer | Away team-season id (new every season). |
| away_team | character | Away team name, uppercase. |
| result_text | character | Result cell verbatim: 'home-away' points when played; before the game the calendar shows the Spanish weekday, date and time and the results page shows '*-*'. |
| home_score | integer | Home points; null before the game. |
| away_score | integer | Away points; null before the game. |
| status | character | played when the result cell holds a score, scheduled otherwise. |
| weekday | character | English weekday of a scheduled game (translated from the Spanish cell); null for played games. |
| date | Date | Game date; null for played games on the schedule page (use round_date). |
| time | character | Tip-off 'HH:MM', Spanish local time; null for played games on the schedule page. |

## Details

Source, terms of use, request pacing, seasons, ids, coverage and error
classes of this family: see the notes in
[`feb_game_info()`](https://wehoop.sportsdataverse.org/reference/feb_game_info.md).

## See also

Other FEB Functions:
[`feb_game_info()`](https://wehoop.sportsdataverse.org/reference/feb_game_info.md),
[`feb_leaders()`](https://wehoop.sportsdataverse.org/reference/feb_leaders.md),
[`feb_overview()`](https://wehoop.sportsdataverse.org/reference/feb_overview.md),
[`feb_pbp()`](https://wehoop.sportsdataverse.org/reference/feb_pbp.md),
[`feb_period_scores()`](https://wehoop.sportsdataverse.org/reference/feb_period_scores.md),
[`feb_player_box()`](https://wehoop.sportsdataverse.org/reference/feb_player_box.md),
[`feb_results()`](https://wehoop.sportsdataverse.org/reference/feb_results.md),
[`feb_shots()`](https://wehoop.sportsdataverse.org/reference/feb_shots.md),
[`feb_standings()`](https://wehoop.sportsdataverse.org/reference/feb_standings.md),
[`feb_team_stats()`](https://wehoop.sportsdataverse.org/reference/feb_team_stats.md)

## Examples

``` r
# \donttest{
  try(feb_schedule(group = 1, season = 2027))
#> Error in feb_schedule(group = 1, season = 2027) : 
#>   baloncestoenvivo.feb.es/calendario.aspx: fetch failed after 3 attempts:
#> Failed to perform HTTP request. Caused by error in `curl::curl_fetch_memory()`:
#> ! Timeout was reached [baloncestoenvivo.feb.es]: Connection timed out after
#> 60001 milliseconds Caused by error in `httr2::req_perform()` at
#> wehoop/R/intl_basketball_runtime.R:234:3: ! Failed to perform HTTP request.
#> Caused by error in `curl::curl_fetch_memory()`: ! Timeout was reached
#> [baloncestoenvivo.feb.es]: Connection timed out after 60001 milliseconds
# }
```
