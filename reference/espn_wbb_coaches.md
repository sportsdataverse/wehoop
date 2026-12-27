# **Get ESPN Women's College Basketball Coaches**

**Get ESPN Women's College Basketball Coaches**

**Get ESPN Women's College Basketball Coaches**

## Usage

``` r
espn_wbb_coaches(season = most_recent_wbb_season(), ...)
```

## Arguments

- season:

  Season year (numeric, e.g. 2025). Defaults to the most recent WBB
  season.

- ...:

  Additional arguments; currently unused but retained for forward
  compatibility. Proxy configuration should use
  `options(wehoop.proxy = ...)` – see
  [`?wehoop`](https://wehoop.sportsdataverse.org/reference/wehoop-package.md)
  for details.

## Value

A single `wehoop_data` tibble with one row per coach.

|  |  |  |
|----|----|----|
| col_name | types | description |
| coach_id | character | Unique identifier for coach. |
| first_name | character | First name of the coach. |
| last_name | character | Last name of the coach. |
| full_name | character | First and last name of the coach. |
| experience | integer | Years of experience as a head coach; `NA` for most college and WNBA coaches. |
| team_id | character | ESPN id of the team the coach led in `season`; `NA` when the coach led none. |

## Details

ESPN lists today's head coaches whatever the `season`; `team_id` and
`experience` are those of the season asked for. Each coach is a request
of its own, ten at a time.

## See also

[family_espn_wbb](https://wehoop.sportsdataverse.org/reference/family_espn_wbb.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wbb_coaches(season = 2025)
#> ── ESPN WOMENS-COLLEGE-BASKETBALL Coaches from ESPN.com ──────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-27 01:02:24 UTC
#> # A tibble: 375 × 6
#>    coach_id first_name last_name    full_name           experience team_id
#>    <chr>    <chr>      <chr>        <chr>                    <int> <chr>  
#>  1 2167842  Larry      Vickers      Larry Vickers               NA NA     
#>  2 3068921  Randy      Norton       Randy Norton                 3 5      
#>  3 5153396  Yolisha    Jackson      Yolisha Jackson             NA 6      
#>  4 19643    G.P.       Gromacki     G.P. Gromacki               NA 7      
#>  5 5077966  Kelsi      Musick       Kelsi Musick                NA 198    
#>  6 4697867  Molly      Miller       Molly Miller                NA 2253   
#>  7 11227    Becky      Burke        Becky Burke                 NA 2084   
#>  8 19450    Shanele    Stires       Shanele Stires              NA 13     
#>  9 5153240  Aaron      Kallhoff     Aaron Kallhoff              NA 16     
#> 10 3063037  Stacie     Terry-Hutson Stacie Terry-Hutson          2 21     
#> # ℹ 365 more rows
# }
```
