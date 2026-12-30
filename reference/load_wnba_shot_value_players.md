# **Load WNBA player shot value (points above the zone model) from the data repo**

Loads the player table of the `wnba_shot_value` release: one row per
shooter per season, with the field-goal points scored above the zone
model's expectation and the quality of the shooter's shot selection.
Every regular-season shooter with 1 or more attempts is listed (no
minimum). The team table of the same release is
[`load_wnba_shot_value_teams()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_teams.md).
Produced by the sportsdataverse-py WNBA shot-value model.

## Usage

``` r
load_wnba_shot_value_players(
  seasons = most_recent_wnba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_shot_value>

## Arguments

- seasons:

  A vector of 4-digit years associated with given WNBA seasons, or
  `TRUE` for every published season. Published coverage runs 1997
  through
  [`most_recent_wnba_stats_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wnba_stats_season.md),
  with no gaps. (Min: 1997)

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

`load_wnba_shot_value_players()` returns a `wehoop_data` tibble with one
row per shooter per season. When both `dbConnection` and `tablename` are
supplied, the rows are appended to that table and `NULL` is returned
instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | WNBA season (calendar year; 2026 = the 2026 season). |
| player_id | integer | WNBA stats person id of the shooter (no name column: the shots carry surnames only). |
| fga | integer | Regular-season field-goal attempts (two and three) with a team and shooter. Every shooter with 1 or more attempts is listed (no minimum). |
| fgm | integer | Field goals made. |
| points | numeric | Field-goal points scored (free throws excluded). |
| xpoints | numeric | Expected field-goal points: each attempt's zone make rate that season x its value. |
| exp_makes | numeric | Expected makes: the sum of each attempt's zone make rate (the league's make rate in that zone that season, from the same shots). |
| points_above_expected | numeric | points minus xpoints. Positive = scored more than the zones' league rates imply. |
| raw_above_pct | numeric | Makes above expected per attempt, (fgm - exp_makes) / fga, as a fraction (0.05 = 5 points of FG%). |
| talent_pct | numeric | raw_above_pct shrunk toward 0 by fga / (fga + 60), a fraction; k = 60 is a placeholder, not fitted on WNBA data. Positive = better shooter than their zones' league rates. |
| xev_per_shot | numeric | Mean expected points per attempt: the value of the zones they shoot from, independent of makes. |
| league_xev_per_shot | numeric | League mean expected points per regular-season attempt that season; the same on every row. |
| selection_quality | numeric | xev_per_shot minus league_xev_per_shot, points per shot. Positive = higher-value zones than the league average. |

## Details

The expectation is a zone model only, so the league's expected
field-goal rate equals its observed rate by construction. Through 2010 a
fifth to a third of shots have no location (0, 0) and form one
"Unlocated" zone, which flattens that era's `xev_per_shot` and
`selection_quality`. Every value is a point estimate, with no standard
error.

## See also

Other Model Dataset loader functions:
[`load_wbb_adjusted_breakdowns()`](https://wehoop.sportsdataverse.org/reference/load_wbb_adjusted_breakdowns.md),
[`load_wbb_team_adjustment_ledger()`](https://wehoop.sportsdataverse.org/reference/load_wbb_team_adjustment_ledger.md),
[`load_wnba_current_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_current_impact.md),
[`load_wnba_player_impact()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md),
[`load_wnba_playtype_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_playtype_impact.md),
[`load_wnba_shot_value_teams()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_teams.md),
[`load_wnba_team_power_index()`](https://wehoop.sportsdataverse.org/reference/load_wnba_team_power_index.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_wnba_shot_value_players(seasons = most_recent_wnba_stats_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 238 × 13
#>    season player_id   fga   fgm points xpoints exp_makes points_above_expected
#>     <int>     <int> <int> <int>  <dbl>   <dbl>     <dbl>                 <dbl>
#>  1   2026    201886   358   144    339  376.      157.                 -37.0  
#>  2   2026    202252    59    24     62   61.7      23.9                  0.262
#>  3   2026    202664   198    90    207  201.       89.8                  5.64 
#>  4   2026    203014   572   295    648  570.      260.                  77.6  
#>  5   2026    203024    32    13     33   33.3      13.3                 -0.327
#>  6   2026    203026   274   126    278  285.      127.                  -7.03 
#>  7   2026    203398   184    97    195  185.       92.0                  9.61 
#>  8   2026    203400   222    87    200  221.       99.1                -21.3  
#>  9   2026    203405     7     3      6    7.13      3.56                -1.13 
#> 10   2026    203822   163    80    172  184.       83.7                -11.8  
#> # ℹ 228 more rows
#> # ℹ 5 more variables: raw_above_pct <dbl>, talent_pct <dbl>,
#> #   xev_per_shot <dbl>, league_xev_per_shot <dbl>, selection_quality <dbl>
# }
```
