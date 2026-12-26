# **Get ESPN WNBA Athlete Awards**

**Get ESPN WNBA Athlete Awards**

**Get ESPN WNBA Athlete Awards**

## Usage

``` r
espn_wnba_player_awards(athlete_id, ...)
```

## Arguments

- athlete_id:

  ESPN athlete identifier (character or numeric).

- ...:

  Additional arguments; currently unused.

## Value

A single tibble with one row per award. An athlete with no awards gives
an empty tibble with the same columns. `name` and `description` take one
more request per distinct award.

Columns as documented in the shared
[espn_basketball_player_awards_schema](https://wehoop.sportsdataverse.org/reference/espn_basketball_player_awards_schema.md)
table.

## See also

[family_espn_wnba](https://wehoop.sportsdataverse.org/reference/family_espn_wnba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wnba_player_awards(athlete_id = "3149391")
#> ── ESPN WNBA Athlete Awards from ESPN.com ────────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-26 04:59:41 UTC
#> # A tibble: 25 × 7
#>    season award_id name                         description  date  type  ref_url
#>    <chr>  <chr>    <chr>                        <chr>        <chr> <chr> <chr>  
#>  1 2026   237      MVP                          WNBA Most V… NA    NA    http:/…
#>  2 2026   243      All-WNBA 1st Team            All-WNBA 1s… NA    NA    http:/…
#>  3 2026   245      All-Defensive 1st Team       WNBA All-De… NA    NA    http:/…
#>  4 2025   237      MVP                          WNBA Most V… NA    NA    http:/…
#>  5 2025   238      Defensive Player of the Year WNBA Defens… NA    NA    http:/…
#>  6 2025   243      All-WNBA 1st Team            All-WNBA 1s… NA    NA    http:/…
#>  7 2025   245      All-Defensive 1st Team       WNBA All-De… NA    NA    http:/…
#>  8 2025   257      Finals MVP                   WNBA Finals… NA    NA    http:/…
#>  9 2024   237      MVP                          WNBA Most V… NA    NA    http:/…
#> 10 2024   243      All-WNBA 1st Team            All-WNBA 1s… NA    NA    http:/…
#> # ℹ 15 more rows
# }
```
