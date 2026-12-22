# Get Women's college basketball NET rankings for the current date from the NCAA website

Get Women's college basketball NET rankings for the current date from
the NCAA website

## Usage

``` r
ncaa_wbb_NET_rankings()
```

## Value

Returns a tibble

|  |  |  |
|----|----|----|
| col_name | types | description |
| rank | integer | Whether to include statistical ranks in the returned table. |
| previous | integer | Previous. |
| school | character | Player's school / college (when distinct from 'college'). |
| conference | character | Filter players or teams by conference. |
| record | character | Record string (e.g. '12-4'). |
| road | character | Road. |
| neutral | character | Neutral. |
| home | character | Home. |
| non_div_i | character | Non div i. |

## Author

Saiem Gilani

## Examples

``` r
# Get current NCAA NET rankings
# \donttest{
  try(ncaa_wbb_NET_rankings())
#> Warning: ! ncaa_wbb_NET_rankings(): The `fill` argument of `html_table()` is deprecated
#>   as of rvest 1.0.0. ℹ An improved algorithm fills by default so it is no
#>   longer needed. ℹ The deprecated feature was likely used in the wehoop
#>   package.  Please report the issue at
#>   <https://github.com/sportsdataverse/wehoop/issues>.
#> ── NCAA WBB NET Rankings Information from NCAA.com ───────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-22 09:28:25 UTC
#> # A tibble: 363 × 13
#>     rank school  record conference road  neutral home  non_div_i previous quad_1
#>    <int> <chr>   <chr>  <chr>      <chr> <chr>   <chr> <chr>        <int> <chr> 
#>  1     1 Michig… 12-0   Big Ten    3-0   3-0     6-0   0-0              1 4-0   
#>  2     2 South … 15-0   SEC        3-0   6-0     6-0   0-0              2 9-0   
#>  3     3 LSU     14-0   SEC        2-0   4-0     8-0   0-0              3 3-0   
#>  4     4 Texas   15-0   SEC        2-0   4-0     9-0   0-0              4 6-0   
#>  5     5 Southe… 13-1   Big Ten    1-0   7-1     5-0   0-0              5 5-1   
#>  6     6 UConn   9-5    Big East   1-3   2-2     6-0   0-0              6 5-5   
#>  7     7 Kentuc… 13-0   SEC        1-0   4-0     8-0   0-0              7 2-0   
#>  8     8 Duke    7-5    ACC        3-0   1-3     3-2   0-0              8 1-5   
#>  9     9 Louisv… 14-2   ACC        2-2   1-0     11-0  1-0              9 2-2   
#> 10    10 TCU     14-1   Big 12     1-0   3-1     10-0  0-0             10 1-1   
#> # ℹ 353 more rows
#> # ℹ 3 more variables: quad_2 <chr>, quad_3 <chr>, quad_4 <chr>
# }
```
