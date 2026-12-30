# **Get ESPN WNBA Seasons**

**Get ESPN WNBA Seasons**

**Get ESPN WNBA Seasons**

## Usage

``` r
espn_wnba_seasons(...)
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
| start_date | character | Start of the season, a time in UTC such as `2025-04-14T07:00Z`. |
| end_date | character | End of the season, a time in UTC such as `2025-10-20T06:59Z`. |
| display_name | character | Name of the season, such as `2025`. |
| season_type_count | integer | Number of parts the season has, such as preseason and regular season. |

## Details

ESPN lists only links, so each season is a request of its own, ten at a
time.

## See also

[family_espn_wnba](https://wehoop.sportsdataverse.org/reference/family_espn_wnba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wnba_seasons()
#> ── ESPN WNBA Seasons from ESPN.com ───────────────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-30 06:52:25 UTC
#> # A tibble: 31 × 5
#>    season start_date        end_date          display_name season_type_count
#>     <int> <chr>             <chr>             <chr>                    <int>
#>  1   2027 2027-04-12T07:00Z 2027-12-01T07:59Z 2027                         4
#>  2   2026 2026-04-03T07:00Z 2026-11-05T07:59Z 2026                         4
#>  3   2025 2025-04-14T07:00Z 2025-10-20T06:59Z 2025                         4
#>  4   2024 2024-04-15T07:00Z 2024-10-21T06:59Z 2024                         4
#>  5   2023 2023-04-21T07:00Z 2023-11-02T06:59Z 2023                         4
#>  6   2022 2022-04-22T07:00Z 2022-10-19T06:59Z 2022                         4
#>  7   2021 2021-05-01T07:00Z 2021-10-20T06:59Z 2021                         4
#>  8   2020 2020-05-04T07:00Z 2020-11-02T07:59Z 2020                         4
#>  9   2019 2019-05-03T07:00Z 2019-11-01T06:59Z 2019                         4
#> 10   2018 2018-03-25T07:00Z 2018-09-18T06:59Z 2018                         4
#> # ℹ 21 more rows
# }
```
