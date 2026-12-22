# **Load the WNBA team-game percentiles**

Loads the `espn_wnba_percentiles` release: the 1st to 99th percentile of
a season's WNBA team-games (regular season and playoffs; the All-Star
games and the Commissioner's Cup final are left out). 99 rows a season,
one per percentile (`pctile`), and one column per team-game rate. Each
column is ranked on its own, so a row is not one team's game, and a high
rung of `tov_pct` is a turnover-prone game.

## Usage

``` r
load_wnba_percentiles(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_wnba_percentiles` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_percentiles>,
published by <https://github.com/sportsdataverse/wehoop-wnba-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's calendar year. Published
  coverage starts at 2004. Pass `seasons = TRUE` for every published
  season.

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
| ast_pct | numeric | Assists per made field goal. |
| stl_pct | numeric | Steals per opponent possession. |
| blk_pct | numeric | Blocks per opponent two-point attempt. |
| reb | numeric | Offensive plus defensive rebounds by a team in a game. Team rebounds are left out: ESPN counts them in some seasons only. |
| ast | numeric | Assists by a team in a game. |
| stl | numeric | Steals by a team in a game. |
| blk | numeric | Blocks by a team in a game. |
| tov | numeric | Turnovers by a team in a game. |
| season | integer | Season year (the year the season ends in; WNBA seasons are single-year). |
| team_games | integer | Regular-season and playoff team-games the ladder ranks. ESPN has no box score for about one game in ten of 2004. |

## See also

Other WNBA loader functions:
[`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)

## Examples

``` r
# \donttest{
  try(load_wnba_percentiles(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 99 × 27
#>    pctile   pts possessions  pace off_rtg net_rtg efg_pct ts_pct fg_pct fg2_pct
#>     <dbl> <dbl>       <dbl> <dbl>   <dbl>   <dbl>   <dbl>  <dbl>  <dbl>   <dbl>
#>  1   0.01    58        72.7  72.7    74.3   -42.2   0.350  0.400  0.300   0.318
#>  2   0.02    62        73.4  73.4    77.6   -38.0   0.359  0.415  0.325   0.340
#>  3   0.03    64        74.5  74.5    79.6   -33.0   0.370  0.422  0.333   0.362
#>  4   0.04    65        75.1  75.1    80.6   -30.9   0.379  0.431  0.338   0.370
#>  5   0.05    66        75.4  75.4    81.8   -27.9   0.389  0.435  0.342   0.378
#>  6   0.06    67        75.7  75.7    82.7   -26.6   0.394  0.441  0.346   0.381
#>  7   0.07    68        75.9  75.8    84.1   -24.9   0.397  0.448  0.351   0.395
#>  8   0.08    69        76.7  76.2    85.3   -24.3   0.403  0.457  0.356   0.4  
#>  9   0.09    69        77.0  76.7    86.4   -23.3   0.409  0.462  0.361   0.405
#> 10   0.1     70        77.3  77.0    87.2   -22.6   0.412  0.467  0.366   0.410
#> # ℹ 89 more rows
#> # ℹ 17 more variables: fg3_pct <dbl>, ft_pct <dbl>, fg3a_rate <dbl>,
#> #   ft_rate <dbl>, tov_pct <dbl>, orb_pct <dbl>, drb_pct <dbl>, ast_pct <dbl>,
#> #   stl_pct <dbl>, blk_pct <dbl>, reb <dbl>, ast <dbl>, stl <dbl>, blk <dbl>,
#> #   tov <dbl>, season <int>, team_games <int>
# }
```
