# **Second-chance stats per player and game**

Second-chance field goals, free throws and points per shooter, and
assists per passer, per game. The players' counts add up to
[`wnba_team_second_chance_box()`](https://wehoop.sportsdataverse.org/reference/wnba_team_second_chance_box.md)'s
wherever the plays name a shooter and a passer of the offense. Join it
to
[`load_wnba_player_box()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
or
[`load_wbb_player_box()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
on `game_id`, `athlete_id` and `team_id`. The rows match
sportsdataverse-py's `player_second_chance_box()` column for column.

## Usage

``` r
wnba_player_second_chance_box(pbp, player_box = NULL)

wbb_player_second_chance_box(pbp, player_box = NULL)
```

## Arguments

- pbp:

  The plays of one or many games, with `athlete_id_1` (the shooter) and
  `athlete_id_2` (the passer); see
  [`wnba_second_chance_plays()`](https://wehoop.sportsdataverse.org/reference/wnba_second_chance_plays.md).

- player_box:

  `NULL` (the default), or the games' player box scores as returned by
  [`load_wnba_player_box()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
  or
  [`load_wbb_player_box()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
  (needs `game_id`, `team_id` and `athlete_id`). With rows, every boxed
  player of a counted game gets a row (zeros without a second-chance
  play) and a play crediting a player to the other team is left out (a
  box with zero rows gives zero rows); without one, every player on a
  counted play gets a row.

## Value

A tibble, one row per game, player and team, sorted by `game_id`,
`team_id` and `athlete_id`; zero rows with these columns when there is
none.

|  |  |  |
|----|----|----|
| col_name | type | description |
| game_id | integer | ESPN game id. |
| athlete_id | integer | ESPN athlete id. |
| team_id | integer | ESPN team id of the player's team. |
| sc_fga | integer | Second-chance field-goal attempts the player took. |
| sc_fgm | integer | Second-chance field goals the player made. |
| sc_fg3a | integer | Second-chance three-point attempts the player took. |
| sc_fg3m | integer | Second-chance threes the player made. |
| sc_fta | integer | Second-chance free-throw attempts the player took. |
| sc_ftm | integer | Second-chance free throws the player made. |
| sc_fg_pts | integer | `2 * sc_fgm + sc_fg3m`. |
| sc_ft_pts | integer | `sc_ftm`. |
| sc_pts | integer | `sc_fg_pts + sc_ft_pts`. |
| sc_ast | integer | Assists on second-chance field goals, credited to the passer. |
| sc_fg_pct | double | `sc_fgm / sc_fga` (`NA` without an attempt). |

## Definitions

- **Possession**: a field-goal attempt, a free throw (by its play type;
  not a technical), a turnover or a rebound names the offense, and a
  possession runs until such a play is the other team's or the period
  ends. Fouls, substitutions, timeouts and steals belong to the
  possession in progress; a play before its period's first play that
  names an offense belongs to none.

- **Offensive rebound**: a rebound by the team on offense, team rebounds
  included, but not the dead-ball one between two free throws of a trip,
  one after a technical free throw or one with no time left. ESPN's
  college feed marks no free throw technical, so a college technical
  counts as a normal free throw.

- **Second-chance window**: every play of a possession strictly after
  its first offensive rebound, to the end of the possession (the rebound
  row itself is not in it). A defensive foul or substitution in it is
  marked but counts nothing.

- **Counted**: the window's plays by the offense. Field-goal attempts (a
  missed end-of-period heave is no attempt, as the box leaves it out)
  and the made ones, threes (`points_attempted` 3 where the plays carry
  it, else the text and `x_legacy` / `y_legacy`), free throws by their
  play type (some college feeds mark no free throw a shooting play; the
  offense's technical free throws included), and assists: made field
  goals whose text credits an assist and that name the passer
  (`athlete_id_2`). The shooter (`athlete_id_1`) gets the field goals
  and free throws, the passer the assist.

- **Points**: a player's `sc_pts` is `2 * sc_fgm + sc_fg3m + sc_ftm`. A
  team's `sc_pts` reads the running score: the rise of the offense's
  highest score so far on each window play, so a stale row that dips the
  score and the row that restores it add nothing. `sc_pts_unattributed`
  is the gap, 0 unless the feed's score and its plays disagree.

Each game's plays are read in `order_index` order (the corrected play
order the releases carry) where every play of the game has a distinct
one, else in `game_play_number` order (each by its value, so a character
number sorts 2 before 10). A play without a `game_id` belongs to no game
and is left out of the counts, with a warning (sportsdataverse-py drops
such plays, with a warning).

## See also

[`wnba_player_second_chance_season()`](https://wehoop.sportsdataverse.org/reference/wnba_player_second_chance_season.md)
for season totals.

## Examples

``` r
# Downloads a season of play-by-play and player box scores.
gid <- 401620350
pbp <- load_wnba_pbp(2024)
pb <- load_wnba_player_box(2024)
sc <- wnba_player_second_chance_box(pbp[pbp$game_id == gid, ], pb[pb$game_id == gid, ])
sc[order(-sc$sc_pts), ]
#> # A tibble: 23 × 14
#>      game_id athlete_id team_id sc_fga sc_fgm sc_fg3a sc_fg3m sc_fta sc_ftm
#>        <int>      <int>   <int>  <int>  <int>   <int>   <int>  <int>  <int>
#>  1 401620350    2529622       9      1      1       0       0      0      0
#>  2 401620350    3904576      19      1      1       0       0      0      0
#>  3 401620350    4433402      19      4      1       0       0      0      0
#>  4 401620350    4433405      19      1      1       0       0      0      0
#>  5 401620350        981       9      0      0       0       0      0      0
#>  6 401620350    2593770       9      0      0       0       0      0      0
#>  7 401620350    2998928       9      0      0       0       0      0      0
#>  8 401620350    2999101       9      2      0       0       0      0      0
#>  9 401620350    3922628       9      0      0       0       0      0      0
#> 10 401620350    4066533       9      2      0       0       0      0      0
#> # ℹ 13 more rows
#> # ℹ 5 more variables: sc_fg_pts <int>, sc_ft_pts <int>, sc_pts <int>,
#> #   sc_ast <int>, sc_fg_pct <dbl>
gid <- 401724564
pbp <- load_wbb_pbp(2025)
wbb_player_second_chance_box(pbp[pbp$game_id == gid, ])
#> # A tibble: 11 × 14
#>      game_id athlete_id team_id sc_fga sc_fgm sc_fg3a sc_fg3m sc_fta sc_ftm
#>        <int>      <int>   <int>  <int>  <int>   <int>   <int>  <int>  <int>
#>  1 401724564    4433409     153      1      0       1       0      0      0
#>  2 401724564    4433489     153      3      2       1       0      2      1
#>  3 401724564    4898548     153      3      2       0       0      4      3
#>  4 401724564    5105740     153      1      1       1       1      0      0
#>  5 401724564    5174423     153      0      0       0       0      0      0
#>  6 401724564    5238302     153      2      0       2       0      0      0
#>  7 401724564    4433372    2390      1      0       1       0      0      0
#>  8 401724564    4433415    2390      2      1       0       0      0      0
#>  9 401724564    4433428    2390      1      0       0       0      0      0
#> 10 401724564    4433658    2390      1      1       0       0      0      0
#> 11 401724564    4898555    2390      4      2       2       2      0      0
#> # ℹ 5 more variables: sc_fg_pts <int>, sc_ft_pts <int>, sc_pts <int>,
#> #   sc_ast <int>, sc_fg_pct <dbl>
```
