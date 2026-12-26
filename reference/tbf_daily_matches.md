# **TBF Daily Matches**

**\[deprecated\]**

Deprecated in wehoop 3.1.0: the federation's app API answers every
request with HTTP 403 and a bot-check page (checked 2026-12-15), wehoop
does not solve bot checks, and the federation publishes no other API. A
call warns and then fails with `wehoop_asset_fetch`, or
`wehoop_bad_request` when an argument is invalid. The `tbf_*()`
functions will be removed in a later release.

Every TBF game played on one date, grouped by competition, optionally
for one league-season.

Endpoint:
`GET https://miniappapi.tbf.org.tr/webapi-service/api/Match/get-daily-matches`

## Usage

``` r
tbf_daily_matches(match_date, season = NULL, competition = NULL)
```

## Arguments

- match_date:

  Required. Game date 'YYYY-MM-DD' (Turkey local date), e.g.
  '2026-10-11'.

- season:

  Optional, with competition: Season END year (2027 = the 2026-2027
  season). TBF keys a league-season by internal season and activity ids;
  the runtime reads them from the league's season list by the END year
  of the label. A year the list lacks raises `wehoop_no_data`. Default:
  games of every competition.

- competition:

  TBF league: bsl (Basketbol Super Ligi), tbl (second tier) or kbsl
  (women's Super Ligi). The top flight was named TBL until 2007-08 and
  is listed under bsl. Optional, with season (a season alone reads the
  kbsl list). Default: every competition.

## Value

A `wehoop_data` tibble. One row per game with its `group_name` (the
competition group the app shows). Every column below is always present
(a zero-row tibble keeps them and their types); an answer with nothing
in it raises `wehoop_no_data`, as in sportsdataverse-py.

|  |  |  |
|----|----|----|
| col_name | type | description |
| group_name | character | Competition group the app shows the game under (grup adi). |
| match_id | integer | TBF game id (key space: TBF games, ONE global sequence across leagues and seasons: 62552 in 2006-07, 346279 in 2026-27). The match_id argument of every game wrapper; the routes echo it as a string or null, the runtime stamps the integer asked for. |
| match_code | character | TBF short game code ('1EA4917'); unique per game, meaning of the letters unverified. |
| genius_id | integer | Genius Sports LiveStats match id (TBF spells it genuisId); joins the genius family. Null when TBF stored none: every game before 2018-19, many 2021-25 games and games not yet assigned one. |
| activity_id | integer | Activity id (faaliyet = activity; key space: TBF league-SEASONS, new every season: BSL 2026-27 = 22214, BSL 2025-26 = 20728, TBL 2026-27 = 22215, KBSL 2026-27 = 22209). Cast to an integer from the 22214 / 22214.0 the API sends. |
| activity_name | character | Activity name ('BSL 2026-2027'). |
| competition | character | TBF league the row belongs to: bsl, tbl or kbsl (the request's competition, or the league prefix the API reports). |
| season_id | integer | Internal TBF season id (key space: TBF seasons, global across leagues: 174 = 2026-2027, 172 = 2025-2026; the odd ids are international UA- seasons). Never an sdv key: use season (END year). |
| season_label | character | Season label as TBF writes it, 'YYYY-YYYY' (start and end year). |
| season | integer | Season END year (2027 = the 2026-2027 season), read from the 'YYYY-YYYY' label or the request; the sdv season key. Not the internal TBF season id (season_id). |
| tipoff | POSIXct | Tip-off as a naive timestamp in Turkey local time (Europe/Istanbul, UTC+3); the API sends no offset. |
| match_date | Date | Tip-off date 'YYYY-MM-DD'; equals the MatchDate parameter (checked). |
| week | character | Week (hafta) label or number: 'N. Hafta' on schedule rows, the number on standings rows, a playoff round name later in the season. |
| phase | integer | Phase code as a string ('1' = first half of the regular season); see get-league-weeks devre_ID. |
| status_id | integer | Game status code: 1 = played (Oynandi), 4 = not played (Oynanmadi), 19 = fixture without a date and time. Cast to an integer from the 1 / 1.0 the API sends. |
| home_team_process_id | integer | Team-season id (teamProcessId = takimIslemId, 'team registration'; key space: TBF team registrations, a NEW id per club per league-season: Tofas = 265995 in BSL 2026-27). The TeamProcessId parameter of the /Team/ routes. Not the club id (takimID / teamId of the team lists). |
| home_team | character | Team name as registered for that season, uppercase with Turkish letters (sponsor name: 'PIZZABULLS BORDO BANDIRMA'). |
| home_score | integer | Home points (null before the game). |
| away_team_process_id | integer | Team-season id (teamProcessId = takimIslemId, 'team registration'; key space: TBF team registrations, a NEW id per club per league-season: Tofas = 265995 in BSL 2026-27). The TeamProcessId parameter of the /Team/ routes. Not the club id (takimID / teamId of the team lists). |
| away_team | character | Team name as registered for that season, uppercase with Turkish letters (sponsor name: 'PIZZABULLS BORDO BANDIRMA'). |
| away_score | integer | Away points (null before the game). |
| venue | character | Venue (salon) name. |
| province | character | Province (il) of the venue when sent, uppercase Turkish; null otherwise. |
| gender | character | Gender in Turkish when sent; empty on get-daily-matches, so null. |
| broadcast_channel | character | Broadcaster ('beINSports', 'HT SPOR', 'Youtube / TBF TV'), or ”. |
| has_overtime | logical | Overtime flag (uzatma = overtime). Reliability unverified: false on every one of 64 BSL 2025-26 games checked. |
| status | character | Game status text in Turkish: Oynandi = played, Oynanmadi = not played. |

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
  try(tbf_daily_matches(match_date = "2026-10-11"))
#> Warning: `tbf_daily_matches()` was deprecated in wehoop 3.1.0.
#> ℹ miniappapi.tbf.org.tr answers every request with HTTP 403 and a bot-check
#>   page (checked 2026-12-15).
#> ℹ wehoop does not solve bot checks and TBF publishes no other API, so the
#>   `tbf_*()` functions will be removed in a later release.
#> Error in tbf_daily_matches(match_date = "2026-10-11") : 
#>   miniappapi.tbf.org.tr/webapi-service/api/Match/get-daily-matches
#> answered HTTP 403: <!DOCTYPE html> <!--[if lt IE 7]> <html class="no-js ie6
#> oldie" lang="en-US"> <![endif]--> <!--[if IE 7]> <html class="no-js ie7 oldie"
#> lang="en-US"> <![endif]--> <!--[if IE 8]> <html class="no-js ie8
# }
```
