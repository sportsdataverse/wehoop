# **Load women's college basketball team-game percentiles**

Loads the `espn_womens_college_basketball_percentiles` release: the 1st
to 99th percentile of a season's Division I women's team-games. 99 rows
a season, one per percentile (`pctile`), and one column per team-game
rate. Each column is ranked on its own, so a row is not one team's game,
and a high rung of `tov_pct` is a turnover-prone game. Columns that
ESPN's early box scores did not record, such as turnovers, are `NA` in
those seasons.

## Usage

``` r
load_wbb_percentiles(
  seasons = most_recent_wbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_womens_college_basketball_percentiles` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_womens_college_basketball_percentiles>,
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

Returns a `wehoop_data` tibble with one row per percentile per season.

|  |  |  |
|----|----|----|
| col_name | types | description |
| pctile | numeric | Rung of the ladder, 0.01 to 0.99. Every other cell is the value at that quantile of the season's team-games. |
| pts | numeric | Points scored by a team in a game. |
| possessions | numeric | Estimated possessions in the game. |
| pace | numeric | Possessions per 40 minutes. |
| off_rtg | numeric | Points scored per 100 possessions. |
| net_rtg | numeric | Points scored minus points allowed, per 100 possessions. |
| efg_pct | numeric | Effective field-goal percentage as a fraction, (FGM + 0.5 \* 3PM) / FGA. |
| ts_pct | numeric | True-shooting percentage as a fraction, points / (2 \* (FGA + 0.44 \* FTA)). |
| fg_pct | numeric | Field-goal percentage as a fraction. |
| fg2_pct | numeric | Two-point field-goal percentage as a fraction. |
| fg3_pct | numeric | Three-point field-goal percentage as a fraction. |
| ft_pct | numeric | Free-throw percentage as a fraction. |
| fg3a_rate | numeric | Share of field-goal attempts that were threes. |
| ft_rate | numeric | Free-throw attempts per field-goal attempt. |
| tov_pct | numeric | Share of plays ending in a turnover. A high rung is a turnover-prone game, not a good one. |
| orb_pct | numeric | Share of available offensive rebounds the team took. |
| drb_pct | numeric | Share of available defensive rebounds the team took. |
| ast_pct | numeric | Assists per made field goal; `NA` before the season most box scores record assists. |
| stl_pct | numeric | Steals per opponent possession. |
| blk_pct | numeric | Blocks per opponent two-point attempt. |
| reb | numeric | Total rebounds by a team in a game. |
| ast | numeric | Assists by a team in a game. |
| stl | numeric | Steals by a team in a game. |
| blk | numeric | Blocks by a team in a game. |
| tov | numeric | Turnovers by a team in a game. |
| season | integer | Season end-year (2026 = the 2025-26 season). |
| team_games | integer | Team-games between Division I teams the ladder ranks. ESPN's box scores cover only part of the schedule before 2016-17. |

## See also

Other WBB loader functions:
[`load_wbb_game_player_splits()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_player_splits.md),
[`load_wbb_game_team_splits()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_team_splits.md),
[`load_wbb_official_seasons()`](https://wehoop.sportsdataverse.org/reference/load_wbb_official_seasons.md),
[`load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md),
[`load_wbb_rolling_windows()`](https://wehoop.sportsdataverse.org/reference/load_wbb_rolling_windows.md)

## Examples

``` r
# \donttest{
  try(load_wbb_percentiles(seasons = most_recent_wbb_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 99 × 27
#>    pctile   pts possessions  pace off_rtg net_rtg efg_pct ts_pct fg_pct fg2_pct
#>     <dbl> <dbl>       <dbl> <dbl>   <dbl>   <dbl>   <dbl>  <dbl>  <dbl>   <dbl>
#>  1   0.01    33        59.2  59.2    45.0   -84.0   0.245  0.283  0.217   0.226
#>  2   0.02    36        60.6  60.5    50.7   -74.8   0.270  0.313  0.241   0.25 
#>  3   0.03    39        61.3  61.3    54.3   -67.8   0.287  0.329  0.25    0.267
#>  4   0.04    40        62.0  62.0    57.2   -62.8   0.297  0.340  0.263   0.28 
#>  5   0.05    42        62.5  62.5    59.2   -58.3   0.306  0.348  0.271   0.286
#>  6   0.06    43        62.9  62.9    61.0   -54.9   0.314  0.356  0.278   0.297
#>  7   0.07    44        63.2  63.1    63.1   -51.6   0.318  0.363  0.286   0.304
#>  8   0.08    45        63.6  63.4    64.6   -48.4   0.325  0.369  0.291   0.310
#>  9   0.09    46        63.8  63.7    65.5   -45.6   0.331  0.375  0.295   0.316
#> 10   0.1     47        64.1  63.9    66.3   -43.3   0.338  0.379  0.3     0.324
#> # ℹ 89 more rows
#> # ℹ 17 more variables: fg3_pct <dbl>, ft_pct <dbl>, fg3a_rate <dbl>,
#> #   ft_rate <dbl>, tov_pct <dbl>, orb_pct <dbl>, drb_pct <dbl>, ast_pct <dbl>,
#> #   stl_pct <dbl>, blk_pct <dbl>, reb <dbl>, ast <dbl>, stl <dbl>, blk <dbl>,
#> #   tov <dbl>, season <int>, team_games <int>
# }
```
