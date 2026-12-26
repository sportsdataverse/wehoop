# **TBF Leagues**

**\[deprecated\]**

Deprecated in wehoop 3.1.0: the federation's app API answers every
request with HTTP 403 and a bot-check page (checked 2026-12-15), wehoop
does not solve bot checks, and the federation publishes no other API. A
call warns and then fails with `wehoop_asset_fetch`, or
`wehoop_bad_request` when an argument is invalid. The `tbf_*()`
functions will be removed in a later release.

The featured leagues (league-season activities) of one TBF season: BSL,
TBL, KBSL and the others.

Endpoint:
`GET https://miniappapi.tbf.org.tr/webapi-service/api/League/get-leagues-for-filter`

## Usage

``` r
tbf_leagues(season)
```

## Arguments

- season:

  Required. Season END year (2027 = the 2026-2027 season). TBF keys a
  league-season by internal season and activity ids; the runtime reads
  them from the league's season list by the END year of the label. A
  year the list lacks raises `wehoop_no_data`.

## Value

A `wehoop_data` tibble. One row per league: BSL, TBL, KBSL, TKBL, TB2L
and the youth leagues with their `activity_id`. Every column below is
always present (a zero-row tibble keeps them and their types); an answer
with nothing in it raises `wehoop_no_data`, as in sportsdataverse-py.

|  |  |  |
|----|----|----|
| col_name | type | description |
| activity_id | integer | Activity id (faaliyet = activity; key space: TBF league-SEASONS, new every season: BSL 2026-27 = 22214, BSL 2025-26 = 20728, TBL 2026-27 = 22215, KBSL 2026-27 = 22209). Cast to an integer from the 22214 / 22214.0 the API sends. |
| name | character | Activity name '`<LEAGUE>` YYYY-YYYY' ('BSL 2026-2027'). |
| display_name | character | League short name ('BSL', 'KBSL', 'TBL', 'TKBL', 'TB2L', 'BGL', 'BGLK', 'KBBL'). |
| competition | character | TBF league the row belongs to: bsl, tbl or kbsl (the request's competition, or the league prefix the API reports). |
| gender | character | Gender in Turkish: 'Erkek' = men, 'Kadin' = women. |
| season_id | integer | Internal TBF season id (key space: TBF seasons, global across leagues: 174 = 2026-2027, 172 = 2025-2026; the odd ids are international UA- seasons). Never an sdv key: use season (END year). |
| season_label | character | Season label as TBF writes it, 'YYYY-YYYY' (start and end year). |
| season | integer | Season END year (2027 = the 2026-2027 season), read from the 'YYYY-YYYY' label or the request; the sdv season key. Not the internal TBF season id (season_id). |
| sort | integer | Display order in the app (integer, 1 = first: BSL). |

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
  try(tbf_leagues(season = 2027))
#> Warning: `tbf_leagues()` was deprecated in wehoop 3.1.0.
#> ℹ miniappapi.tbf.org.tr answers every request with HTTP 403 and a bot-check
#>   page (checked 2026-12-15).
#> ℹ wehoop does not solve bot checks and TBF publishes no other API, so the
#>   `tbf_*()` functions will be removed in a later release.
#> Error in tbf_leagues(season = 2027) : 
#> miniappapi.tbf.org.tr/webapi-service/api/League/get-leagues-and-seasons-by-prefix
#> answered HTTP 403: <!DOCTYPE html> <!--[if lt IE 7]> <html class="no-js ie6
#> oldie" lang="en-US"> <![endif]--> <!--[if IE 7]> <html class="no-js ie7 oldie"
#> lang="en-US"> <![endif]--> <!--[if IE 8]> <html class="no-js ie8
# }
```
