# **Get ESPN Women's College Basketball Venues**

**Get ESPN Women's College Basketball Venues**

**Get ESPN Women's College Basketball Venues**

## Usage

``` r
espn_wbb_venues(...)
```

## Arguments

- ...:

  Additional arguments; currently unused but retained for forward
  compatibility. Proxy configuration should use
  `options(wehoop.proxy = ...)` – see
  [`?wehoop`](https://wehoop.sportsdataverse.org/reference/wehoop-package.md)
  for details.

## Value

A single `wehoop_data` tibble with one row per venue.

Columns as documented in the shared
[espn_basketball_venues_schema](https://wehoop.sportsdataverse.org/reference/espn_basketball_venues_schema.md)
table.

## Details

ESPN lists only links, so each venue is a request of its own, ten at a
time. The whole list takes a few seconds.

## See also

[family_espn_wbb](https://wehoop.sportsdataverse.org/reference/family_espn_wbb.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
espn_wbb_venues()
#> ── ESPN WOMENS-COLLEGE-BASKETBALL Venues from ESPN.com ───────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-30 07:22:42 UTC
#> # A tibble: 981 × 9
#>    venue_id name      full_name address_city address_state capacity indoor grass
#>    <chr>    <chr>     <chr>     <chr>        <chr>            <int> <lgl>  <lgl>
#>  1 14       Harold A… Harold A… Orono        ME                  NA TRUE   FALSE
#>  2 20       MVP Arena MVP Arena Albany       NY                  NA TRUE   FALSE
#>  3 26       Norfolk … Norfolk … Norfolk      VA                  NA TRUE   FALSE
#>  4 45       Richmond… Richmond… Richmond     VA                  NA TRUE   FALSE
#>  5 64       PeoplesB… PeoplesB… Hartford     CT                  NA TRUE   FALSE
#>  6 112      Blue Cro… Blue Cro… Rochester    NY                  NA FALSE  FALSE
#>  7 117      Mullins … Mullins … Amherst      MA                  NA TRUE   FALSE
#>  8 135      Conte Fo… Conte Fo… Chestnut Hi… MA                  NA TRUE   FALSE
#>  9 137      Hart Cen… Hart Cen… Worcester    MA                  NA TRUE   FALSE
#> 10 138      DCU Cent… DCU Cent… Worcester    MA                  NA TRUE   FALSE
#> # ℹ 971 more rows
#> # ℹ 1 more variable: images_url <chr>
```
