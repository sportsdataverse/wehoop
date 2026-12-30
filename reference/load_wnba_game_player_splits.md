# **Load the WNBA player splits by game**

Loads the `espn_wnba_game_player_splits` release, built from ESPN's
play-by-play: each player's shots by zone, how many were assisted,
second-chance and transition scoring, and rates per 100 possessions in
each WNBA game. A game without plays or without a box score has no row.

## Usage

``` r
load_wnba_game_player_splits(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_wnba_game_player_splits` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_game_player_splits>,
built by
<https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's calendar year. Published
  coverage starts at 2007. Pass `seasons = TRUE` for every published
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

Returns a `wehoop_data` tibble with one row per player per game.

|  |  |  |
|----|----|----|
| col_name | types | description |
| game_id | integer | ESPN game id, the join key to the play-by-play and box-score frames. |
| season | integer | Season, named by the year it ends (the WNBA season is its calendar year). |
| athlete_id | integer | ESPN athlete id, the join key to the player box score. |
| team_id | integer | ESPN team id, the join key to the team box score. |
| minutes | numeric | Minutes from the player box (NA without a box). |
| est_possessions | numeric | Estimated possessions on the floor: the team's counted possessions times the player's share of the team's minutes (minutes / (team minutes / 5)); not an on-court count. |
| points | integer | Points from the player's made shots and free throws on the plays. |
| fga | integer | Field-goal attempts. |
| fgm | integer | Field goals made. |
| assisted_fgm | integer | Made field goals whose play text credits an assist. |
| assisted_share | numeric | Share of the player's makes that were assisted. |
| rim_fga | integer | Attempts at the rim (twos under 4 feet). |
| rim_fgm | integer | Makes at the rim. |
| rim_assisted_fgm | integer | Assisted makes at the rim. |
| rim_assisted_share | numeric | Share of makes at the rim that were assisted; NA with none. |
| fg3a | integer | Three-point attempts. |
| fg3m | integer | Threes made (three-point field goals). |
| fg3_assisted_fgm | integer | Assisted threes. |
| fg3_assisted_share | numeric | Share of made threes that were assisted; NA with none. |
| assists | integer | Made field goals crediting the player as the passer. |
| rebounds | integer | Rebounds credited to the player on the plays (team rebounds excluded). |
| tov | integer | Turnovers credited to the player. |
| live_tov | integer | The player's turnovers with a steal credited. |
| pts_per100 | numeric | Points per 100 estimated possessions; NA without minutes or with no counted team possessions yet. |
| ast_per100 | numeric | Assists per 100 estimated possessions; NA without minutes or with no counted team possessions yet. |
| reb_per100 | numeric | Rebounds per 100 estimated possessions; NA without minutes or with no counted team possessions yet. |
| tov_per100 | numeric | Turnovers per 100 estimated possessions; NA without minutes or with no counted team possessions yet. |
| sc_fga | integer | Second-chance field-goal attempts: the offense's attempts after its first offensive rebound of the possession (a missed end-of-period heave left out, as the box leaves it out). |
| sc_fgm | integer | Second-chance field goals made. |
| sc_fg3a | integer | Second-chance three-point attempts. |
| sc_fg3m | integer | Second-chance threes made. |
| sc_fta | integer | Second-chance free-throw attempts (the offense's technical free throws in the window included). |
| sc_ftm | integer | Second-chance free throws made. |
| sc_fg_pts | integer | Second-chance field-goal points: 2 \* sc_fgm + sc_fg3m. |
| sc_ft_pts | integer | Second-chance free-throw points: sc_ftm. |
| sc_pts | integer | The player's second-chance points: sc_fg_pts + sc_ft_pts. |
| sc_ast | integer | Assisted second-chance field goals (the make's text credits an assist and names the passer, athlete_id_2); a player's are the passes the player made. |
| sc_fg_pct | numeric | sc_fgm / sc_fga; NA without an attempt. |

## See also

Other WNBA loader functions:
[`load_wnba_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wnba_coaches.md),
[`load_wnba_game_on_off()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_on_off.md),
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
  try(load_wnba_game_player_splits(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 8,620 × 38
#>     game_id season athlete_id team_id minutes est_possessions points   fga   fgm
#>       <int>  <int>      <int>   <int>   <dbl>           <dbl>  <int> <int> <int>
#>  1   4.02e8   2026    2327695       9      22            48.4      9     6     3
#>  2   4.02e8   2026    2566110       9      22            48.4     12     4     3
#>  3   4.02e8   2026    2593770       9      28            61.6     12     7     4
#>  4   4.02e8   2026    2998928       9      28            61.6     31    17    10
#>  5   4.02e8   2026    2999101       9      25            55       10     7     3
#>  6   4.02e8   2026    3102133       9      NA            NA        0     0     0
#>  7   4.02e8   2026    4038379       9      28            61.6     17    13     6
#>  8   4.02e8   2026    4066533       9      NA            NA        0     0     0
#>  9   4.02e8   2026    4281929       9      NA            NA        0     0     0
#> 10   4.02e8   2026    4337216       9      22            48.4      8     8     3
#> # ℹ 8,610 more rows
#> # ℹ 29 more variables: assisted_fgm <int>, assisted_share <dbl>, rim_fga <int>,
#> #   rim_fgm <int>, rim_assisted_fgm <int>, rim_assisted_share <dbl>,
#> #   fg3a <int>, fg3m <int>, fg3_assisted_fgm <int>, fg3_assisted_share <dbl>,
#> #   assists <int>, rebounds <int>, tov <int>, live_tov <int>, pts_per100 <dbl>,
#> #   ast_per100 <dbl>, reb_per100 <dbl>, tov_per100 <dbl>, sc_fga <int>,
#> #   sc_fgm <int>, sc_fg3a <int>, sc_fg3m <int>, sc_fta <int>, sc_ftm <int>, …
# }
```
