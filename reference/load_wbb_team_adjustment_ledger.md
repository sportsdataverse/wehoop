# **Load women's college basketball game-by-game opponent adjustments**

Loads the `wbb_team_adjustment_ledger` release: how each game adds up to
a team's season rating in
[`load_wbb_ratings()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md).
One row per team per game, with the game's efficiency, the opponent's
season rating, the home edge and the game's own opponent-adjusted
offense, defense and margin (`game_adj_em`). A team's `adj_em` is the
mean of its `game_adj_em`.

Two columns answer different questions. `contribution_em` is the game's
share of `adj_em` (a team's shares add up to it). `loo_influence` is how
far the game moved `adj_em`: the rating minus what it would be without
that game.

The season ratings here (`adj_o`, `adj_d`, `adj_em`) leave out the
preseason prior, like the same columns of
[`load_wbb_ratings()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md).
The two agree to about 0.001, except in 2021, when few games linked some
conferences to the rest and they differ by up to 0.25. In the current
season they can also differ when one file was rebuilt after the other. A
team with no schedule link to the other teams is left out of its season.
Ids are integer: `game_id` and `team_id` join
[`load_wbb_team_box()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md).
[`load_wbb_ratings()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md)
has `team_id` as character.

The files are Parquet, so this function needs the `arrow` package.

## Usage

``` r
load_wbb_team_adjustment_ledger(
  seasons = most_recent_wbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `wbb_team_adjustment_ledger` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wbb_team_adjustment_ledger>,
published by <https://github.com/sportsdataverse/wehoop-wbb-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 2017 (2016-17): before it ESPN has a team
  box score for at most a third of the games. Pass `seasons = TRUE` for
  every published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

Returns a `wehoop_data` tibble with one row per team per game. When both
`dbConnection` and `tablename` are supplied, the rows are appended to
that table and `NULL` is returned instead.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, as the year it ends in (2025 = 2024-25). |
| game_id | integer | ESPN game id. |
| date | Date | Calendar day the game was played (ESPN's `game_date`). |
| team_id | integer | ESPN id of the team this row describes. |
| opp_team_id | integer | ESPN id of its opponent. |
| is_home | logical | `TRUE` when the team is the home side. |
| neutral_site | logical | `TRUE` for a neutral-site game (no home edge). |
| poss | numeric | Possessions in the game (box-score estimate averaged over both teams). |
| off_eff | numeric | Points scored per 100 possessions in the game. |
| def_eff | numeric | Points allowed per 100 possessions in the game. |
| league_avg | numeric | The season's mean `off_eff` over every game row, the ratings' baseline. |
| home_term | numeric | Home edge on the net rating for this row: positive at home, the same amount negative away, 0 at a neutral site. Half of it goes to the offense term and half to the defense term. |
| opp_adj_o | numeric | The opponent's season adjusted offensive efficiency (`adj_o`). |
| opp_adj_d | numeric | The opponent's season adjusted defensive efficiency (`adj_d`). |
| opp_adj_em | numeric | The opponent's season adjusted efficiency margin (`adj_em`). |
| game_adj_o | numeric | The game's adjusted offense: off_eff - (opp_adj_d - league_avg) - home_term / 2. The team's `adj_o` is the mean of these over its games. |
| game_adj_d | numeric | The game's adjusted defense: def_eff - (opp_adj_o - league_avg) + home_term / 2. The team's `adj_d` is the mean of these over its games. |
| game_adj_em | numeric | The game's adjusted margin: game_adj_o - game_adj_d, the same as (off_eff - def_eff) + opp_adj_em - home_term. |
| games | integer | The team's rated games in the season. |
| weight | numeric | The game's weight in the team's season rating: 1 / games. |
| contribution_o | numeric | game_adj_o \* weight: the game's share of `adj_o`. A team's shares add up to it. |
| contribution_d | numeric | game_adj_d \* weight: the game's share of `adj_d`. A team's shares add up to it. |
| contribution_em | numeric | game_adj_em \* weight: the game's share of `adj_em`. A team's shares add up to it. How far the game moved the rating is `loo_influence`. |
| adj_o | numeric | The team's season adjusted offensive efficiency, without the preseason prior. |
| adj_d | numeric | The team's season adjusted defensive efficiency, without the preseason prior (lower is better). |
| adj_em | numeric | adj_o - adj_d: the team's season adjusted efficiency margin. |
| loo_influence | numeric | How far the game moved the team's `adj_em`: `adj_em` minus what it would be if the game had not been played. `NA` for a team whose only game it is. |
| team | character | The team's display name. |
| opponent | character | The opponent's display name. |

## See also

Other Model Dataset loader functions:
[`load_wbb_adjusted_breakdowns()`](https://wehoop.sportsdataverse.org/reference/load_wbb_adjusted_breakdowns.md),
[`load_wnba_current_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_current_impact.md),
[`load_wnba_player_impact()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md),
[`load_wnba_playtype_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_playtype_impact.md),
[`load_wnba_shot_value_players()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_players.md),
[`load_wnba_shot_value_teams()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_teams.md),
[`load_wnba_team_power_index()`](https://wehoop.sportsdataverse.org/reference/load_wnba_team_power_index.md)

## Examples

``` r
# \donttest{
  try(load_wbb_team_adjustment_ledger(seasons = most_recent_wbb_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 5,312 × 29
#>    season   game_id date       team_id opp_team_id is_home neutral_site  poss
#>     <int>     <int> <date>       <int>       <int> <lgl>   <lgl>        <dbl>
#>  1   2027 401906081 2026-11-21       1          97 TRUE    FALSE         71.0
#>  2   2027 401929636 2026-11-22       1        2130 TRUE    FALSE         82.5
#>  3   2027 401913900 2026-11-09  100277        2697 FALSE   FALSE         75.6
#>  4   2027 401928015 2026-11-14     101        2565 FALSE   FALSE         74.9
#>  5   2027 401906031 2026-11-02     103         107 TRUE    FALSE         72.8
#>  6   2027 401906032 2026-11-05     103         108 FALSE   FALSE         68.3
#>  7   2027 401906033 2026-11-11     103        2349 TRUE    FALSE         74.6
#>  8   2027 401906034 2026-11-14     103        2507 TRUE    FALSE         69.4
#>  9   2027 401906035 2026-11-17     103        2771 TRUE    FALSE         68.8
#> 10   2027 401906036 2026-11-20     103         113 TRUE    FALSE         81.5
#> # ℹ 5,302 more rows
#> # ℹ 21 more variables: off_eff <dbl>, def_eff <dbl>, league_avg <dbl>,
#> #   home_term <dbl>, opp_adj_o <dbl>, opp_adj_d <dbl>, opp_adj_em <dbl>,
#> #   game_adj_o <dbl>, game_adj_d <dbl>, game_adj_em <dbl>, games <int>,
#> #   weight <dbl>, contribution_o <dbl>, contribution_d <dbl>,
#> #   contribution_em <dbl>, adj_o <dbl>, adj_d <dbl>, adj_em <dbl>,
#> #   loo_influence <dbl>, team <chr>, opponent <chr>
# }
```
