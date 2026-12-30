# **Load wnba.com's gravity scores by player**

Loads the `wnba_stats_gravity` release: one row per player per season
type, with wnba.com's gravity score (how much defensive attention the
player draws) overall and for four situations: with the ball or off it,
on the perimeter or in the interior. The site lists only players above
its own playing bar, so a missing player was below the bar, not at zero.
Regular season and playoffs are separate rows: filter on `season_type`.

## Usage

``` r
load_wnba_stats_gravity(
  seasons = most_recent_wnba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `wnba_stats_gravity` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_stats_gravity>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's calendar year. Published
  coverage starts at 2025. Pass `seasons = TRUE` for every published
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

Returns a `wehoop_data` tibble with one row per player and season type.
With both `dbConnection` and `tablename`, it writes the table to the
database and returns `NULL`.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season as its calendar year (2026 = the 2026 WNBA season). |
| season_type | character | `regular-season` or `playoffs`. |
| player_id | integer | stats.wnba.com person id of the player; joins `player_id` / `person_id` in the other `load_wnba_stats_*()` loaders. |
| first_name | character | Player's first name, as the wnba.com feed spells it. |
| last_name | character | Player's last name, as the wnba.com feed spells it. |
| jersey_num | character | Player's jersey number. |
| team_id | integer | stats.wnba.com team id of the player's team (e.g. 1611661313 = New York Liberty). |
| team_abbreviation | character | Three-letter abbreviation of the player's team ("NYL"). |
| team_name | character | Nickname of the player's team. |
| team_city | character | City or region of the player's team. |
| frames | integer | Tracking frames counted for the player; the four `*frames` columns below sum to it. |
| gravity_score | numeric | Gravity score: wnba.com's model of how much defensive attention the player draws (higher = pulls defenders toward them; can be negative). Unpublished formula. |
| avg_gravity_score | numeric | wnba.com's averaged gravity score, a second aggregation of the same measure; its weighting is not published. |
| on_ball_perimeter_frames | integer | Tracking frames while the player had the ball on the perimeter. |
| on_ball_perimeter_gravity_score | numeric | Gravity score on the frames while the player had the ball on the perimeter. |
| avg_on_ball_perimeter_gravity_score | numeric | Averaged gravity score on the frames while the player had the ball on the perimeter (as `avg_gravity_score`). |
| off_ball_perimeter_frames | integer | Tracking frames while the player was off the ball on the perimeter. |
| off_ball_perimeter_gravity_score | numeric | Gravity score on the frames while the player was off the ball on the perimeter. |
| avg_off_ball_perimeter_gravity_score | numeric | Averaged gravity score on the frames while the player was off the ball on the perimeter (as `avg_gravity_score`). |
| on_ball_interior_frames | integer | Tracking frames while the player had the ball in the interior. |
| on_ball_interior_gravity_score | numeric | Gravity score on the frames while the player had the ball in the interior. |
| avg_on_ball_interior_gravity_score | numeric | Averaged gravity score on the frames while the player had the ball in the interior (as `avg_gravity_score`). |
| off_ball_interior_frames | integer | Tracking frames while the player was off the ball in the interior. |
| off_ball_interior_gravity_score | numeric | Gravity score on the frames while the player was off the ball in the interior. |
| avg_off_ball_interior_gravity_score | numeric | Averaged gravity score on the frames while the player was off the ball in the interior (as `avg_gravity_score`). |
| games_played | integer | Games played in the season type. |
| minutes | numeric | Minutes per game, as decimal minutes (e.g. `33.3`), not MM:SS. |
| pts | numeric | Points per game. |
| reb | numeric | Rebounds per game. |
| ast | numeric | Assists per game. |

## See also

Other WNBA Stats loader functions:
[`load_wnba_stats_game_lineups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_game_lineups.md),
[`load_wnba_stats_leaguedash()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_leaguedash.md),
[`load_wnba_stats_matchups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_matchups.md),
[`load_wnba_stats_metric_curves()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_metric_curves.md),
[`load_wnba_stats_player_boxscores()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_player_boxscores.md),
[`load_wnba_stats_rolling_windows()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_rolling_windows.md),
[`load_wnba_stats_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md),
[`load_wnba_stats_shot_quality()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_shot_quality.md),
[`load_wnba_stats_team_strength()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_team_strength.md)

## Examples

``` r
# \donttest{
  try(load_wnba_stats_gravity(seasons = 2026))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 112 × 30
#>    season season_type player_id first_name last_name  jersey_num    team_id
#>     <int> <chr>           <int> <chr>      <chr>      <chr>           <int>
#>  1   2026 playoffs      1642785 Sonia      Citron     22         1611661322
#>  2   2026 playoffs      1631009 Rhyne      Howard     10         1611661330
#>  3   2026 playoffs      1642784 Paige      Bueckers   5          1611661321
#>  4   2026 playoffs      1628932 A'ja       Wilson     22         1611661319
#>  5   2026 playoffs      1629498 Jackie     Young      0          1611661319
#>  6   2026 playoffs       201886 DeWanna    Bonner     24         1611661330
#>  7   2026 playoffs      1628277 Allisha    Gray       15         1611661330
#>  8   2026 playoffs      1630446 Michaela   Onyenwere  12         1611661322
#>  9   2026 playoffs      1629482 Sophie     Cunningham 8          1611661325
#> 10   2026 playoffs      1631044 Naz        Hillmon    00         1611661330
#> # ℹ 102 more rows
#> # ℹ 23 more variables: team_abbreviation <chr>, team_name <chr>,
#> #   team_city <chr>, frames <int>, gravity_score <dbl>,
#> #   avg_gravity_score <dbl>, on_ball_perimeter_frames <int>,
#> #   on_ball_perimeter_gravity_score <dbl>,
#> #   avg_on_ball_perimeter_gravity_score <dbl>, off_ball_perimeter_frames <int>,
#> #   off_ball_perimeter_gravity_score <dbl>, …
# }
```
