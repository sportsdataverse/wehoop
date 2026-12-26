# **TBF Game Header**

**\[deprecated\]**

Deprecated in wehoop 3.1.0: the federation's app API answers every
request with HTTP 403 and a bot-check page (checked 2026-12-15), wehoop
does not solve bot checks, and the federation publishes no other API. A
call warns and then fails with `wehoop_asset_fetch`, or
`wehoop_bad_request` when an argument is invalid. The `tbf_*()`
functions will be removed in a later release.

Game header of a finished game: teams, coaches, final score, officials,
venue and the Genius LiveStats id.

Endpoint:
`GET https://miniappapi.tbf.org.tr/webapi-service/api/Match/mac-header`

## Usage

``` r
tbf_game_header(match_id)
```

## Arguments

- match_id:

  Required. TBF game id (integer), e.g. 346279; match_id in
  [`tbf_schedule()`](https://wehoop.sportsdataverse.org/reference/tbf_schedule.md).
  One global sequence across leagues and seasons. Only a finished game
  is served.

## Value

A `wehoop_data` tibble. One row. Every column below is always present (a
zero-row tibble keeps them and their types); an answer with nothing in
it raises `wehoop_no_data`, as in sportsdataverse-py.

|  |  |  |
|----|----|----|
| col_name | type | description |
| match_id | integer | TBF game id (key space: TBF games, ONE global sequence across leagues and seasons: 62552 in 2006-07, 346279 in 2026-27). The match_id argument of every game wrapper; the routes echo it as a string or null, the runtime stamps the integer asked for. |
| match_code | character | TBF short game code ('1EA4917'). |
| genius_id | integer | Genius Sports LiveStats match id (TBF spells it genuisId); joins the genius family. Null when TBF stored none: every game before 2018-19, many 2021-25 games and games not yet assigned one. |
| activity_id | integer | Activity id (faaliyet = activity; key space: TBF league-SEASONS, new every season: BSL 2026-27 = 22214, BSL 2025-26 = 20728, TBL 2026-27 = 22215, KBSL 2026-27 = 22209). Cast to an integer from the 22214 / 22214.0 the API sends. |
| activity_name | character | Activity name ('BSL 2026-2027'). |
| season_id | integer | Internal TBF season id (key space: TBF seasons, global across leagues: 174 = 2026-2027, 172 = 2025-2026; the odd ids are international UA- seasons). Never an sdv key: use season (END year). |
| season_label | character | Season label 'YYYY-YYYY' (seasonName). |
| season | integer | Season END year, read from the season label (seasonName). |
| tipoff | POSIXct | Tip-off as a naive timestamp in Turkey local time (Europe/Istanbul, UTC+3). |
| status_id | integer | Game status code: 1 = played (Oynandi), 4 = not played (Oynanmadi), 19 = fixture without a date and time. Cast to an integer from the 1 / 1.0 the API sends. |
| status | character | Game status text in Turkish: Oynandi = played. Only finished games are served. |
| venue | character | Venue name (location) as TBF prints it. |
| attendance | integer | Spectator count (matchSpectatorCount); 0 when not recorded. |
| has_overtime | logical | Overtime flag (uzatma = overtime). Reliability unverified: false on every one of 64 BSL 2025-26 games checked. |
| broadcast_channel | character | Broadcaster (matchBroadcastChannel), e.g. beINSports, or null. |
| home_team_process_id | integer | Home team-season id (key space: TBF team registrations; the header calls it homeTeamProcessId). |
| home_team | character | Home team name as registered for that season, uppercase with Turkish letters. |
| home_coach | character | Home head coach name, uppercase. |
| home_score | integer | Home final score. |
| away_team_process_id | integer | Away team-season id (key space: TBF team registrations). |
| away_team | character | Away team name as registered for that season, uppercase with Turkish letters. |
| away_coach | character | Away head coach name, uppercase. |
| away_score | integer | Away final score. |
| referee | character | Main referee's name (names only: no contact or birth data is returned). |
| first_assistant_referee | character | First assistant referee's name. |
| second_assistant_referee | character | Second assistant referee's name. |
| commissioner | character | Commissioner's (temsilci = representative) name. |

## Details

Source, terms of use, request pacing, seasons, coverage and error
classes of this family: see the notes in
[`tbf_seasons()`](https://wehoop.sportsdataverse.org/reference/tbf_seasons.md).

## See also

[family_tbf](https://wehoop.sportsdataverse.org/reference/family_tbf.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(tbf_game_header(match_id = 346279))
#> Warning: `tbf_game_header()` was deprecated in wehoop 3.1.0.
#> ℹ miniappapi.tbf.org.tr answers every request with HTTP 403 and a bot-check
#>   page (checked 2026-12-15).
#> ℹ wehoop does not solve bot checks and TBF publishes no other API, so the
#>   `tbf_*()` functions will be removed in a later release.
#> Error in tbf_game_header(match_id = 346279) : 
#>   miniappapi.tbf.org.tr/webapi-service/api/Match/mac-header answered HTTP
#> 403: <!DOCTYPE html> <!--[if lt IE 7]> <html class="no-js ie6 oldie"
#> lang="en-US"> <![endif]--> <!--[if IE 7]> <html class="no-js ie7 oldie"
#> lang="en-US"> <![endif]--> <!--[if IE 8]> <html class="no-js ie8
# }
```
