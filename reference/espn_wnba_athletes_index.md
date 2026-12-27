# **Get ESPN WNBA Athletes Index**

**Get ESPN WNBA Athletes Index**

**Get ESPN WNBA Athletes Index**

## Usage

``` r
espn_wnba_athletes_index(
  season = most_recent_wnba_season(),
  active = TRUE,
  limit = 5000L,
  ...
)
```

## Arguments

- season:

  Season year (numeric, e.g. 2025). Defaults to the most recent WNBA
  season. ESPN answers every season with today's players.

- active:

  Not used: ESPN's list has no such filter. Filter the result by its
  `status` column.

- limit:

  integer. Maximum number of rows to return. Default 5000. Pass a small
  value (e.g. `limit = 50`) in tests to keep execution fast.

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
time. All of them take a few seconds.

`team_id`, `jersey` and `status` are ESPN's latest, not those of
`season`. For the team a player had in a season use
[`load_wnba_player_box()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md).

## See also

[family_espn_wnba](https://wehoop.sportsdataverse.org/reference/family_espn_wnba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wnba_athletes_index(season = 2025, limit = 50)
#> Fetching 50 athletes for wnba (season=2025)...
#> ── ESPN WNBA Athletes Index from ESPN.com ────────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-27 03:38:02 UTC
#> # A tibble: 50 × 9
#>    athlete_id full_name    jersey position team_id headshot status link  ref_url
#>    <chr>      <chr>        <chr>  <chr>    <chr>   <chr>    <chr>  <chr> <chr>  
#>  1 924        Alysha Clark 7      F        16      https:/… active http… http:/…
#>  2 2529047    Odyssey Sims 1      G        6       https:/… active http… http:/…
#>  3 3904577    Arike Ogunb… 24     G        3       https:/… active http… http:/…
#>  4 3906949    Jessica She… 32     F        8       https:/… active http… http:/…
#>  5 3913881    Alanna Smith 8      F        8       https:/… active http… http:/…
#>  6 3920741    Kitija Laksa 33     G        11      https:/… active http… http:/…
#>  7 4336633    Li Yueru     28     C        14      https:/… active http… http:/…
#>  8 4398965    Christyn Wi… 31     G        3       https:/… active http… http:/…
#>  9 4399415    Maddy Siegr… 20     F        3       https:/… active http… http:/…
#> 10 4433410    Deja Kelly   2      G        3       https:/… active http… http:/…
#> # ℹ 40 more rows
# }
```
