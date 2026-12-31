# **Get ESPN Women's College Basketball Athletes Index**

**Get ESPN Women's College Basketball Athletes Index**

**Get ESPN Women's College Basketball Athletes Index**

## Usage

``` r
espn_wbb_athletes_index(
  season = most_recent_wbb_season(),
  active = TRUE,
  limit = 25000L,
  ...
)
```

## Arguments

- season:

  Season year (numeric, e.g. 2025). Defaults to the most recent WBB
  season.

- active:

  Not used: ESPN's list has no such filter. Filter the result by its
  `status` column.

- limit:

  integer. Maximum number of rows to return. Default 25000. WBB can
  return 6,000-12,000 athletes per season; increase if needed. Pass a
  small value (e.g. `limit = 50`) in tests to keep execution fast.

- ...:

  Additional arguments; currently unused but retained for forward
  compatibility. Proxy configuration should use
  `options(wehoop.proxy = ...)` – see
  [`?wehoop`](https://wehoop.sportsdataverse.org/reference/wehoop-package.md)
  for details.

## Value

A single `wehoop_data` tibble with one row per athlete.

Columns as documented in the shared
[espn_basketball_athletes_index_schema](https://wehoop.sportsdataverse.org/reference/espn_basketball_athletes_index_schema.md)
table.

## Details

ESPN lists only links, so each athlete is a request of its own, ten at a
time. A full season is 6,000 or more athletes and takes about a minute;
a small `limit` is quick.

`team_id`, `jersey` and `status` are ESPN's latest, not those of
`season`. For the team a player had in a season use
[`load_wbb_player_box()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md).

## See also

[family_espn_wbb](https://wehoop.sportsdataverse.org/reference/family_espn_wbb.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wbb_athletes_index(season = 2025, limit = 50)
#> Fetching 50 athletes for womens-college-basketball (season=2025)...
#> ── ESPN WOMENS-COLLEGE-BASKETBALL Athletes Index from ESPN.com ─────────────────
#> ℹ Data updated: 2026-12-31 13:27:45 UTC
#> # A tibble: 50 × 9
#>    athlete_id full_name    jersey position team_id headshot status link  ref_url
#>    <chr>      <chr>        <chr>  <chr>    <chr>   <chr>    <chr>  <chr> <chr>  
#>  1 8941       Keisha Newe… NA     G        2473    https:/… inact… http… http:/…
#>  2 19319      Molly Goode… NA     G        24      NA       inact… http… http:/…
#>  3 19747      Ukari Figgs  NA     G        2509    NA       inact… http… http:/…
#>  4 19748      Michelle Ma… NA     G        2633    NA       inact… http… http:/…
#>  5 19749      Bridgette G… NA     F        2633    NA       inact… http… http:/…
#>  6 19750      Tonya Edwar… NA     G        2633    NA       inact… http… http:/…
#>  7 2331675    Marie Dowde… 1      G        2698    NA       inact… http… http:/…
#>  8 2331676    Shunice Har… 3      G        2698    NA       inact… http… http:/…
#>  9 2331677    Renate Lopez 5      G        2698    NA       inact… http… http:/…
#> 10 2331678    Dominic Cra… 10     G        2698    NA       inact… http… http:/…
#> # ℹ 40 more rows
# }
```
