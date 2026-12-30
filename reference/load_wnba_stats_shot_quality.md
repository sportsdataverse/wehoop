# **Load wehoop WNBA Stats shot quality**

Loads the `wnba_stats_shot_quality` release: one row per qualified
shooter per season type with wnba.com's average shot quality (the
expected field-goal percentage of her shots) overall, on makes and on
misses, for two- and three-pointers, her shooting above it, and the
ranks of each, from the `shotqualityleaders` endpoint of stats.wnba.com.
Published from 2025.

The endpoint lists only players above its own volume bar, so a missing
player was below the bar, not untracked.

## Usage

``` r
load_wnba_stats_shot_quality(
  seasons = most_recent_wnba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_stats_shot_quality>

## Arguments

- seasons:

  A vector of 4-digit years associated with given WNBA seasons.
  Published coverage starts at 2025. Pass `seasons = TRUE` for every
  published season. (Min: 2025)

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the shot quality data table within the database

## Value

Returns a `wehoop_data` tibble with one row per player per season type:

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season as its calendar year (2026 = the 2026 WNBA season), equal to the loader's `seasons` argument. |
| season_type | character | Season type of the row, `regular-season` or `playoffs`. |
| player_id | integer | stats.wnba.com person id of the shooter; joins `player_id` / `person_id` in the other `load_wnba_stats_*()` loaders. |
| first_name | character | Player's first name, as the wnba.com feed spells it. |
| last_name | character | Player's last name, as the wnba.com feed spells it. |
| player_name | character | Player's display name. |
| jersey_num | character | Player's jersey number as text. |
| position | character | Player's listed position ("G", "F-C"). |
| team_id | integer | stats.wnba.com team id of the player's team (e.g. 1611661313 = New York Liberty). |
| team_city | character | City or region of the player's team. |
| team_name | character | Nickname of the player's team. |
| team_abbreviation | character | Three-letter abbreviation of the player's team ("NYL"). |
| avg_shot_quality | numeric | Mean shot quality (wnba.com's modeled make probability of each shot, 0-1) over the player's field-goal attempts: the expected FG%. |
| avg_made_shot_quality | numeric | Mean shot quality (wnba.com's modeled make probability, 0-1) of the player's made field goals. |
| avg_missed_shot_quality | numeric | Mean shot quality (wnba.com's modeled make probability, 0-1) of the player's missed field goals. |
| min_shot_quality_on_make | numeric | Lowest shot quality (modeled make probability, 0-1) among the player's made field goals: the hardest make. |
| avg_shot_quality_2pt | numeric | Mean shot quality (modeled make probability, 0-1) of the player's two-point attempts. |
| avg_made_shot_quality_2pt | numeric | Mean shot quality (modeled make probability, 0-1) of the player's made two-point field goals. |
| avg_missed_shot_quality_2pt | numeric | Mean shot quality (modeled make probability, 0-1) of the player's missed two-point field goals. |
| avg_shot_quality_3pt | numeric | Mean shot quality (modeled make probability, 0-1) of the player's three-point attempts. 0 for a player with no three-point attempts, and on one 2025 playoff row with two attempts (Dominique Malonga), where wnba.com did not fill it. |
| avg_made_shot_quality_3pt | numeric | Mean shot quality (modeled make probability, 0-1) of the player's made three-point field goals. |
| avg_missed_shot_quality_3pt | numeric | Mean shot quality (modeled make probability, 0-1) of the player's missed three-point field goals. |
| fg2m | integer | Two-point field goals made in the season type. |
| fg2m_rank | integer | Meant as the rank of `fg2m` (1 = the most), but wnba.com fills it with the `fg2a` rank (equal to `fg2a_rank`) on every 2025 row and every 2026 regular-season row; only the 2026 playoff rows rank `fg2m`. Rank `fg2m` yourself. |
| fg2a | integer | Two-point field goals attempted in the season type. |
| fg2a_rank | integer | Rank of `fg2a` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it. |
| fg3m | integer | Three-point field goals made in the season type. |
| fg3m_rank | integer | Rank of `fg3m` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it. |
| fg3a | integer | Three-point field goals attempted in the season type (0 for a few players). |
| fg3a_rank | integer | Rank of `fg3a` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it. |
| fgm | integer | Field goals made in the season type (`fg2m` + `fg3m`). |
| fgm_rank | integer | Rank of `fgm` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it. |
| fga | integer | Field goals attempted in the season type (`fg2a` + `fg3a`); the endpoint lists only players above a server-side volume bar (the 2026 playoff rows go as low as 7). |
| fga_rank | integer | Rank of `fga` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it. |
| fg_pct | numeric | Field-goal percentage, `fgm` / `fga`, as a decimal (0-1). |
| fg_pct_above_expected | numeric | `fg_pct` minus `avg_shot_quality` (to within 0.001): positive = the player made more than the shots' difficulty predicts. |
| fg3_pct | numeric | Three-point percentage, `fg3m` / `fg3a`, as a decimal (0-1); 0 when `fg3a` is 0. |
| fg3_pct_above_expected | numeric | `fg3_pct` minus `avg_shot_quality_3pt` (to within 0.001): three-point shooting above the threes' expected rate. 0 where `avg_shot_quality_3pt` is 0. |
| avg_defensive_hand_height | numeric | wnba.com's AVGDEFENSIVEHANDHEIGHT, passed through: mean height of the closest defender's hand at the player's shots; unit not published, and the scale can change between seasons, so check it before comparing them. |
| avg_defender_ball_distance | numeric | wnba.com's AVGDEFENDERBALLDISTANCE, passed through: mean distance from the closest defender to the ball at the player's shots; unit not published, and the scale can change between seasons, so check it before comparing them. |
| avg_shooter_speed | numeric | wnba.com's AVGSHOOTERSPEED, passed through: the shooter's mean speed at the shot; unit not published. |
| avg_rotation_degrees | numeric | Mean shooter body rotation at the shot, in degrees; 0 on every 2026 playoff row, where wnba.com did not fill it. |
| avg_defender_pressure_score | numeric | Mean defender pressure score on the player's attempts, wnba.com's own composite (unpublished formula). |
| avg_shot_quality_rank | integer | Rank of `avg_shot_quality` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. |
| avg_made_shot_quality_rank | integer | Rank of `avg_made_shot_quality` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. |
| avg_missed_shot_quality_rank | integer | Rank of `avg_missed_shot_quality` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. |
| min_shot_quality_on_make_rank | integer | Rank of `min_shot_quality_on_make` among the season type's rows (1 = the lowest value; tied values share a rank), as wnba.com ranks it. |
| avg_shot_quality_2pt_rank | integer | Rank of `avg_shot_quality_2pt` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. |
| avg_made_shot_quality_2pt_rank | integer | Rank of `avg_made_shot_quality_2pt` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. |
| avg_missed_shot_quality_2pt_rank | integer | Rank of `avg_missed_shot_quality_2pt` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. |
| avg_shot_quality_3pt_rank | integer | Rank of `avg_shot_quality_3pt` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. |
| avg_made_shot_quality_3pt_rank | integer | Rank of `avg_made_shot_quality_3pt` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. |
| avg_missed_shot_quality_3pt_rank | integer | Rank of `avg_missed_shot_quality_3pt` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. |
| fg_pct_rank | integer | Rank of `fg_pct` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it. |
| fg_pct_above_expected_rank | integer | Rank of `fg_pct_above_expected` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. |
| fg3_pct_rank | integer | Rank of `fg3_pct` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it. |
| fg3_pct_above_expected_rank | integer | Rank of `fg3_pct_above_expected` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. Players with no three-point attempts (value 0) come last. |
| avg_defensive_hand_height_rank | integer | Rank of `avg_defensive_hand_height` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. |
| avg_defender_ball_distance_rank | integer | Rank of `avg_defender_ball_distance` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. |
| avg_shooter_speed_rank | integer | Rank of `avg_shooter_speed` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. |
| avg_rotation_degrees_rank | integer | Rank of `avg_rotation_degrees` among the season type's rows (1 = the highest value; tied values share a rank), as wnba.com ranks it. 1 on every 2026 playoff row. |
| avg_defender_pressure_score_rank | integer | Rank of `avg_defender_pressure_score` among the season type's rows (1 = the highest value), as wnba.com ranks it before rounding: equal published values can have different ranks. |

## See also

Other WNBA Stats loader functions:
[`load_wnba_stats_game_lineups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_game_lineups.md),
[`load_wnba_stats_gravity()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_gravity.md),
[`load_wnba_stats_leaguedash()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_leaguedash.md),
[`load_wnba_stats_matchups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_matchups.md),
[`load_wnba_stats_metric_curves()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_metric_curves.md),
[`load_wnba_stats_player_boxscores()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_player_boxscores.md),
[`load_wnba_stats_rolling_windows()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_rolling_windows.md),
[`load_wnba_stats_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md),
[`load_wnba_stats_team_strength()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_team_strength.md)

