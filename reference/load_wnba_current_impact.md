# **Load WNBA current player impact (weekly, Kalman-filtered) from the data repo**

Loads the `wnba_current_impact` release: each WNBA player's current
offensive, defensive and net impact per 100 possessions entering each
`as_of` date (weekly, plus the day after the season's last game), from a
box-score prior and the regular-season games played before that date.
Filter to one `as_of` for a point-in-time table, and never use a row
whose `as_of` is after the decision date. A season lists the players
whose last game is within 365 days of `as_of`; only regular-season games
count. Produced by the sportsdataverse-py WNBA current-impact model.

## Usage

``` r
load_wnba_current_impact(
  seasons = most_recent_wnba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_current_impact>

## Arguments

- seasons:

  A vector of 4-digit years associated with given WNBA seasons, or
  `TRUE` for every published season. Published coverage runs 2007
  through
  [`most_recent_wnba_stats_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wnba_stats_season.md),
  with no gaps. (Min: 2007)

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

`load_wnba_current_impact()` returns a `wehoop_data` tibble with one row
per player per `as_of` date. When both `dbConnection` and `tablename`
are supplied, the rows are appended to that table and `NULL` is returned
instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| player_id | integer | WNBA stats person id. |
| as_of | Date | The rating date: only games dated strictly before it are used. |
| season | integer | Season of the as_of dates (calendar year). |
| o_current_impact | numeric | Expected offensive impact per 100 on as_of: o_prior plus the Kalman-filtered offensive deviation from it. |
| d_current_impact | numeric | Expected defensive impact per 100 on as_of (positive = good defense): d_prior plus the filtered defensive deviation. |
| current_impact | numeric | o_current_impact + d_current_impact. |
| o_prior | numeric | The offensive box prior in force on as_of (the latest prior date on or before it), per 100. |
| d_prior | numeric | The defensive box prior in force on as_of, per 100 (positive = good defense). |
| off_poss | integer | Offensive possessions this season before as_of (0 for a player carried from an earlier season who has not played in this one). |
| def_poss | integer | Defensive possessions this season before as_of. |
| last_game_date | Date | Date of the player's last game before as_of in the input. |
| o_prior_weight | numeric | Prior weight of o_current_impact (0-1): the offensive deviation's posterior variance over its variance with no game updates. Equals the box prior's weight in the estimate while the prior is fixed and no shock falls between the player's games, and sits above it with shocks. Near 1 for a player with few games; falls as the player's games (this season's and carried earlier ones) accumulate, and a season, team-change or drift shock raises it. |
| d_prior_weight | numeric | Prior weight of d_current_impact (0-1): the same variance ratio for the defensive deviation. |
| prior_weight | numeric | Prior weight of current_impact (0-1): the net (offense + defense) deviation's posterior variance over its no-update variance. |
| o_current_impact_sd | numeric | Posterior SD of o_current_impact (per 100): the filter's own uncertainty, taking the box prior as known and the fitted shock SDs and points variance as true, so a floor on the error rather than a resampled interval. Falls as the player's games accumulate. |
| d_current_impact_sd | numeric | Posterior SD of d_current_impact (per 100), as o_current_impact_sd. |
| current_impact_sd | numeric | Posterior SD of current_impact (per 100): the net deviation's, with the offense-defense covariance. |

## See also

Other Model Dataset loader functions:
[`load_wbb_adjusted_breakdowns()`](https://wehoop.sportsdataverse.org/reference/load_wbb_adjusted_breakdowns.md),
[`load_wbb_team_adjustment_ledger()`](https://wehoop.sportsdataverse.org/reference/load_wbb_team_adjustment_ledger.md),
[`load_wnba_player_impact()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md),
[`load_wnba_playtype_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_playtype_impact.md),
[`load_wnba_shot_value_players()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_players.md),
[`load_wnba_shot_value_teams()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_teams.md),
[`load_wnba_team_power_index()`](https://wehoop.sportsdataverse.org/reference/load_wnba_team_power_index.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_wnba_current_impact(seasons = most_recent_wnba_stats_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 5,321 × 17
#>    player_id as_of      season o_current_impact d_current_impact current_impact
#>        <int> <date>      <int>            <dbl>            <dbl>          <dbl>
#>  1    201886 2026-05-08   2026           -0.945           1.21            0.265
#>  2    202250 2026-05-08   2026           -1.20           -1.04           -2.24 
#>  3    202252 2026-05-08   2026           -3.81            0.960          -2.85 
#>  4    202641 2026-05-08   2026           -5.44           -0.747          -6.19 
#>  5    202664 2026-05-08   2026            1.10            2.10            3.20 
#>  6    203014 2026-05-08   2026            2.53            1.32            3.85 
#>  7    203024 2026-05-08   2026           -2.06           -1.99           -4.05 
#>  8    203026 2026-05-08   2026            1.46            0.623           2.08 
#>  9    203035 2026-05-08   2026           -1.47            0.0631         -1.41 
#> 10    203398 2026-05-08   2026           -0.734           0.439          -0.295
#> # ℹ 5,311 more rows
#> # ℹ 11 more variables: o_prior <dbl>, d_prior <dbl>, off_poss <int>,
#> #   def_poss <int>, last_game_date <date>, o_prior_weight <dbl>,
#> #   d_prior_weight <dbl>, prior_weight <dbl>, o_current_impact_sd <dbl>,
#> #   d_current_impact_sd <dbl>, current_impact_sd <dbl>
# }
```
