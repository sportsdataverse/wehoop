# **Get BBL / DBBL Seasons**

Seasons, newest first, with the active flag (BBL back to 1966, DBBL 2024
on).

Endpoint: `GET https://api.basketball-bundesliga.de/seasons` (DBBL: the
same route on `https://api-1.dbbl.scb.world`).

## Usage

``` r
scb_seasons(league = "dbbl")
```

## Arguments

- league:

  (default `"dbbl"`, the women's DBBL) League: `bbl` (men, easyCredit
  Basketball Bundesliga, api.basketball-bundesliga.de) or `dbbl` (women,
  Toyota Damen-Basketball-Bundesliga, api-1.dbbl.scb.world). The two
  share one API; game ids overlap, so a game is (league, game_id).

## Value

A `wehoop_data` tibble: Seasons, newest first, with the active flag (BBL
back to 1966, DBBL 2024 on). An empty valid answer raises
`wehoop_no_data`; the columns are always these, in this order
(sportsdataverse-py `scb_seasons`):

|  |  |  |
|----|----|----|
| col_name | type | description |
| league | character | League the row belongs to: `bbl` (men) or `dbbl` (women); BBL and DBBL game ids overlap, so a game is (league, game_id). |
| season | integer | Season END year (2026 = 2025-26), the sdv key; the API's `season_id` plus one. |
| season_id | integer | The API's own season key, the START year (2025 = 2025-26); `season` minus one. |
| is_active | logical | True for the season in progress. |

## Details

- Unofficial use of a public source: these wrappers read the front-end
  API of the German Bundesliga sites (easycredit-bbl.de,
  toyota-dbbl.de), run by SCB; payloads are not redistributed as release
  assets.

- Legal notice: the BBL Impressum forbids storing BBL content
  (`Inhalte`) in an information system without BBL's written permission.
  That is a copyright term, not a robots rule (the API host has no
  robots.txt). Keep requests slow (the runtime waits at least 1 s per
  host) and check the notice before you republish the data. The DBBL
  host is the same operator and API; check its own site notice as well.

- Both hosts need two headers: a constant `x-api-key` and an
  `x-api-secret` that rotates. The runtime derives the secret on first
  use from the key embedded in an easycredit-bbl.de page (reversed, `:`
  turned into `-`) and never logs or returns it. The derivation was
  reverse-engineered from observed requests and responses and has not
  been checked against the site's own front-end code; if the site
  changes how it signs requests, every call fails with
  `wehoop_asset_fetch`.

- Id key spaces: seasonId is the START year (2025 = 2025-26), so a
  wrapper's END-year `season` is sent as `season - 1`. Teams are keyed
  by teamId (seasonTeamId equals it in every sample). seasonPlayerId is
  per player per season and per club (a player traded mid-season has
  two); realPlayerId is the person. playerId is ambiguous (the
  seasonPlayerId in box scores, records and /season-players; the person
  in /transfers). Game ids are strings.

- Errors are classed conditions: `wehoop_no_data` (404, a 400 "not a
  valid" id, no rows, a box score of a game not yet started),
  `wehoop_bad_request` (a bad argument, another 400 / 422) and
  `wehoop_asset_fetch` (a refused secret after one re-derive, any other
  non-2xx, an HTML / non-JSON / error-shaped body, a truncated page, a
  body for another game, season, club or league, a box score still in
  play), all inheriting `wehoop_error`. Wrappers raise; only an HTTP 204
  or 205 (a box score before 2002-03, for example) and
  [`scb_game_actions()`](https://wehoop.sportsdataverse.org/reference/scb_game_actions.md)
  of a game without plays (2005-06, for example) are frames with zero
  rows.

- Players on plays: from 2017-18 to 2022-23 the API names a player only
  on made shots and their assists (about one play in five). Misses,
  rebounds, fouls, turnovers, steals, blocks and substitutions carry the
  team alone. Use the box score for player totals in those seasons.

- Team totals: up to 2016-17 the BBL box score splits a team's 2-point
  shots between its 2-point and field-goal columns;
  [`scb_game_teams()`](https://wehoop.sportsdataverse.org/reference/scb_game_teams.md)
  adds them up when the points confirm it, and `field_goals_recomputed`
  is `TRUE`.

## See also

[family_scb](https://wehoop.sportsdataverse.org/reference/family_scb.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(scb_seasons())
#> Error in scb_seasons() : 
#>   api-1.dbbl.scb.world/seasons refused the derived x-api-secret (HTTP 403)
#> after a re-derive: the page key may have rotated, or the host blocks this
#> address.
# }
```
