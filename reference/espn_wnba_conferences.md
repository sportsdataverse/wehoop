# **Get ESPN WNBA Conferences**

**Get ESPN WNBA Conferences**

**Get ESPN WNBA Conferences**

## Usage

``` r
espn_wnba_conferences()
```

## Value

A `wehoop_data` tibble with one row per conference:

Columns as documented in the shared
[espn_basketball_conferences_schema](https://wehoop.sportsdataverse.org/reference/espn_basketball_conferences_schema.md)
table. `conference_logo` is always `NA`: ESPN gives none for the WNBA.
`parent_group_id` is the group both conferences belong to (the league).

## See also

[family_espn_wnba](https://wehoop.sportsdataverse.org/reference/family_espn_wnba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(espn_wnba_conferences())
#> ── ESPN WNBA Conferences Information from ESPN.com ───────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-25 10:27:38 UTC
#> # A tibble: 2 × 7
#>   group_id conference_short_name conference_uid conference_name  conference_logo
#>      <int> <chr>                 <chr>          <chr>            <chr>          
#> 1        1 E                     s:40~l:59~g:1  Eastern Confere… NA             
#> 2        2 W                     s:40~l:59~g:2  Western Confere… NA             
#> # ℹ 2 more variables: parent_group_id <int>, conference_id <int>
# }
```
