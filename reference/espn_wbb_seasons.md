# **Get ESPN Women's College Basketball Seasons**

**Get ESPN Women's College Basketball Seasons**

**Get ESPN Women's College Basketball Seasons**

## Usage

``` r
espn_wbb_seasons(...)
```

## Arguments

- ...:

  Additional arguments; currently unused but retained for forward
  compatibility. Proxy configuration should use
  `options(wehoop.proxy = ...)` – see
  [`?wehoop`](https://wehoop.sportsdataverse.org/reference/wehoop-package.md)
  for details.

## Value

A single `wehoop_data` tibble with one row per season.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, by the year it ends. |
| start_date | character | Start of the season, a time in UTC such as `2024-09-24T07:00Z`. |
| end_date | character | End of the season, a time in UTC such as `2025-06-27T06:59Z`. |
| display_name | character | Name of the season, such as `2024-25`. |
| season_type_count | integer | Number of parts the season has, such as preseason and regular season. |

## Details

ESPN lists only links, so each season is a request of its own, ten at a
time.

## See also

[family_espn_wbb](https://wehoop.sportsdataverse.org/reference/family_espn_wbb.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wbb_seasons()
#> ── ESPN WOMENS-COLLEGE-BASKETBALL Seasons from ESPN.com ──────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-31 13:28:10 UTC
#> # A tibble: 46 × 5
#>    season start_date        end_date          display_name season_type_count
#>     <int> <chr>             <chr>             <chr>                    <int>
#>  1   2027 2026-07-13T07:00Z 2027-04-07T06:59Z 2026-27                      4
#>  2   2026 2025-07-01T07:00Z 2026-04-08T06:59Z 2025-26                      4
#>  3   2025 2024-07-13T07:00Z 2025-04-09T06:59Z 2024-25                      4
#>  4   2024 2023-07-13T07:00Z 2024-04-10T06:59Z 2023-24                      4
#>  5   2023 2022-07-13T07:00Z 2023-04-05T06:59Z 2022-23                      4
#>  6   2022 2021-07-01T07:00Z 2022-04-06T06:59Z 2021-22                      4
#>  7   2021 2020-07-01T07:00Z 2021-04-05T06:59Z 2020-21                      4
#>  8   2020 2019-07-01T07:00Z 2020-04-06T06:59Z 2019-20                      4
#>  9   2019 2018-07-01T07:00Z 2019-04-11T06:59Z 2018-19                      4
#> 10   2018 2017-07-01T07:00Z 2018-04-12T06:59Z 2017-18                      4
#> # ℹ 36 more rows
# }
```
