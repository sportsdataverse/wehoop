# **Bart Torvik Women's T-Rank Ratings**

**Get women's college basketball T-Rank team ratings and adjusted
efficiencies from [barttorvik.com](https://barttorvik.com/ncaaw/).**
Pulls the `/ncaaw/{year}_team_results.csv` file (one row per team). No
API key required.

## Usage

``` r
bart_wbb_ratings(year = most_recent_wbb_season())
```

## Arguments

- year:

  Season, 4-digit ending-year format (e.g. `2024`). Defaults to
  [`most_recent_wbb_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wbb_season.md).

## Value

A `wehoop_data` tibble, one row per team: `rank`, `team`, `conf`,
`record`, `adjoe`, `adjde`, `barthag`, plus projection / SOS / quality
columns, and `year`.

## See also

Other Bart Torvik Functions:
[`bart_wbb_game_schedule()`](https://wehoop.sportsdataverse.org/reference/bart_wbb_game_schedule.md)

## Examples

``` r
# \donttest{
  try(bart_wbb_ratings(year = 2024))
#> ── Bart Torvik women's T-Rank ratings from barttorvik.com ────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-11-30 20:44:18 UTC
#> # A tibble: 360 × 46
#>     rank team     conf  record adjoe oe_rank adjde de_rank barthag rank_2 proj_w
#>    <int> <chr>    <chr> <chr>  <dbl>   <int> <dbl>   <int>   <dbl>  <int>  <dbl>
#>  1     1 South C… SEC   38-0    123.       2  74.1       1   0.997      1     38
#>  2     2 Connect… BE    33-6    120.       4  75.2       2   0.995      2     33
#>  3     3 Texas    B12   33-5    119.       6  76.8       8   0.994      3     33
#>  4     4 Iowa     B10   34-5    128.       1  85.0      44   0.991      4     34
#>  5     5 UCLA     P12   27-7    115.      14  76.4       6   0.991      5     27
#>  6     6 Stanford P12   30-6    120.       3  80.7      18   0.990      6     30
#>  7     7 LSU      SEC   31-6    118.       7  79.2      13   0.990      7     31
#>  8     8 USC      P12   29-6    116.      10  79.9      16   0.987      8     29
#>  9     9 Ohio St. B10   26-6    114.      15  78.7      12   0.986      9     26
#> 10    10 Notre D… ACC   28-7    111.      26  76.3       4   0.986     10     28
#> # ℹ 350 more rows
#> # ℹ 35 more variables: proj_l <dbl>, pro_con_w <dbl>, pro_con_l <dbl>,
#> #   con_rec <chr>, sos <dbl>, ncsos <dbl>, consos <dbl>, proj_sos <dbl>,
#> #   proj_noncon_sos <dbl>, proj_con_sos <dbl>, elite_sos <dbl>,
#> #   elite_noncon_sos <dbl>, opp_oe <dbl>, opp_de <dbl>, opp_proj_oe <dbl>,
#> #   opp_proj_de <dbl>, con_adj_oe <dbl>, con_adj_de <dbl>, qual_o <dbl>,
#> #   qual_d <dbl>, qual_barthag <dbl>, qual_games <dbl>, fun <dbl>, …
# }
```
