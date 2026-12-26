# **Get ESPN Women's College Basketball Athlete Awards**

**Get ESPN Women's College Basketball Athlete Awards**

**Get ESPN Women's College Basketball Athlete Awards**

## Usage

``` r
espn_wbb_player_awards(athlete_id, ...)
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

[family_espn_wbb](https://wehoop.sportsdataverse.org/reference/family_espn_wbb.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wbb_player_awards(athlete_id = "4433404")
#> ── ESPN WOMENS-COLLEGE-BASKETBALL Athlete Awards from ESPN.com ─────────────────
#> ℹ Data updated: 2026-12-26 00:35:43 UTC
#> # A tibble: 2 × 7
#>   season award_id name                     description date  type  ref_url      
#>   <chr>  <chr>    <chr>                    <chr>       <chr> <chr> <chr>        
#> 1 2024   362      1st Team AP All-American NA          NA    NA    http://sport…
#> 2 2024   367      Lisa Leslie Award        Best center NA    NA    http://sport…
# }
```
