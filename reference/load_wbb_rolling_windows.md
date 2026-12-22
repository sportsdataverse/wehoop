# **Load women's college basketball shooting form over rolling shot windows**

Loads the `espn_womens_college_basketball_rolling_windows` release:
every Division I shooter's make rate over her last `window_n` (50 and
200) field-goal attempts (`metric = "fg_pct"`) and three-point attempts
(`"fg3_pct"`), computed from
[`load_wbb_shots()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md).
Windows count attempts, not games, and cross season boundaries: `cur` is
the latest window, `prev` the window before it, `season_start` the
window entering the season and `career_baseline` every attempt before
`cur`'s window. Keep `qualified` rows before ranking or comparing
players. `entity_id` is the ESPN athlete id and `team_id` the ESPN team
id, both integer: they join `athlete_id` and `team_id` in
[`load_wbb_player_box()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md).

## Usage

``` r
load_wbb_rolling_windows(
  seasons = most_recent_wbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_womens_college_basketball_rolling_windows` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_womens_college_basketball_rolling_windows>,
published by <https://github.com/sportsdataverse/wehoop-wbb-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 2004 (2003-04). Pass `seasons = TRUE` for
  every published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

Returns a `wehoop_data` tibble with one row per player per metric per
window size.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season the windows run through, as the year it ends in (2026 = 2025-26). |
| entity_type | character | Always "player". |
| entity_id | integer | ESPN athlete id of the shooter. It follows the player across seasons and schools. |
| entity_name | character | Shooter's name from the play-by-play; ESPN left it out of about a quarter of the shots from 2004 to 2013, so it can be `NA` there. |
| team_id | integer | ESPN team id of the shooter's latest counted attempt through the season. |
| metric | character | What the row measures: "fg_pct" or "fg3_pct". |
| window_unit | character | What the window counts: "fga" (every field-goal attempt) or "fg3a" (three-point attempts), regular season and postseason. |
| window_n | integer | Window size in attempts (50 or 200), not games. |
| cur | numeric | Make rate over the player's last n attempts through the season (the current window). |
| prev | numeric | Make rate over the `window_n` attempts just before the current window; `NA` unless that whole window exists. |
| season_start | numeric | Make rate over the last `window_n` attempts before the season began; `NA` unless the player had taken that many by then. |
| career_baseline | numeric | Make rate over every recorded attempt (2003-04 on) before the current window; `NA` unless there are at least `window_n` of them. |
| delta_prev | numeric | cur - prev; `NA` when either side is `NA`. |
| delta_season | numeric | cur - `season_start`; `NA` when either side is `NA`. |
| delta_career | numeric | cur - `career_baseline`; `NA` when either side is `NA`. |
| delta_prev_rank | integer | Rank of `delta_prev` among the season's `qualified` rows of the same window, 1 = biggest riser; ties share the lowest rank. |
| n | integer | Attempts the current window holds, `window_n`, or fewer for a player who has not taken that many. |
| qualified | logical | `TRUE` when n equals `window_n`. Filter on it before ranking players. |
| last_event_date | Date | Date of the player's latest counted attempt through the season. |
| as_of_date | Date | Date of the latest counted attempt in the league that season, the date the windows are current through. |
| id_source | character | Whose player ids `entity_id` holds: always "espn". |

## See also

Other WBB loader functions:
[`load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md),
[`load_wbb_percentiles()`](https://wehoop.sportsdataverse.org/reference/load_wbb_percentiles.md)

## Examples

``` r
# \donttest{
  try(load_wbb_rolling_windows(seasons = most_recent_wbb_season()))
#> Warning: Failed to read
#> <https://github.com/sportsdataverse/sportsdataverse-data/releases/download/espn_womens_college_basketball_rolling_windows/rolling_windows_2027.rds>
#> after 1 attempt.
#> ! The result is incomplete: it is missing this file.
#> ✖ cannot open the connection to
#>   'https://github.com/sportsdataverse/sportsdataverse-data/releases/download/espn_womens_college_basketball_rolling_windows/rolling_windows_2027.rds';
#>   cannot open URL
#>   'https://github.com/sportsdataverse/sportsdataverse-data/releases/download/espn_womens_college_basketball_rolling_windows/rolling_windows_2027.rds':
#>   HTTP status was '404 Not Found'
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 0 × 0
# }
```
