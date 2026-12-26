# **Get ESPN WNBA Team Injuries**

**Get ESPN WNBA Team Injuries**

**Get ESPN WNBA Team Injuries**

## Usage

``` r
espn_wnba_team_injuries(team_id, ...)
```

## Arguments

- team_id:

  ESPN team identifier (character or numeric; passed as-is). Use
  [`espn_wnba_teams()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_teams.md)
  to look up team IDs. Example: `"17"` (Las Vegas Aces).

- ...:

  Currently unused; reserved for future argument threading.

## Value

Returns a tibble of injury records for the specified WNBA team. Returns
an empty tibble (zero rows) when the team has no reported injuries.

**Injuries**

Columns as documented in the shared
[espn_basketball_team_injuries_injuries_schema](https://wehoop.sportsdataverse.org/reference/espn_basketball_team_injuries_injuries_schema.md)
table.

## See also

[family_espn_wnba](https://wehoop.sportsdataverse.org/reference/family_espn_wnba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wnba_team_injuries(team_id = "17")
#> ── ESPN WNBA Team Injury Information from ESPN.com ───────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-26 16:07:09 UTC
#> # A tibble: 2 × 11
#>   team_id athlete_id athlete_name  position status date   type  side  returns_at
#>   <chr>   <chr>      <chr>         <chr>    <chr>  <chr>  <chr> <chr> <chr>     
#> 1 17      3149391    A'ja Wilson   C        Out    2026-… Not … NA    2027-09-02
#> 2 17      4398776    NaLyssa Smith F        Out    2026-… Leg   Left  2027-05-01
#> # ℹ 2 more variables: short_comment <chr>, long_comment <chr>
# }
```
