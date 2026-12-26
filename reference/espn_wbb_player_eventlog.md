# **Get ESPN Women's College Basketball Athlete Overview**

**Get ESPN Women's College Basketball Athlete Overview**

**Get ESPN Women's College Basketball Athlete Stats**

**Get ESPN Women's College Basketball Athlete Gamelog**

**Get ESPN Women's College Basketball Athlete Splits**

**Get ESPN Women's College Basketball Athlete Eventlog**

**Get ESPN Women's College Basketball Athlete Eventlog**

**Get ESPN Women's College Basketball Athlete Statisticslog**

## Usage

``` r
espn_wbb_player_overview(athlete_id, season = most_recent_wbb_season(), ...)

espn_wbb_player_stats_v3(athlete_id, season = most_recent_wbb_season(), ...)

espn_wbb_player_gamelog(athlete_id, season = most_recent_wbb_season(), ...)

espn_wbb_player_splits(athlete_id, season = most_recent_wbb_season(), ...)

espn_wbb_player_eventlog(athlete_id, season = most_recent_wbb_season(), ...)

espn_wbb_player_statisticslog(
  athlete_id,
  season = most_recent_wbb_season(),
  ...
)
```

## Arguments

- athlete_id:

  ESPN athlete identifier (character or numeric).

- season:

  Season year (numeric). Defaults to the most recent WBB season.

- ...:

  Additional arguments; currently unused.

## Value

A named list of data frames: `Statistics`, `NextGame`, `Last5Games`,
`Headlines`, `FantasyOutlook`.

**Statistics**

