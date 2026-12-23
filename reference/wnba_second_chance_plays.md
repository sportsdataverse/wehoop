# **Second-chance plays: the plays after an offensive rebound**

Flags every play of one or many games with its possession, the
possession's offense and its chance number, and marks the second-chance
window: the plays of a possession after its first offensive rebound.
`wnba_second_chance_plays()` reads WNBA games and
`wbb_second_chance_plays()` women's college games; both count alike.
They work on a game in progress, and they return the same columns, with
the same values, as sportsdataverse-py's `second_chance_plays()` (a
parity test replays its output on real games).

## Usage

``` r
wnba_second_chance_plays(pbp)

wbb_second_chance_plays(pbp)
```

## Arguments

- pbp:

  The plays of one or many games, as returned by
  [`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
  or
  [`load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
  (a `data.frame`, tibble or `data.table`). Needs `game_id`,
  `game_play_number`, `period_number`, a period clock
  (`start_quarter_seconds_remaining` or
  `start_period_seconds_remaining`), `team_id`, `type_text`, `text`,
  `shooting_play`, `scoring_play`, `home_score`, `away_score`,
  `home_team_id` and `away_team_id`; `points_attempted`, `x_legacy`,
  `y_legacy`, `athlete_id_1` and `athlete_id_2` are read where present.

## Value

`pbp` as a tibble, in its row order, with these columns added (any of
them already in `pbp` is computed afresh). They are `NA` on a play
before its period's first play that names an offense, on every play of a
game without one and on a play without a `game_id`; there `sc_play_pts`
is 0.

|  |  |  |
|----|----|----|
| col_name | type | description |
| possession_number | integer | The play's possession, 1-based within the game. |
| offense_team_id | integer | The possession's offense (ESPN team id). |
| chance_number | integer | 1 + the possession's offensive rebounds before this play. |
| is_second_chance_possession | logical | The possession has an offensive rebound. |
| is_second_chance_play | logical | The play is after the possession's first offensive rebound (`chance_number >= 2`). |
| sc_play_pts | integer | The offense's points on a counted second-chance make (2, 3 or 1), else 0. |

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

[`wnba_team_second_chance_box()`](https://wehoop.sportsdataverse.org/reference/wnba_team_second_chance_box.md)
and
[`wnba_player_second_chance_box()`](https://wehoop.sportsdataverse.org/reference/wnba_player_second_chance_box.md)
for the counts per team and player,
[`wnba_team_second_chance_season()`](https://wehoop.sportsdataverse.org/reference/wnba_team_second_chance_season.md)
and
[`wnba_player_second_chance_season()`](https://wehoop.sportsdataverse.org/reference/wnba_player_second_chance_season.md)
for season totals.

## Examples

``` r
# Downloads a season of play-by-play.
pbp <- load_wnba_pbp(2024)
flags <- wnba_second_chance_plays(pbp[pbp$game_id == 401620350, ])
head(flags[flags$is_second_chance_play %in% TRUE, c("text", "sc_play_pts")])
#> # A tibble: 6 × 2
#>   text                                            sc_play_pts
#>   <chr>                                                 <int>
#> 1 Chennedy Carter misses 17-foot pullup jump shot           0
#> 2 Kamilla Cardoso offensive rebound                         0
#> 3 Kamilla Cardoso makes two point shot                      2
#> 4 Marina Mabrey makes 16-foot two point shot                2
#> 5 Chennedy Carter misses 17-foot pullup jump shot           0
#> 6 Sabrina Ionescu misses 19-foot pullup jump shot           0
pbp <- load_wbb_pbp(2025)
wbb_second_chance_plays(pbp[pbp$game_id == 401724564, ])
#> # A tibble: 319 × 173
#>    game_play_number id        sequence_number type_id type_text text  away_score
#>               <int> <chr>               <int>   <int> <chr>     <chr>      <int>
#>  1                1 40172456…       101905601     558 JumpShot  Nata…          0
#>  2                2 40172456…       101906001     586 Offensiv… Jasm…          0
#>  3                3 40172456…       101906301     598 Lost Bal… Hann…          0
#>  4                4 40172456…       101906303     607 Steal     Alys…          0
#>  5                5 40172456…       101906802     572 LayUpShot Reni…          0
#>  6                6 40172456…       101907301     587 Defensiv… Hann…          0
#>  7                7 40172456…       101907702     519 Personal… Foul…          0
#>  8                8 40172456…       101908101     598 Lost Bal… Jasm…          0
#>  9                9 40172456…       101908103     607 Steal     Alys…          0
#> 10               10 40172456…       101909002     558 JumpShot  Lexi…          0
#> # ℹ 309 more rows
#> # ℹ 166 more variables: home_score <int>, period_number <int>,
#> #   period_display_value <chr>, clock_display_value <chr>, scoring_play <lgl>,
#> #   score_value <int>, team_id <int>, athlete_id_1 <int>, wallclock <chr>,
#> #   shooting_play <lgl>, athlete_id_2 <int>, game_id <int>, season <int>,
#> #   season_type <int>, home_team_id <int>, home_team_name <chr>,
#> #   home_team_mascot <chr>, home_team_abbrev <chr>, home_team_name_alt <chr>, …
```
