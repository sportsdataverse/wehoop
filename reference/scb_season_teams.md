# **Get BBL / DBBL Season Teams**

Every team of a season: club id, season-team id, name and three-letter
code.

Endpoint: `GET https://api.basketball-bundesliga.de/seasons/{season}`
(DBBL: the same route on `https://api-1.dbbl.scb.world`).

## Usage

``` r
scb_season_teams(season, league = "dbbl")
```

## Arguments

- season:

  (required) Season END year (2026 = 2025-26, the sdv key). Sent to the
  API as its START-year seasonId (season - 1).

- league:

  (default `"dbbl"`, the women's DBBL) League: `bbl` (men, easyCredit
  Basketball Bundesliga, api.basketball-bundesliga.de) or `dbbl` (women,
  Toyota Damen-Basketball-Bundesliga, api-1.dbbl.scb.world). The two
  share one API; game ids overlap, so a game is (league, game_id).

## Value

A `wehoop_data` tibble: Every team of a season: club id, season-team id,
name and three-letter code. An empty valid answer raises
`wehoop_no_data`; the columns are always these, in this order
(sportsdataverse-py `scb_season_teams`):

|  |  |  |
|----|----|----|
| col_name | type | description |
| league | character | League the row belongs to: `bbl` (men) or `dbbl` (women); BBL and DBBL game ids overlap, so a game is (league, game_id). |
| season | integer | Season END year (2026 = 2025-26), the sdv key; the API's `season_id` plus one. |
| season_id | integer | The API's own season key, the START year (2025 = 2025-26); `season` minus one. |
| team_id | character | Club id; equal to `seasonTeamId` in every sample. Joins to `/teams/{teamId}`. |
| season_team_id | character | Season-team id; equal to the club `teamId` in every sample (BBL 2005-2026, DBBL 2024-2026). |
| team_name | character | Team name as listed that season (sponsor names included). |
| tlc | character | Three-letter club code. |
| logo_url | character | Logo image URL (per season). |

## Details

Source, terms of use, request pacing, seasons, ids, coverage and error
classes of this family: see the notes in
[`scb_seasons()`](https://wehoop.sportsdataverse.org/reference/scb_seasons.md).

## See also

[family_scb](https://wehoop.sportsdataverse.org/reference/family_scb.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(scb_season_teams(season = 2026))
#> Error in scb_season_teams(season = 2026) : 
#>   www.easycredit-bbl.de/: fetch failed after 3 attempts: Failed to perform
#> HTTP request. Caused by error in `curl::curl_fetch_memory()`: ! Timeout was
#> reached [www.easycredit-bbl.de]: Connection timed out after 60002 milliseconds
#> Caused by error in `httr2::req_perform()` at wehoop/R/intl_basketball_runtime.R:234:3:
#> ! Failed to perform HTTP request.
#> Caused by error in `curl::curl_fetch_memory()`:
#> ! Timeout was reached [www.easycredit-bbl.de]:
#> Connection timed out after 60002 milliseconds
# }
```
