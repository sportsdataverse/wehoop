# **Load every stint of every WNBA player**

Loads the `wnba_game_stints` release: one row per stint, a stretch of
one period with the player on the floor. It has the clock at both ends,
the points and possessions of each side, and the player's own box score
in the stint. A player who stays on through a period break starts a new
stint.

## Usage

``` r
load_wnba_game_stints(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `wnba_game_stints` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_game_stints>,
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

Returns a `wehoop_data` tibble with one row per player, game and stint.
With both `dbConnection` and `tablename`, it writes the table to the
database and returns `NULL`.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, the calendar year. |
| game_id | character | stats.wnba.com game id (e.g. 1022500101). |
| team_id | integer | stats.wnba.com team id. |
| opp_team_id | integer | The opponent's team id. |
| player_id | integer | stats.wnba.com player (person) id. |
| stint_number | integer | The stint's place among the player's stints in the game, from 1 in game order. A stint is a run of consecutive actions of one period with them on the floor. |
| period | integer | Period of the stint (a stint never spans a period end). |
| clock_in | numeric | Period clock (seconds left) when the stint began: the clock at the action before their first. |
| clock_out | numeric | Period clock (seconds left) when the stint ended: the clock at their last action. |
| seconds | numeric | Game-clock seconds of the stint: the clock that ran into each of its actions. |
| minutes | numeric | Game-clock minutes of the stint (seconds / 60). |
| poss | integer | Offensive possessions that started during the stint (each counted on the lineup at the action that starts it). |
| opp_poss | integer | Defensive possessions that started during the stint, counted as poss is. |
| pts | integer | The team's points during the stint, each scoring action credited to the lineup at that action (a free throw to the lineup at the last foul). |
| opp_pts | integer | The opponent's points during the stint, credited as pts is. |
| plus_minus | integer | The stint's +/-: pts - opp_pts. |
| points | integer | Points the player scored: 2 or 3 per made field goal and 1 per made free throw, their own, on the stint's actions. |
| fgm | integer | Field goals made, their own, on the stint's actions. |
| fga | integer | Field goals attempted, their own, on the stint's actions. |
| fg3m | integer | Three-pointers made, their own, on the stint's actions. |
| fg3a | integer | Three-pointers attempted, their own, on the stint's actions. |
| ftm | integer | Free throws made, their own, on the stint's actions. |
| fta | integer | Free throws attempted, their own, on the stint's actions. |
| oreb | integer | Offensive rebounds (a team rebound is no player's), their own, on the stint's actions. |
| dreb | integer | Defensive rebounds (a team rebound is no player's), their own, on the stint's actions. |
| reb | integer | Total rebounds in the stint: oreb + dreb. |
| ast | integer | Assists: made field goals the play-by-play credits them as the passer on, their own, on the stint's actions. |
| stl | integer | Steals, their own, on the stint's actions. |
| blk | integer | Blocked shots, their own, on the stint's actions. |
| tov | integer | Turnovers (a team turnover is no player's), their own, on the stint's actions. |
| pf | integer | Personal fouls (technicals are not counted), their own, on the stint's actions. |

## See also

Other WNBA loader functions:
[`load_wnba_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wnba_coaches.md),
[`load_wnba_game_on_off()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_on_off.md),
[`load_wnba_game_player_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_player_splits.md),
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
  try(load_wnba_game_stints(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 31,057 × 31
#>    season game_id     team_id opp_team_id player_id stint_number period clock_in
#>     <int> <chr>         <int>       <int>     <int>        <int>  <int>    <dbl>
#>  1   2026 1022600001   1.61e9  1611661323    203822            1      1    332  
#>  2   2026 1022600001   1.61e9  1611661323    203822            2      2    334  
#>  3   2026 1022600001   1.61e9  1611661323    203822            3      2     11.6
#>  4   2026 1022600001   1.61e9  1611661323    203822            4      3    361  
#>  5   2026 1022600001   1.61e9  1611661323    203822            5      4    404  
#>  6   2026 1022600001   1.61e9  1611661323    204335            1      1    600  
#>  7   2026 1022600001   1.61e9  1611661323    204335            2      2    600  
#>  8   2026 1022600001   1.61e9  1611661323    204335            3      2    137  
#>  9   2026 1022600001   1.61e9  1611661323    204335            4      3    600  
#> 10   2026 1022600001   1.61e9  1611661323    204335            5      3    199  
#> # ℹ 31,047 more rows
#> # ℹ 23 more variables: clock_out <dbl>, seconds <dbl>, minutes <dbl>,
#> #   poss <int>, opp_poss <int>, pts <int>, opp_pts <int>, plus_minus <int>,
#> #   points <int>, fgm <int>, fga <int>, fg3m <int>, fg3a <int>, ftm <int>,
#> #   fta <int>, oreb <int>, dreb <int>, reb <int>, ast <int>, stl <int>,
#> #   blk <int>, tov <int>, pf <int>
# }
```
