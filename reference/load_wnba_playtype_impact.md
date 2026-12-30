# **Load WNBA matchup defensive RAPM (play-type impact) from the data repo**

Loads the `wnba_playtype_impact` release: one row per defender per
regular season, with a matchup defensive RAPM (`matchup_drapm`) fit on
stats.wnba.com's matchup data, which starts in 2023. Produced by the
sportsdataverse-py WNBA play-type impact model.

## Usage

``` r
load_wnba_playtype_impact(
  seasons = most_recent_wnba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_playtype_impact>

## Arguments

- seasons:

  A vector of 4-digit years associated with given WNBA seasons, or
  `TRUE` for every published season. Published coverage runs 2023
  through
  [`most_recent_wnba_stats_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wnba_stats_season.md),
  with no gaps. (Min: 2023)

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

`load_wnba_playtype_impact()` returns a `wehoop_data` tibble with one
row per defender per season. When both `dbConnection` and `tablename`
are supplied, the rows are appended to that table and `NULL` is returned
instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | WNBA season (calendar year; 2026 = the 2026 season). Regular season; stats.wnba.com matchup data starts in 2023. |
| player_id | integer | WNBA stats person id of the defender. |
| player_name | character | Defender's name as the matchups table gives it. |
| matchup_drapm | numeric | Matchup defensive RAPM: points allowed per 100 matchup possessions vs the average rated defender, from a ridge fit with offense and defense effects. Higher = better defense. Point estimate, no standard error. |
| matchup_poss | numeric | Partial matchup possessions they guarded, summed over the matchup rows the fit used (rows with 25 or more partial possessions). |

## See also

Other Model Dataset loader functions:
[`load_wbb_adjusted_breakdowns()`](https://wehoop.sportsdataverse.org/reference/load_wbb_adjusted_breakdowns.md),
[`load_wbb_team_adjustment_ledger()`](https://wehoop.sportsdataverse.org/reference/load_wbb_team_adjustment_ledger.md),
[`load_wnba_current_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_current_impact.md),
[`load_wnba_player_impact()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md),
[`load_wnba_shot_value_players()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_players.md),
[`load_wnba_shot_value_teams()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_teams.md),
[`load_wnba_team_power_index()`](https://wehoop.sportsdataverse.org/reference/load_wnba_team_power_index.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_wnba_playtype_impact(seasons = most_recent_wnba_stats_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 155 × 5
#>    season player_id player_name          matchup_drapm matchup_poss
#>     <int>     <int> <chr>                        <dbl>        <dbl>
#>  1   2026    201886 DeWanna Bonner              -1.94         505. 
#>  2   2026    202252 Alysha Clark                 0.625         25.3
#>  3   2026    202664 Courtney Vandersloot         0.283         93.8
#>  4   2026    203014 Nneka Ogwumike               2.81         930. 
#>  5   2026    203026 Tiffany Hayes               -0.110         68.9
#>  6   2026    203398 Brittney Griner              4.88         378. 
#>  7   2026    203400 Skylar Diggins               1.42         391. 
#>  8   2026    203822 Rebekah Gardner              1.35          60.2
#>  9   2026    203824 Odyssey Sims                -3.98          84.1
#> 10   2026    203825 Kayla McBride                3.14        1119. 
#> # ℹ 145 more rows
# }
```
