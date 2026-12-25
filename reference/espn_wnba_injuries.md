# **Get ESPN WNBA Injuries**

**Get ESPN WNBA Injuries**

**Get ESPN WNBA Injuries**

## Usage

``` r
espn_wnba_injuries(season = most_recent_wnba_season(), ...)
```

## Arguments

- season:

  Numeric or character season year (e.g. `2025`). ESPN serves today's
  report whatever season is asked for, so the `season` column is that
  report's own season; this value is used only if ESPN names none.
  Defaults to
  [`most_recent_wnba_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wnba_season.md).

- ...:

  Currently unused; reserved for future argument threading.

## Value

Returns a tibble of league-wide WNBA injury records. Returns an empty
tibble (zero rows) when no injuries are reported.

**Injuries**

Columns as documented in the shared
[espn_basketball_injuries_schema](https://wehoop.sportsdataverse.org/reference/espn_basketball_injuries_schema.md)
table.

## See also

[family_espn_wnba](https://wehoop.sportsdataverse.org/reference/family_espn_wnba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wnba_injuries()
#> ── ESPN WNBA Injury Information from ESPN.com ────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-25 10:27:50 UTC
#> # A tibble: 45 × 12
#>    team_id athlete_id athlete_name  position status date  type  side  returns_at
#>    <chr>   <chr>      <chr>         <chr>    <chr>  <chr> <chr> <chr> <chr>     
#>  1 20      5209602    Matilde Villa G        Out    2026… Coac… NA    2027-05-01
#>  2 20      3058895    Brionna Jones F        Out    2026… Leg   Left  2027-05-01
#>  3 19      4066548    DiJonai Carr… G        Out    2026… Foot  Left  2027-05-01
#>  4 19      4433433    Aicha Coulib… G        Out    2026… Knee  Right 2027-05-01
#>  5 19      3142010    Azura Stevens F        Out    2026… Knee  Right 2027-05-01
#>  6 19      2529137    Natasha Cloud G        Out    2026… Knee  Left  2027-05-01
#>  7 19      2491205    Skylar Diggi… G        Out    2026… Knee  Right 2027-05-01
#>  8 19      4433630    Rickea Jacks… F        Out    2026… Knee  Left  2027-05-01
#>  9 3       3913881    Alanna Smith  F        Out    2026… Lowe… Left  2027-05-01
#> 10 3       4433790    Azzi Fudd     G        Out    2026… Knee  Right 2027-05-01
#> # ℹ 35 more rows
#> # ℹ 3 more variables: short_comment <chr>, long_comment <chr>, season <int>
# }
```
