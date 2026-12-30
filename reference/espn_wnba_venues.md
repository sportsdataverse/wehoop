# **Get ESPN WNBA Venues**

**Get ESPN WNBA Venues**

**Get ESPN WNBA Venues**

## Usage

``` r
espn_wnba_venues(...)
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

[family_espn_wnba](https://wehoop.sportsdataverse.org/reference/family_espn_wnba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wnba_venues()
#> ── ESPN WNBA Venues from ESPN.com ────────────────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-30 07:23:07 UTC
#> # A tibble: 227 × 9
#>    venue_id name      full_name address_city address_state capacity indoor grass
#>    <chr>    <chr>     <chr>     <chr>        <chr>            <int> <lgl>  <lgl>
#>  1 20       MVP Arena MVP Arena Albany       NY                  NA TRUE   FALSE
#>  2 64       PeoplesB… PeoplesB… Hartford     CT                  NA TRUE   FALSE
#>  3 146      Dunkin D… Dunkin D… Providence   RI                  NA TRUE   FALSE
#>  4 194      John M. … John M. … Davidson     NC                  NA TRUE   FALSE
#>  5 282      Purcell … Purcell … South Bend   IN                  NA TRUE   FALSE
#>  6 317      Value Ci… Value Ci… Columbus     OH                  NA TRUE   FALSE
#>  7 348      Kohl Cen… Kohl Cen… Madison      WI                  NA TRUE   FALSE
#>  8 349      Greensbo… Greensbo… Greensboro   NC                  NA TRUE   FALSE
#>  9 353      CHI Heal… CHI Heal… Omaha        NE                  NA TRUE   FALSE
#> 10 360      Exactech… Exactech… Gainesville  FL                  NA TRUE   FALSE
#> # ℹ 217 more rows
#> # ℹ 1 more variable: images_url <chr>
# }
```
