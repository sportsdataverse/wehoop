# **Load opponent-adjusted women's college basketball shooting and rebounding rates**

Loads the `wbb_adjusted_breakdowns` release: five rates of every women's
Division I team, adjusted for the opponents it played. They are
effective field-goal percentage (`efg_off`) and effective field-goal
percentage allowed (`efg_def`), offensive rebound percentage (`orb_off`)
and offensive rebound percentage allowed (`orb_def`), and the share of
opponents' shots that were threes (`three_share_def`). One row per team
per season.

Each rate has five columns: `_raw` (before any adjustment), `_adj`
(adjusted), `_shrunk` (adjusted, then pulled toward the average team
according to the number of games), `_n` (games) and `_rank`. Compare
teams on `_shrunk`, which `_rank` ranks.

The rates describe a finished season. They are not a forecast. A team
needs ten rated games, and the season in progress has no file.

## Usage

``` r
load_wbb_adjusted_breakdowns(
  seasons = most_recent_wbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `wbb_adjusted_breakdowns` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wbb_adjusted_breakdowns>,
published by <https://github.com/sportsdataverse/sportsdataverse-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 2017 (2016-17), because ESPN has a team
  box score for a third or fewer of the games before that. Pass
  `seasons = TRUE` for every published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

Returns a `wehoop_data` tibble with one row per team per season. With
both `dbConnection` and `tablename`, it writes the table to the database
and returns `NULL`.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, named by the year it ends (2026 = 2025-26). |
| team_id | integer | The team's ESPN id, a whole number (150 is Duke). |
| team | character | ESPN display name (NA where the schedule has none). |
| efg_off_raw | numeric | Mean effective field-goal percentage per game, in percent, before any adjustment. |
| efg_off_adj | numeric | Opponent-adjusted effective field-goal percentage, in percent: the mean of its games, each less how far the opponent's level is from the season average and less the effect of playing at home or away. |
| efg_off_shrunk | numeric | The display value: efg_off_adj pulled toward the season's mean team by games / (games + k), with k fixed. |
| efg_off_n | integer | Rated games behind the efg_off columns. |
| efg_off_rank | integer | Rank on efg_off_shrunk within the season, highest first. |
| efg_def_raw | numeric | Mean effective field-goal percentage allowed per game, in percent, before any adjustment. |
| efg_def_adj | numeric | Opponent-adjusted effective field-goal percentage allowed, in percent: the mean of its games, each less how far the opponent's level is from the season average and less the effect of playing at home or away. |
| efg_def_shrunk | numeric | The display value: efg_def_adj pulled toward the season's mean team by games / (games + k), with k fixed. |
| efg_def_n | integer | Rated games behind the efg_def columns. |
| efg_def_rank | integer | Rank on efg_def_shrunk within the season, lowest first. |
| orb_off_raw | numeric | Mean offensive rebound percentage per game, in percent, before any adjustment. |
| orb_off_adj | numeric | Opponent-adjusted offensive rebound percentage, in percent: the mean of its games, each less how far the opponent's level is from the season average and less the effect of playing at home or away. |
| orb_off_shrunk | numeric | The display value: orb_off_adj pulled toward the season's mean team by games / (games + k), with k fixed. |
| orb_off_n | integer | Rated games behind the orb_off columns. |
| orb_off_rank | integer | Rank on orb_off_shrunk within the season, highest first. |
| orb_def_raw | numeric | Mean offensive rebound percentage allowed per game, in percent, before any adjustment. |
| orb_def_adj | numeric | Opponent-adjusted offensive rebound percentage allowed, in percent: the mean of its games, each less how far the opponent's level is from the season average and less the effect of playing at home or away. |
| orb_def_shrunk | numeric | The display value: orb_def_adj pulled toward the season's mean team by games / (games + k), with k fixed. |
| orb_def_n | integer | Rated games behind the orb_def columns. |
| orb_def_rank | integer | Rank on orb_def_shrunk within the season, lowest first. |
| three_share_def_raw | numeric | Mean three-point share of the field-goal attempts allowed per game, in percent, before any adjustment. |
| three_share_def_adj | numeric | Opponent-adjusted three-point share of the field-goal attempts allowed, in percent: the mean of its games, each less how far the opponent's level is from the season average and less the effect of playing at home or away. |
| three_share_def_shrunk | numeric | The display value: three_share_def_adj pulled toward the season's mean team by games / (games + k), with k fixed. |
| three_share_def_n | integer | Rated games behind the three_share_def columns. |
| three_share_def_rank | integer | Rank on three_share_def_shrunk within the season, lowest first. |

## See also

[`load_wbb_ratings()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md)
for each team's overall offense and defense.

Other Model Dataset loader functions:
[`load_wbb_team_adjustment_ledger()`](https://wehoop.sportsdataverse.org/reference/load_wbb_team_adjustment_ledger.md),
[`load_wnba_current_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_current_impact.md),
[`load_wnba_player_impact()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md),
[`load_wnba_playtype_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_playtype_impact.md),
[`load_wnba_shot_value_players()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_players.md),
[`load_wnba_shot_value_teams()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_teams.md),
[`load_wnba_team_power_index()`](https://wehoop.sportsdataverse.org/reference/load_wnba_team_power_index.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_wbb_adjusted_breakdowns(seasons = 2026))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 363 × 28
#>    season team_id team          efg_off_raw efg_off_adj efg_off_shrunk efg_off_n
#>     <int>   <int> <chr>               <dbl>       <dbl>          <dbl>     <int>
#>  1   2026       2 Auburn Tigers        42.7        45.1           45.1        32
#>  2   2026       5 UAB Blazers          51.1        50.7           50.2        29
#>  3   2026       6 South Alabam…        46.7        45.8           45.8        36
#>  4   2026       8 Arkansas Raz…        44.2        46.1           46.0        32
#>  5   2026       9 Arizona Stat…        46.5        48.5           48.3        35
#>  6   2026      12 Arizona Wild…        48.0        49.4           49.1        30
#>  7   2026      13 Cal Poly Mus…        41.0        42.0           42.4        28
#>  8   2026      16 Sacramento S…        45.1        44.7           44.8        31
#>  9   2026      21 San Diego St…        51.3        51.7           51.2        32
#> 10   2026      23 San José Sta…        39.3        40.4           40.8        31
#> # ℹ 353 more rows
#> # ℹ 21 more variables: efg_off_rank <int>, efg_def_raw <dbl>,
#> #   efg_def_adj <dbl>, efg_def_shrunk <dbl>, efg_def_n <int>,
#> #   efg_def_rank <int>, orb_off_raw <dbl>, orb_off_adj <dbl>,
#> #   orb_off_shrunk <dbl>, orb_off_n <int>, orb_off_rank <int>,
#> #   orb_def_raw <dbl>, orb_def_adj <dbl>, orb_def_shrunk <dbl>,
#> #   orb_def_n <int>, orb_def_rank <int>, three_share_def_raw <dbl>, …
# }
```
