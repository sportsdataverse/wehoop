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
#> ── NCAA WBB NET Rankings Information from NCAA.com ───────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-12 04:38:10 UTC
#> # A tibble: 363 × 13
#>     rank school  record conference road  neutral home  non_div_i previous quad_1
#>    <int> <chr>   <chr>  <chr>      <chr> <chr>   <chr> <chr>        <int> <chr> 
#>  1     1 Michig… 10-0   Big Ten    2-0   3-0     5-0   0-0              1 3-0   
#>  2     2 South … 11-0   SEC        3-0   4-0     4-0   0-0              2 6-0   
#>  3     3 LSU     11-0   SEC        2-0   2-0     7-0   0-0              3 2-0   
#>  4     4 Texas   11-0   SEC        2-0   2-0     7-0   0-0              4 3-0   
#>  5     5 Southe… 9-1    Big Ten    1-0   4-1     4-0   0-0              5 2-1   
#>  6     6 UConn   7-4    Big East   1-3   2-1     4-0   0-0              6 4-4   
#>  7     7 Kentuc… 11-0   SEC        0-0   3-0     8-0   0-0              7 2-0   
#>  8     8 Illino… 9-0    Big Ten    2-0   2-0     5-0   0-0              8 0-0   
#>  9     9 TCU     12-1   Big 12     1-0   3-1     8-0   0-0              9 1-1   
#> 10    10 UCLA    9-0    Big Ten    2-0   1-0     6-0   0-0             10 2-0   
#> # ℹ 353 more rows
#> # ℹ 3 more variables: quad_2 <chr>, quad_3 <chr>, quad_4 <chr>
# }
```