## Examples

``` r
# \donttest{
  try(load_wnba_stats_shot_quality(seasons = 2026))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 103 × 62
#>    season season_type player_id first_name last_name   player_name    jersey_num
#>     <int> <chr>           <int> <chr>      <chr>       <chr>          <chr>     
#>  1   2026 playoffs      1631022 Shakira    Austin      Shakira Austin 0         
#>  2   2026 playoffs      1628932 A'ja       Wilson      A'ja Wilson    22        
#>  3   2026 playoffs      1627673 Jonquel    Jones       Jonquel Jones  35        
#>  4   2026 playoffs      1627668 Breanna    Stewart     Breanna Stewa… 30        
#>  5   2026 playoffs      1629491 Jessica    Shepard     Jessica Shepa… 32        
#>  6   2026 playoffs      1628931 Gabby      Williams    Gabby Williams 1         
#>  7   2026 playoffs      1628508 Cecilia    Zandalasini Cecilia Zanda… 24        
#>  8   2026 playoffs      1629481 Arike      Ogunbowale  Arike Ogunbow… 24        
#>  9   2026 playoffs      1628277 Allisha    Gray        Allisha Gray   15        
#> 10   2026 playoffs      1628909 Kelsey     Mitchell    Kelsey Mitche… 0         
#> # ℹ 93 more rows
#> # ℹ 55 more variables: position <chr>, team_id <int>, team_city <chr>,
#> #   team_name <chr>, team_abbreviation <chr>, avg_shot_quality <dbl>,
#> #   avg_made_shot_quality <dbl>, avg_missed_shot_quality <dbl>,
#> #   min_shot_quality_on_make <dbl>, avg_shot_quality_2pt <dbl>,
#> #   avg_made_shot_quality_2pt <dbl>, avg_missed_shot_quality_2pt <dbl>,
#> #   avg_shot_quality_3pt <dbl>, avg_made_shot_quality_3pt <dbl>, …
# }
```
