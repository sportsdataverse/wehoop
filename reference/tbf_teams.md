# **TBF Teams**

**\[deprecated\]**

Deprecated in wehoop 3.1.0: the federation's app API answers every
request with HTTP 403 and a bot-check page (checked 2026-12-15), wehoop
does not solve bot checks, and the federation publishes no other API. A
call warns and then fails with `wehoop_asset_fetch`, or
`wehoop_bad_request` when an argument is invalid. The `tbf_*()`
functions will be removed in a later release.

Every team registered in one league-season with its team-season id
(team_process_id) and club id.

Endpoint:
`GET https://miniappapi.tbf.org.tr/webapi-service/api/Team/get-teams-by-leauge`

## Usage

``` r
tbf_teams(season, competition = "kbsl")
```

## Arguments

- season:

  Required. Season END year (2027 = the 2026-2027 season). TBF keys a
  league-season by internal season and activity ids; the runtime reads
  them from the league's season list by the END year of the label. A
  year the list lacks raises `wehoop_no_data`.

- competition:

  TBF league: bsl (Basketbol Super Ligi), tbl (second tier) or kbsl
  (women's Super Ligi). The top flight was named TBL until 2007-08 and
  is listed under bsl. Default `"kbsl"` (the women's Super Ligi).

## Value

A `wehoop_data` tibble. One row per team registration. Every column
below is always present (a zero-row tibble keeps them and their types);
an answer with nothing in it raises `wehoop_no_data`, as in
sportsdataverse-py.

|  |  |  |
|----|----|----|
| col_name | type | description |
| season | integer | Season END year (2027 = the 2026-2027 season), read from the 'YYYY-YYYY' label or the request; the sdv season key. Not the internal TBF season id (season_id). |
| competition | character | TBF league the row belongs to: bsl, tbl or kbsl (the request's competition, or the league prefix the API reports). |
| team_process_id | integer | Team-season id (teamProcessId = takimIslemId, a team REGISTRATION; key space: TBF team registrations, a NEW id per club per league-season: Tofas = 265995 in BSL 2026-27). The team_process_id argument of the team wrappers; not the stable club_id. |
| club_id | integer | Stable club id (takimID / teamId of the team lists; key space: TBF clubs, the same across seasons and leagues: Tofas = 13). Not the team-season id (team_process_id). |
| team_name | character | Team name as registered for that season, uppercase with Turkish letters. |
| city | character | Home city (teamCityName), uppercase Turkish. |
| code | character | Team short code (teamCode). |
| season_id | integer | Internal TBF season id (key space: TBF seasons, global across leagues: 174 = 2026-2027, 172 = 2025-2026; the odd ids are international UA- seasons). Never an sdv key: use season (END year). |
| season_label | character | Season label 'YYYY-YYYY' of the league-season. |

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
  try(tbf_teams(competition = "bsl", season = 2027))
#> Warning: `tbf_teams()` was deprecated in wehoop 3.1.0.
#> ℹ miniappapi.tbf.org.tr answers every request with HTTP 403 and a bot-check
#>   page (checked 2026-12-15).
#> ℹ wehoop does not solve bot checks and TBF publishes no other API, so the
#>   `tbf_*()` functions will be removed in a later release.
#> Error in tbf_teams(competition = "bsl", season = 2027) : 
#> miniappapi.tbf.org.tr/webapi-service/api/League/get-leagues-and-seasons-by-prefix
#> answered HTTP 403: <!DOCTYPE html> <!--[if lt IE 7]> <html class="no-js ie6
#> oldie" lang="en-US"> <![endif]--> <!--[if IE 7]> <html class="no-js ie7 oldie"
#> lang="en-US"> <![endif]--> <!--[if IE 8]> <html class="no-js ie8
# }
```
