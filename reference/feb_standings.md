# **FEB Standings**

**League table of a FEB competition season (live standings, or the final
classification once it is over).**

Endpoint:
`GET https://baloncestoenvivo.feb.es/resultados.aspx?g={group}&t={season - 1}`

`table` is `live` (the in-season table) or `final` (the final
classification: only `position` and the team, every other statistic is
`NA`); the page shows one of the two. Only the first phase of the group
is shown.

## Usage

``` r
feb_standings(group = 4, season)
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
| comp_id | integer | Competition id (CompID) read from the page; ties the site group to the API (group 1 -\> 115, 2 -\> 118, 4 -\> 210). |
| table | character | live = the in-season league table; final = the final classification once the season is over. |
| position | integer | Rank in the table (Po). |
| team_id | integer | Team-season id (new every season; joins the schedule and game wrappers). |
| team | character | Team name as printed in the table (sponsor name, uppercase). |
| played | integer | Games played (PJ); null in the final classification. |
| won | integer | Games won (PG); null in the final classification. |
| lost | integer | Games lost (PP); null in the final classification. |
| points_for | integer | Points scored (PF); null in the final classification. |
| points_against | integer | Points conceded (PC); null in the final classification. |
| point_diff | integer | Point difference (DIF), signed; null in the final classification. |
| win_pct | double | Win percentage, 0-100 (the page's '100,0%', decimal comma converted). |
| streak | integer | Current streak as a signed integer: +3 = three wins in a row, -2 = two losses. |
| streak_text | character | The streak cell verbatim ('+3'). |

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
[`feb_schedule()`](https://wehoop.sportsdataverse.org/reference/feb_schedule.md),
[`feb_shots()`](https://wehoop.sportsdataverse.org/reference/feb_shots.md),
[`feb_team_stats()`](https://wehoop.sportsdataverse.org/reference/feb_team_stats.md)

## Examples

``` r
# \donttest{
  try(feb_standings(group = 1, season = 2027))
#> Error in feb_standings(group = 1, season = 2027) : 
#>   baloncestoenvivo.feb.es/resultados.aspx: fetch failed after 3 attempts:
#> Failed to perform HTTP request. Caused by error in `curl::curl_fetch_memory()`:
#> ! Timeout was reached [baloncestoenvivo.feb.es]: Connection timed out after
#> 60002 milliseconds Caused by error in `httr2::req_perform()` at
#> wehoop/R/intl_basketball_runtime.R:234:3: ! Failed to perform HTTP request.
#> Caused by error in `curl::curl_fetch_memory()`: ! Timeout was reached
#> [baloncestoenvivo.feb.es]: Connection timed out after 60002 milliseconds
# }
```
