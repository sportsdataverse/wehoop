# **Load each WNBA player's on-off results by game**

Loads the `wnba_game_on_off` release: one row per player and game, with
the team's points, possessions and ratings while the player was on the
floor, while they were off it, and the difference. Every rating has its
sample size in a `_n` column. One game is a small sample: to rate a
season, add up the points and possessions and divide once.

## Usage

``` r
load_wnba_game_on_off(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `wnba_game_on_off` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_game_on_off>,
built by <https://github.com/sportsdataverse/wehoop-wnba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's calendar year. Published
  coverage starts at 1997. Pass `seasons = TRUE` for every published
  season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

Returns a `wehoop_data` tibble with one row per player and game. With
both `dbConnection` and `tablename`, it writes the table to the database
and returns `NULL`.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, the calendar year. |
| game_id | character | stats.wnba.com game id (e.g. 1022500101). |
| team_id | integer | stats.wnba.com team id. |
| opp_team_id | integer | The opponent's team id. |
| player_id | integer | stats.wnba.com player (person) id. |
| minutes_on | numeric | Game-clock minutes of the team's game with the player on the floor. |
| poss_on | integer | The team's offensive possessions with the player on the floor (a possession belongs to the five on the floor when it starts). |
| opp_poss_on | integer | The team's defensive possessions with the player on the floor. |
| pts_on | integer | The team's points with the player on the floor, each scoring action credited to the lineup at that action (a free throw to the lineup at the last foul). |
| opp_pts_on | integer | The opponent's points with the player on the floor, credited as pts_on is. |
| plus_minus_on | integer | pts_on - opp_pts_on. |
| off_rtg_on | numeric | Offensive rating with the player on the floor: pts_on per 100 poss_on; NA with no possessions. |
| def_rtg_on | numeric | Defensive rating with the player on the floor: opp_pts_on per 100 opp_poss_on; NA with no possessions. |
| net_rtg_on | numeric | Net rating with the player on the floor: off_rtg_on - def_rtg_on; NA when either is NA. |
| minutes_off | numeric | Game-clock minutes of the team's game with the player off the floor (the rest of the team's game). |
| poss_off | integer | The team's offensive possessions with the player off the floor (the rest of the team's game) (a possession belongs to the five on the floor when it starts). |
| opp_poss_off | integer | The team's defensive possessions with the player off the floor (the rest of the team's game). |
| pts_off | integer | The team's points with the player off the floor (the rest of the team's game), each scoring action credited to the lineup at that action (a free throw to the lineup at the last foul). |
| opp_pts_off | integer | The opponent's points with the player off the floor (the rest of the team's game), credited as pts_off is. |
| plus_minus_off | integer | pts_off - opp_pts_off. |
| off_rtg_off | numeric | Offensive rating with the player off the floor (the rest of the team's game): pts_off per 100 poss_off; NA with no possessions. |
| def_rtg_off | numeric | Defensive rating with the player off the floor (the rest of the team's game): opp_pts_off per 100 opp_poss_off; NA with no possessions. |
| net_rtg_off | numeric | Net rating with the player off the floor (the rest of the team's game): off_rtg_off - def_rtg_off; NA when either is NA. |
| off_rtg_diff | numeric | On-off offensive rating: off_rtg_on - off_rtg_off; NA when either is NA. |
| def_rtg_diff | numeric | On-off defensive rating: def_rtg_on - def_rtg_off; NA when either is NA. |
| net_rtg_diff | numeric | On-off net rating: net_rtg_on - net_rtg_off; NA when either is NA. |
| off_rtg_on_n | integer | Sample size of off_rtg_on: poss_on. |
| def_rtg_on_n | integer | Sample size of def_rtg_on: opp_poss_on. |
| net_rtg_on_n | integer | Sample size of net_rtg_on: poss_on + opp_poss_on. |
| off_rtg_off_n | integer | Sample size of off_rtg_off: poss_off. |
| def_rtg_off_n | integer | Sample size of def_rtg_off: opp_poss_off. |
| net_rtg_off_n | integer | Sample size of net_rtg_off: poss_off + opp_poss_off. |
| off_rtg_diff_n | integer | Sample size of off_rtg_diff: the smaller of off_rtg_on_n and off_rtg_off_n. |
| def_rtg_diff_n | integer | Sample size of def_rtg_diff: the smaller of def_rtg_on_n and def_rtg_off_n. |
| net_rtg_diff_n | integer | Sample size of net_rtg_diff: the smaller of net_rtg_on_n and net_rtg_off_n. |

## See also

Other WNBA loader functions:
[`load_wnba_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wnba_coaches.md),
[`load_wnba_game_player_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_player_splits.md),
[`load_wnba_game_stints()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_stints.md),
[`load_wnba_game_team_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_team_splits.md),
[`load_wnba_game_units()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_units.md),
[`load_wnba_injuries()`](https://wehoop.sportsdataverse.org/reference/load_wnba_injuries.md),
[`load_wnba_official_seasons()`](https://wehoop.sportsdataverse.org/reference/load_wnba_official_seasons.md),
[`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md),
[`load_wnba_percentiles()`](https://wehoop.sportsdataverse.org/reference/load_wnba_percentiles.md),
[`load_wnba_shot_lineups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_lineups.md)

## Examples

``` r
# \donttest{
  try(load_wnba_game_on_off(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 7,023 × 35
#>    season game_id   team_id opp_team_id player_id minutes_on poss_on opp_poss_on
#>     <int> <chr>       <int>       <int>     <int>      <dbl>   <int>       <int>
#>  1   2026 10226000…  1.61e9  1611661323    203822      21.8       46          49
#>  2   2026 10226000…  1.61e9  1611661323    204335      28.5       62          61
#>  3   2026 10226000…  1.61e9  1611661323   1627668      28.4       63          63
#>  4   2026 10226000…  1.61e9  1611661323   1627673      25.0       57          57
#>  5   2026 10226000…  1.61e9  1611661323   1629546      28         63          61
#>  6   2026 10226000…  1.61e9  1611661323   1629566      21.5       44          46
#>  7   2026 10226000…  1.61e9  1611661323   1631136      19.7       42          42
#>  8   2026 10226000…  1.61e9  1611661323   1642210      22.0       48          51
#>  9   2026 10226000…  1.61e9  1611661323   1642826       5.17      10          10
#> 10   2026 10226000…  1.61e9  1611661313    203398      27.2       62          62
#> # ℹ 7,013 more rows
#> # ℹ 27 more variables: pts_on <int>, opp_pts_on <int>, plus_minus_on <int>,
#> #   off_rtg_on <dbl>, def_rtg_on <dbl>, net_rtg_on <dbl>, minutes_off <dbl>,
#> #   poss_off <int>, opp_poss_off <int>, pts_off <int>, opp_pts_off <int>,
#> #   plus_minus_off <int>, off_rtg_off <dbl>, def_rtg_off <dbl>,
#> #   net_rtg_off <dbl>, off_rtg_diff <dbl>, def_rtg_diff <dbl>,
#> #   net_rtg_diff <dbl>, off_rtg_on_n <int>, def_rtg_on_n <int>, …
# }
```
