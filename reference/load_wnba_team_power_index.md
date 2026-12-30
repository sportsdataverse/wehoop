# **Load WNBA team power index**

Loads the `espn_wnba_team_power_index` release: ESPN's Basketball Power
Index (BPI), one row per team and read date, with the rating and its
offensive and defensive parts, the record, the projected record and the
chances to reach each playoff round and win the title. `team_id` is the
ESPN team id, the one
[`load_wnba_schedule()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
and
[`load_wnba_team_box()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
use.

Seasons through 2025 were read once. From 2026 the file gains a row per
team each day (`as_of_date`), so keep the latest `as_of_date` for one
row per team. `last_updated` is when ESPN computed the table.

The files are Parquet, so this function needs the `arrow` package.

## Usage

``` r
load_wnba_team_power_index(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_wnba_team_power_index` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_team_power_index>,
published by <https://github.com/sportsdataverse/cfbfastR-cfb-data>.

## Arguments

- seasons:

  A vector of 4-digit years associated with given WNBA seasons, or
  `TRUE` for every published season. Published coverage starts at 2023.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

A `wehoop_data` tibble with one row per team per read date. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| as_of_date | Date | UTC date the table was read from ESPN. The current season has one read a day; a season finished before daily reads began has one. Use `last_updated` for the age of the ratings. |
| league | character | League of the table, always `wnba` here. |
| season | integer | Season, the calendar year it is played in. |
| last_updated | POSIXct | UTC time ESPN stamps on the table. |
| team_id | integer | ESPN team identifier, the same id as the league's ESPN schedule and roster loaders. |
| team_uid | character | ESPN composite unique identifier for the team, combining the sport, league and team ids. |
| team_abbreviation | character | ESPN's team abbreviation. |
| team_display_name | character | Full team name including location. |
| team_short_display_name | character | Shortened team name ESPN uses where space is tight. |
| team_nickname | character | Always `NA`: ESPN sends no nickname for WNBA teams in this table. |
| bpi | numeric | Basketball Power Index: expected point margin against an average opponent on a neutral court. |
| bpirank | numeric | Rank by `bpi` in the league, 1 the strongest. |
| bpioffense | numeric | Offensive part of `bpi`, in points; the two parts add up to `bpi`. |
| bpidefense | numeric | Defensive part of `bpi`, in points, where a higher value is a better defense. |
| numwins | numeric | Regular-season wins. |
| numlosses | numeric | Regular-season losses. |
| numwins_projections | numeric | `numwins` as ESPN repeats it in its projections block. |
| numlosses_projections | numeric | `numlosses` as ESPN repeats it in its projections block. |
| projectedw | numeric | Projected overall wins: results to date plus BPI projections of the games left. |
| projectedl | numeric | Projected overall losses: results to date plus BPI projections of the games left. |
| chancemakeplayoffs | numeric | Chance to make the playoffs, as a percentage. |
| projdraftslot | numeric | Projected draft slot of the team's own pick. |
| chancemakeplayoffs_playoffs | numeric | `chancemakeplayoffs` as ESPN repeats it in its playoffs block. |
| chancemakesemifinals | numeric | Chance to reach the semifinals, as a percentage. |
| chancemakefinals | numeric | Chance to reach the WNBA Finals, as a percentage. |
| chancechampion | numeric | Chance to win the championship, as a percentage. |

## See also

Other Model Dataset loader functions:
[`load_wbb_adjusted_breakdowns()`](https://wehoop.sportsdataverse.org/reference/load_wbb_adjusted_breakdowns.md),
[`load_wbb_team_adjustment_ledger()`](https://wehoop.sportsdataverse.org/reference/load_wbb_team_adjustment_ledger.md),
[`load_wnba_current_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_current_impact.md),
[`load_wnba_player_impact()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md),
[`load_wnba_playtype_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_playtype_impact.md),
[`load_wnba_shot_value_players()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_players.md),
[`load_wnba_shot_value_teams()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_teams.md)

## Examples

``` r
# \donttest{
  try(load_wnba_team_power_index(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 135 × 26
#>    as_of_date league season last_updated        team_id team_uid      
#>    <date>     <chr>   <int> <dttm>                <int> <chr>         
#>  1 2026-12-22 wnba     2026 2026-10-31 07:07:00       3 s:40~l:59~t:3 
#>  2 2026-12-22 wnba     2026 2026-10-31 07:07:00       5 s:40~l:59~t:5 
#>  3 2026-12-22 wnba     2026 2026-10-31 07:07:00       6 s:40~l:59~t:6 
#>  4 2026-12-22 wnba     2026 2026-10-31 07:07:00       8 s:40~l:59~t:8 
#>  5 2026-12-22 wnba     2026 2026-10-31 07:07:00       9 s:40~l:59~t:9 
#>  6 2026-12-22 wnba     2026 2026-10-31 07:07:00      11 s:40~l:59~t:11
#>  7 2026-12-22 wnba     2026 2026-10-31 07:07:00      14 s:40~l:59~t:14
#>  8 2026-12-22 wnba     2026 2026-10-31 07:07:00      16 s:40~l:59~t:16
#>  9 2026-12-22 wnba     2026 2026-10-31 07:07:00      17 s:40~l:59~t:17
#> 10 2026-12-22 wnba     2026 2026-10-31 07:07:00      18 s:40~l:59~t:18
#> # ℹ 125 more rows
#> # ℹ 20 more variables: team_abbreviation <chr>, team_display_name <chr>,
#> #   team_short_display_name <chr>, team_nickname <chr>, bpi <dbl>,
#> #   bpirank <dbl>, bpioffense <dbl>, bpidefense <dbl>, numwins <dbl>,
#> #   numlosses <dbl>, numwins_projections <dbl>, numlosses_projections <dbl>,
#> #   projectedw <dbl>, projectedl <dbl>, chancemakeplayoffs <dbl>,
#> #   projdraftslot <dbl>, chancemakeplayoffs_playoffs <dbl>, …
# }
```
