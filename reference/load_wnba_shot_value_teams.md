# **Load WNBA team shot value (points above the zone model) from the data repo**

Loads the team table of the `wnba_shot_value` release: one row per team
per season, with the field-goal points scored above the zone model's
expectation. The player table of the same release is
[`load_wnba_shot_value_players()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_players.md).
Produced by the sportsdataverse-py WNBA shot-value model.

## Usage

``` r
load_wnba_shot_value_teams(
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

`load_wnba_shot_value_teams()` returns a `wehoop_data` tibble with one
row per team per season. When both `dbConnection` and `tablename` are
supplied, the rows are appended to that table and `NULL` is returned
instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | WNBA season (calendar year; 2026 = the 2026 season). |
| team_id | integer | WNBA stats team id. |
| team_tricode | character | Team three-letter code from the shots table. |
| fga | integer | Regular-season field-goal attempts (two and three) with a team and shooter. |
| fgm | integer | Field goals made. |
| points | numeric | Field-goal points scored (free throws excluded). |
| xpoints | numeric | Expected field-goal points: each attempt's zone make rate that season x its value. |
| points_above_expected | numeric | points minus xpoints. Positive = scored more than the zones' league rates imply. |
| fg_pct | numeric | fgm / fga, a fraction. |
| xev_per_shot | numeric | xpoints / fga: expected points per attempt from the team's shot zones. |
| pps | numeric | points / fga: field-goal points per attempt. |

## Details

The expectation is a zone model only, so the league's expected
field-goal rate equals its observed rate by construction. Through 2010 a
fifth to a third of shots have no location (0, 0) and form one
"Unlocated" zone, which flattens that era's `xev_per_shot`. Every value
is a point estimate, with no standard error.

## See also

Other Model Dataset loader functions:
[`load_wbb_adjusted_breakdowns()`](https://wehoop.sportsdataverse.org/reference/load_wbb_adjusted_breakdowns.md),
[`load_wbb_team_adjustment_ledger()`](https://wehoop.sportsdataverse.org/reference/load_wbb_team_adjustment_ledger.md),
[`load_wnba_current_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_current_impact.md),
[`load_wnba_player_impact()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md),
[`load_wnba_playtype_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_playtype_impact.md),
[`load_wnba_shot_value_players()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_players.md),
[`load_wnba_team_power_index()`](https://wehoop.sportsdataverse.org/reference/load_wnba_team_power_index.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_wnba_shot_value_teams(seasons = most_recent_wnba_stats_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 15 × 11
#>    season  team_id team_tricode   fga   fgm points xpoints points_above_expected
#>     <int>    <int> <chr>        <int> <int>  <dbl>   <dbl>                 <dbl>
#>  1   2026   1.61e9 NYL           2961  1362   3173   3090.                 82.8 
#>  2   2026   1.61e9 PHX           2886  1283   2913   2921.                 -8.09
#>  3   2026   1.61e9 LVA           3008  1463   3308   2954.                354.  
#>  4   2026   1.61e9 LAS           3001  1388   3160   3106.                 54.4 
#>  5   2026   1.61e9 DAL           3125  1463   3289   3095.                194.  
#>  6   2026   1.61e9 WAS           2884  1309   2896   3041.               -145.  
#>  7   2026   1.61e9 CON           3015  1281   2823   3074.               -251.  
#>  8   2026   1.61e9 MIN           3113  1484   3374   3198.                176.  
#>  9   2026   1.61e9 IND           3045  1484   3420   3187.                233.  
#> 10   2026   1.61e9 PDX           2988  1340   3130   3105.                 25.4 
#> 11   2026   1.61e9 SEA           3061  1297   2963   3112.               -149.  
#> 12   2026   1.61e9 CHI           3073  1367   3057   3262.               -205.  
#> 13   2026   1.61e9 ATL           3144  1391   3176   3399.               -223.  
#> 14   2026   1.61e9 GSV           2993  1264   2987   3000.                -13.1 
#> 15   2026   1.61e9 TOR           2999  1304   3023   3149.               -126.  
#> # ℹ 3 more variables: fg_pct <dbl>, xev_per_shot <dbl>, pps <dbl>
# }
```
