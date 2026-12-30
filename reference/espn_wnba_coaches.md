# **Get ESPN WNBA Coaches**

**Get ESPN WNBA Coaches**

**Get ESPN WNBA Coaches**

## Usage

``` r
espn_wnba_coaches(season = most_recent_wnba_season(), ...)
```

## Arguments

- season:

  Season year (numeric, e.g. 2025). Defaults to the most recent WNBA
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

[family_espn_wnba](https://wehoop.sportsdataverse.org/reference/family_espn_wnba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wnba_coaches(season = 2025)
#> ── ESPN WNBA Coaches from ESPN.com ───────────────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-30 22:50:19 UTC
#> # A tibble: 12 × 6
#>    coach_id first_name last_name  full_name        experience team_id
#>    <chr>    <chr>      <chr>      <chr>                 <int> <chr>  
#>  1 52063    Jose       Fernandez  Jose Fernandez           NA NA     
#>  2 2354148  Cheryl     Reeve      Cheryl Reeve             NA 8      
#>  3 3026461  James      Wade       James Wade               NA NA     
#>  4 2613450  Nate       Tibbetts   Nate Tibbetts            NA 11     
#>  5 4691993  Sonia      Raman      Sonia Raman              NA 9      
#>  6 52061    Sydney     Johnson    Sydney Johnson           NA 16     
#>  7 14       Becky      Hammon     Becky Hammon             NA 17     
#>  8 5258295  Rachid     Meziane    Rachid Meziane            1 18     
#>  9 2233263  Tyler      Marsh      Tyler Marsh              NA 19     
#> 10 2497107  Karl       Smesko     Karl Smesko              NA 20     
#> 11 5280979  Bruno      Guidorizzi Bruno Guidorizzi         NA NA     
#> 12 2064590  Natalie    Nakase     Natalie Nakase           NA 129689 
# }
```