Columns as documented in the shared
[espn_basketball_player_overview_statistics_schema](https://wehoop.sportsdataverse.org/reference/espn_basketball_player_overview_statistics_schema.md)
table.

**NextGame**

Columns as documented in the shared
[espn_basketball_player_overview_next_game_schema](https://wehoop.sportsdataverse.org/reference/espn_basketball_player_overview_next_game_schema.md)
table.

**Last5Games**

The game, team and opponent columns of `espn_wbb_player_gamelog()`, and
one numeric column per statistic ESPN lists, such as `minutes` and
`points`.

**Headlines**

|             |           |                                   |
|-------------|-----------|-----------------------------------|
| col_name    | types     | description                       |
| headline    | character | News headline.                    |
| description | character | Long-form description text.       |
| published   | character | Publication timestamp (ISO 8601). |
| byline      | character | Author of the story.              |
| type        | character | Kind of story, such as Story.     |

**FantasyOutlook**

|               |           |                                                  |
|---------------|-----------|--------------------------------------------------|
| col_name      | types     | description                                      |
| outlook       | character | ESPN fantasy outlook for the season, as text.    |
| draft_rank    | numeric   | ESPN fantasy draft rank.                         |
| position_rank | numeric   | ESPN fantasy rank at the position.               |
| percent_owned | numeric   | Percent of fantasy leagues rostering the player. |
| last7_days    | numeric   | Change in `percent_owned` over seven days.       |

A wide `wehoop_data` tibble, one row per athlete-season-team, with the
ESPN stat categories spread across prefixed columns:

|  |  |  |
|----|----|----|
| col_name | types | description |
| athlete_id | character | ESPN athlete identifier (echoed input). |
| season | integer | Season year for the stat line. |
| team_id | character | ESPN team identifier for that season. |
| team_slug | character | Team slug (e.g. 'iowa-hawkeyes'). |
| avg\_\* | numeric | Per-game season-average stats (e.g. `avg_avg_points`). |
| tot\_\* | numeric | Season-total stats (e.g. `tot_points`). |
| misc\_\* | numeric | Miscellaneous season totals. |

Stat column names come from ESPN's positional `names` array per
category, cleaned via
[`janitor::make_clean_names()`](https://sfirke.github.io/janitor/reference/make_clean_names.html);
the exact set varies by league and season.

A single tibble with one row per game, newest first as ESPN lists them:
`athlete_id`, `season`, the game (`event_id`, `game_date`, `score`,
`game_result`), the player's team (`team_*`), the opponent
(`opponent_*`), the part of the season (`season_type_name`), and one
numeric column per statistic, such as `minutes`, `points` and
`field_goals_made`. A made-attempted pair is two columns. The statistics
are the ones ESPN lists for the season.

A single tibble with one row per split: `athlete_id`, `season`,
`category` (the kind of split, such as Month or Opponent), `split_name`,
`split_abbreviation`, and one numeric column per statistic, such as
`avg_points`. A made-attempted pair is two columns.

A single tibble. Per-event `statistics.$ref` URLs from the ESPN core-v2
API are returned as the character column `statistics_ref` and are NOT
resolved. Similarly, `event_ref`, `competition_ref`, and `team_ref` are
returned as character columns.

|                 |           |                                         |
|-----------------|-----------|-----------------------------------------|
| col_name        | types     | description                             |
| athlete_id      | character | ESPN athlete identifier (echoed input). |
| season          | integer   | Season year (echoed input).             |
| event_ref       | character | Link to the game.                       |
| competition_ref | character | Link to the competition.                |
| team_ref        | character | Link to the team played for.            |
| statistics_ref  | character | Link to the statistics in the game.     |
| team_id         | character | ESPN team identifier.                   |
| played          | logical   | Whether the player played.              |

A single tibble with the player's whole career, whatever the `season`:
each season has a `total` row and one row per team played for. The
statistics behind `statistics_ref` are not fetched.

|  |  |  |
|----|----|----|
| col_name | types | description |
| athlete_id | character | ESPN athlete identifier (echoed input). |
| season | integer | Season year (4 digits). |
| type | character | `total` for the season, `team` for the part with one team. |
| team_id | character | ESPN team identifier; `NA` on a `total` row. |
| statistics_ref | character | Link to the statistics. |

## See also

[family_espn_wbb](https://wehoop.sportsdataverse.org/reference/family_espn_wbb.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wbb_player_overview(athlete_id = "4433404", season = 2025)
#> $Statistics
#> ── ESPN WOMENS-COLLEGE-BASKETBALL Athlete Overview Statistics from ESPN.com ────
#> ℹ Data updated: 2026-12-26 10:13:34 UTC
#> # A tibble: 4 × 13
#>   split_name games_played avg_minutes avg_points avg_rebounds avg_assists
#>   <chr>             <dbl>       <dbl>      <dbl>        <dbl>       <dbl>
#> 1 2023-24              34        25.4       17.4         11.9         2.8
#> 2 2022-23              34        24.7       15.1          9.6         1.8
#> 3 2021-22              35        21.9       13.5          8.1         1.2
#> 4 2020-21              32        17.8        9.9          6.7         0.9
#> # ℹ 7 more variables: avg_steals <dbl>, avg_blocks <dbl>, avg_turnovers <dbl>,
#> #   field_goal_pct <dbl>, three_point_field_goal_pct <dbl>,
#> #   free_throw_pct <dbl>, avg_fouls <dbl>
#> 
#> $NextGame
#> ── ESPN WOMENS-COLLEGE-BASKETBALL Athlete Overview NextGame from ESPN.com ──────
#> ℹ Data updated: 2026-12-26 10:13:34 UTC
#> # A tibble: 1 × 4
#>   id        date                          name                        short_name
#>   <chr>     <chr>                         <chr>                       <chr>     
#> 1 401915990 2026-12-28T22:00:00.000+00:00 Cal Poly Mustangs at Stanf… CP @ STAN 
#> 
#> $Last5Games
#> ── ESPN WOMENS-COLLEGE-BASKETBALL Athlete Overview Last5Games from ESPN.com ────
#> ℹ Data updated: 2026-12-26 10:13:34 UTC
#> # A tibble: 5 × 38
#>   id       week  at_vs game_date score home_team_id away_team_id home_team_score
#>   <chr>    <chr> <chr> <chr>     <chr> <chr>        <chr>        <chr>          
#> 1 4016375… 2     vs    2024-03-… 77-67 24           152          67             
#> 2 4016375… 1     vs    2024-03-… 87-8… 24           66           87             
#> 3 4016375… 1     vs    2024-03-… 79-50 24           2450         79             
#> 4 4016296… 18    vs    2024-03-… 74-61 24           30           61             
#> 5 4016296… 18    vs    2024-03-… 66-57 24           204          66             
#> # ℹ 30 more variables: away_team_score <chr>, game_result <chr>,
#> #   league_name <chr>, league_abbreviation <chr>, league_short_name <chr>,
#> #   event_note <chr>, team_id <chr>, team_uid <chr>, team_abbreviation <chr>,
#> #   team_logo <chr>, team_is_all_star <chr>, opponent_id <chr>,
#> #   opponent_uid <chr>, opponent_display_name <chr>,
#> #   opponent_abbreviation <chr>, opponent_logo <chr>, opponent_logo_dark <chr>,
#> #   opponent_rank <chr>, event_id <chr>, minutes <dbl>, points <dbl>, …
#> 
#> $Headlines
#> ── ESPN WOMENS-COLLEGE-BASKETBALL Athlete Overview Headlines from ESPN.com ─────
#> ℹ Data updated: 2026-12-26 10:13:34 UTC
#> # A tibble: 4 × 5
#>   headline                                    description published byline type 
#>   <chr>                                       <chr>       <chr>     <chr>  <chr>
#> 1 Sparks forward Cameron Brink, Ben Felter w… The couple… 2026-11-… ESPN … Story
#> 2 Sparks' Cameron Brink out undetermined tim… Sparks for… 2026-06-… Alexa… Head…
#> 3 WNBA awards: A'ja Wilson a familiar MVP fa… Andre Snel… 2026-06-… Andre… Story
#> 4 Fantasy WNBA sleepers, breakouts and busts… A look at … 2026-05-… Eric … Story
#> 
#> $FantasyOutlook
#> ── ESPN WOMENS-COLLEGE-BASKETBALL Athlete Overview FantasyOutlook from ESPN.com 
#> ℹ Data updated: 2026-12-26 10:13:34 UTC
#> # A tibble: 0 × 0
#> 
# }
# \donttest{
  espn_wbb_player_stats_v3(athlete_id = "4433985", season = 2025)
#> ── ESPN WOMENS-COLLEGE-BASKETBALL Athlete Stats from ESPN.com ── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-26 10:13:34 UTC
#> # A tibble: 5 × 52
#>   athlete_id season team_id team_slug         avg_games_played avg_games_started
#>   <chr>       <int> <chr>   <chr>                        <dbl>             <dbl>
#> 1 4433985      2021 66      iowa-state-cyclo…               28                24
#> 2 4433985      2022 2294    iowa-hawkeyes                   32                 2
#> 3 4433985      2024 2294    iowa-hawkeyes                   39                 0
#> 4 4433985      2025 2294    iowa-hawkeyes                   34                34
#> 5 4433985      2026 2294    iowa-hawkeyes                   31                30
#> # ℹ 46 more variables: avg_avg_minutes <dbl>, avg_avg_points <dbl>,
#> #   avg_avg_rebounds <dbl>, avg_avg_assists <dbl>, avg_avg_steals <dbl>,
#> #   avg_avg_blocks <dbl>, avg_avg_turnovers <dbl>,
#> #   avg_avg_field_goals_made <dbl>, avg_avg_field_goals_attempted <dbl>,
#> #   avg_field_goal_pct <dbl>, avg_avg_three_point_field_goals_made <dbl>,
#> #   avg_avg_three_point_field_goals_attempted <dbl>,
#> #   avg_three_point_field_goal_pct <dbl>, avg_avg_free_throws_made <dbl>, …
# }
# \donttest{
  espn_wbb_player_gamelog(athlete_id = "4433404", season = 2025)
#> # A tibble: 0 × 0
# }
# \donttest{
  espn_wbb_player_splits(athlete_id = "4433404", season = 2025)
#> ── ESPN WOMENS-COLLEGE-BASKETBALL Athlete Splits from ESPN.com ─────────────────
#> ℹ Data updated: 2026-12-26 10:13:34 UTC
#> # A tibble: 0 × 0
# }
# \donttest{
  espn_wbb_player_eventlog(athlete_id = "4433404", season = 2025)
#> # A tibble: 0 × 0
# }
# \donttest{
  espn_wbb_player_statisticslog(athlete_id = "4433404", season = 2025)
#> ── ESPN WOMENS-COLLEGE-BASKETBALL Athlete Statisticslog from ESPN.com ──────────
#> ℹ Data updated: 2026-12-26 10:13:35 UTC
#> # A tibble: 8 × 5
#>   athlete_id season type  team_id statistics_ref                                
#>   <chr>       <int> <chr> <chr>   <chr>                                         
#> 1 4433404      2024 total NA      http://sports.core.api.espn.com/v2/sports/bas…
#> 2 4433404      2024 team  24      http://sports.core.api.espn.com/v2/sports/bas…
#> 3 4433404      2023 total NA      http://sports.core.api.espn.com/v2/sports/bas…
#> 4 4433404      2023 team  24      http://sports.core.api.espn.com/v2/sports/bas…
#> 5 4433404      2022 total NA      http://sports.core.api.espn.com/v2/sports/bas…
#> 6 4433404      2022 team  24      http://sports.core.api.espn.com/v2/sports/bas…
#> 7 4433404      2021 total NA      http://sports.core.api.espn.com/v2/sports/bas…
#> 8 4433404      2021 team  24      http://sports.core.api.espn.com/v2/sports/bas…
# }
```
