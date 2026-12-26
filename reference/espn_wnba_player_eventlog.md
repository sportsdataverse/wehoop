# **Get ESPN WNBA Athlete Overview**

**Get ESPN WNBA Athlete Overview**

**Get ESPN WNBA Athlete Stats**

**Get ESPN WNBA Athlete Gamelog**

**Get ESPN WNBA Athlete Splits**

**Get ESPN WNBA Athlete Eventlog**

**Get ESPN WNBA Athlete Eventlog**

**Get ESPN WNBA Athlete Statisticslog**

## Usage

``` r
espn_wnba_player_overview(athlete_id, season = most_recent_wnba_season(), ...)

espn_wnba_player_stats_v3(athlete_id, season = most_recent_wnba_season(), ...)

espn_wnba_player_gamelog(athlete_id, season = most_recent_wnba_season(), ...)

espn_wnba_player_splits(athlete_id, season = most_recent_wnba_season(), ...)

espn_wnba_player_eventlog(athlete_id, season = most_recent_wnba_season(), ...)

espn_wnba_player_statisticslog(
  athlete_id,
  season = most_recent_wnba_season(),
  ...
)
```

## Arguments

- athlete_id:

  ESPN athlete identifier (character or numeric).

- season:

  Season year (numeric). Defaults to the most recent WNBA season.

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

The game, team and opponent columns of `espn_wnba_player_gamelog()`, and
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
| team_slug | character | Team slug (e.g. 'phoenix-mercury'). |
| avg\_\* | numeric | Per-game season-average stats (e.g. `avg_avg_points`). |
| tot\_\* | numeric | Season-total stats (e.g. `tot_points`). |
| misc\_\* | numeric | Miscellaneous season totals. |

Stat column names come from ESPN's positional `names` array per
category, cleaned via
[`janitor::make_clean_names()`](https://sfirke.github.io/janitor/reference/make_clean_names.html);
the exact set varies by season.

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

[family_espn_wnba](https://wehoop.sportsdataverse.org/reference/family_espn_wnba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wnba_player_overview(athlete_id = "3149391", season = 2024)
#> $Statistics
#> ── ESPN WNBA Athlete Overview Statistics from ESPN.com ───────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-26 00:36:15 UTC
#> # A tibble: 3 × 13
#>   split_name     games_played avg_minutes avg_points avg_rebounds avg_assists
#>   <chr>                 <dbl>       <dbl>      <dbl>        <dbl>       <dbl>
#> 1 Regular Season           41        32         26.2          9.4         3.2
#> 2 Postseason                6        36.7       27.5          9.3         1.3
#> 3 Career                  308        31.3       22.1          9.3         2.4
#> # ℹ 7 more variables: avg_steals <dbl>, avg_blocks <dbl>, avg_turnovers <dbl>,
#> #   field_goal_pct <dbl>, three_point_pct <dbl>, free_throw_pct <dbl>,
#> #   avg_fouls <dbl>
#> 
#> $NextGame
#> ── ESPN WNBA Athlete Overview NextGame from ESPN.com ─────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-26 00:36:15 UTC
#> # A tibble: 1 × 4
#>   id        date                          name                        short_name
#>   <chr>     <chr>                         <chr>                       <chr>     
#> 1 401942638 2027-05-09T00:00:00.000+00:00 Minnesota Lynx at Las Vega… MIN @ LV  
#> 
#> $Last5Games
#> ── ESPN WNBA Athlete Overview Last5Games from ESPN.com ───────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-26 00:36:15 UTC
#> # A tibble: 5 × 36
#>   id        at_vs game_date      score home_team_id away_team_id home_team_score
#>   <chr>     <chr> <chr>          <chr> <chr>        <chr>        <chr>          
#> 1 401918300 vs    2026-10-10T01… 87-7… 17           129689       77             
#> 2 401918298 @     2026-10-08T01… 83-81 129689       17           83             
#> 3 401918296 @     2026-10-04T20… 71-60 129689       17           71             
#> 4 401918022 vs    2026-10-02T01… 94-83 17           5            94             
#> 5 401918018 @     2026-09-29T22… 99-89 5            17           99             
#> # ℹ 29 more variables: away_team_score <chr>, game_result <chr>,
#> #   league_name <chr>, league_abbreviation <chr>, league_short_name <chr>,
#> #   event_note <chr>, team_id <chr>, team_uid <chr>, team_abbreviation <chr>,
#> #   team_logo <chr>, team_is_all_star <chr>, opponent_id <chr>,
#> #   opponent_uid <chr>, opponent_display_name <chr>,
#> #   opponent_abbreviation <chr>, opponent_logo <chr>, opponent_logo_dark <chr>,
#> #   event_id <chr>, minutes <dbl>, points <dbl>, total_rebounds <dbl>, …
#> 
#> $Headlines
#> ── ESPN WNBA Athlete Overview Headlines from ESPN.com ────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-26 00:36:15 UTC
#> # A tibble: 13 × 5
#>    headline                                   description published byline type 
#>    <chr>                                      <chr>       <chr>     <chr>  <chr>
#>  1 A'ja Wilson, Bam Adebayo announce they're… The sports… 2026-12-… Kalan… Story
#>  2 Olympic champ Liu edges WNBA's Wilson for… Olympic fi… 2026-12-… NA     Head…
#>  3 The 10 most iconic moments of the 2026 se… WNBA Art, … 2026-11-… Kate … Story
#>  4 Where do 2026 champion Valkyries rank amo… Las Vegas'… 2026-11-… Micha… Story
#>  5 A'ja Wilson, Breanna Stewart headline you… A'ja Wilso… 2026-10-… Karee… Head…
#>  6 Ranking the greatest players in WNBA hist… Before the… 2026-10-… ESPN   Story
#>  7 Inside the abrupt ending to A'ja Wilson's… The WNBA F… 2026-10-… Katie… Story
#>  8 WNBA playoffs 2026: Takeaways, analysis f… After two … 2026-10-… ESPN   Story
#>  9 Who has won WNBA MVP? Wilson, Stewart, Pa… The annual… 2026-10-… Keith… Story
#> 10 A'ja Wilson reflects on earning her fifth… A'ja Wilso… 2026-10-… NA     Media
#> 11 A'ja Wilson is a five-time MVP! How does … As Wilson … 2026-10-… Neil … Story
#> 12 Aces' A'ja Wilson wins 5th WNBA MVP, says… Las Vegas … 2026-10-… Micha… Head…
#> 13 2026 WNBA playoffs: How the Valkyries and… Atlanta ne… 2026-10-… ESPN   Story
#> 
#> $FantasyOutlook
#> ── ESPN WNBA Athlete Overview FantasyOutlook from ESPN.com ───── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-26 00:36:15 UTC
#> # A tibble: 1 × 5
#>   outlook                      draft_rank position_rank percent_owned last7_days
#>   <chr>                             <dbl>         <dbl>         <dbl>      <dbl>
#> 1 Following another outstandi…          1             1         100.0       0.01
#> 
# }
# \donttest{
  espn_wnba_player_stats_v3(athlete_id = "4068159", season = 2024)
#> ── ESPN WNBA Athlete Stats from ESPN.com ─────────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-26 00:36:15 UTC
#> # A tibble: 9 × 53
#>   athlete_id season team_id team_slug         avg_games_played avg_games_started
#>   <chr>       <int> <chr>   <chr>                        <dbl>             <dbl>
#> 1 4068159      2020 16      washington-mysti…               12                 0
#> 2 4068159      2023 11      phoenix-mercury                 40                12
#> 3 4068159      2024 11      phoenix-mercury                 22                 0
#> 4 4068159      2024 16      washington-mysti…                7                 0
#> 5 4068159      2024 NA      2024 Totals                     29                 0
#> 6 4068159      2025 16      washington-mysti…               43                43
#> 7 4068159      2026 132052  portland-fire                    3                 2
#> 8 4068159      2026 3       dallas-wings                    22                 0
#> 9 4068159      2026 NA      2026 Totals                     25                 2
#> # ℹ 47 more variables: avg_avg_minutes <dbl>, avg_avg_points <dbl>,
#> #   avg_avg_offensive_rebounds <dbl>, avg_avg_defensive_rebounds <dbl>,
#> #   avg_avg_rebounds <dbl>, avg_avg_assists <dbl>, avg_avg_steals <dbl>,
#> #   avg_avg_blocks <dbl>, avg_avg_turnovers <dbl>,
#> #   avg_avg_field_goals_made <dbl>, avg_avg_field_goals_attempted <dbl>,
#> #   avg_field_goal_pct <dbl>, avg_avg_three_point_field_goals_made <dbl>,
#> #   avg_avg_three_point_field_goals_attempted <dbl>, …
# }
# \donttest{
  espn_wnba_player_gamelog(athlete_id = "3149391", season = 2024)
#> ── ESPN WNBA Athlete Gamelog from ESPN.com ───────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-26 00:36:16 UTC
#> # A tibble: 46 × 45
#>    athlete_id season id        at_vs game_date   score home_team_id away_team_id
#>    <chr>       <dbl> <chr>     <chr> <chr>       <chr> <chr>        <chr>       
#>  1 3149391      2024 401724941 vs    2024-10-06… 76-62 17           9           
#>  2 3149391      2024 401724940 vs    2024-10-05… 95-81 17           9           
#>  3 3149391      2024 401724939 @     2024-10-01… 88-84 9            17          
#>  4 3149391      2024 401724938 @     2024-09-29… 87-77 9            17          
#>  5 3149391      2024 401721262 vs    2024-09-25… 83-76 17           14          
#>  6 3149391      2024 401721256 vs    2024-09-23… 78-67 17           14          
#>  7 3149391      2024 401620451 @     2024-09-18… 85-72 14           17          
#>  8 3149391      2024 401620445 vs    2024-09-15… 84-71 17           18          
#>  9 3149391      2024 401620437 @     2024-09-13… 78-74 5            17          
#> 10 3149391      2024 401620432 @     2024-09-11… 86-75 5            17          
#> # ℹ 36 more rows
#> # ℹ 37 more variables: home_team_score <chr>, away_team_score <chr>,
#> #   game_result <chr>, league_name <chr>, league_abbreviation <chr>,
#> #   league_short_name <chr>, event_note <chr>, team_id <chr>, team_uid <chr>,
#> #   team_abbreviation <chr>, team_logo <chr>, team_is_all_star <chr>,
#> #   opponent_id <chr>, opponent_uid <chr>, opponent_display_name <chr>,
#> #   opponent_abbreviation <chr>, opponent_logo <chr>, …
# }
# \donttest{
  espn_wnba_player_splits(athlete_id = "3149391", season = 2024)
#> ── ESPN WNBA Athlete Splits from ESPN.com ────────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-26 00:36:16 UTC
#> # A tibble: 51 × 25
#>    athlete_id season category split_name split_abbreviation games_played
#>    <chr>       <dbl> <chr>    <chr>      <chr>                     <dbl>
#>  1 3149391      2024 split    All Splits Total                        38
#>  2 3149391      2024 Opponent All Splits Total                        38
#>  3 3149391      2024 Opponent All Splits Total                        38
#>  4 3149391      2024 Opponent All Splits Total                        38
#>  5 3149391      2024 Opponent All Splits Total                        38
#>  6 3149391      2024 Opponent All Splits Total                        38
#>  7 3149391      2024 Opponent All Splits Total                        38
#>  8 3149391      2024 Opponent All Splits Total                        38
#>  9 3149391      2024 Opponent All Splits Total                        38
#> 10 3149391      2024 Opponent All Splits Total                        38
#> # ℹ 41 more rows
#> # ℹ 19 more variables: avg_minutes <dbl>, avg_field_goals_made <dbl>,
#> #   avg_field_goals_attempted <dbl>, field_goal_pct <dbl>,
#> #   avg_three_point_field_goals_made <dbl>,
#> #   avg_three_point_field_goals_attempted <dbl>,
#> #   three_point_field_goal_pct <dbl>, avg_free_throws_made <dbl>,
#> #   avg_free_throws_attempted <dbl>, free_throw_pct <dbl>, …
# }
# \donttest{
  espn_wnba_player_eventlog(athlete_id = "3149391", season = 2024)
#> ── ESPN WNBA Athlete Eventlog from ESPN.com ──────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-26 00:36:16 UTC
#> # A tibble: 40 × 8
#>    athlete_id season event_ref   competition_ref team_ref statistics_ref team_id
#>    <chr>       <dbl> <chr>       <chr>           <chr>    <chr>          <chr>  
#>  1 3149391      2024 http://spo… http://sports.… http://… http://sports… 17     
#>  2 3149391      2024 http://spo… http://sports.… http://… http://sports… 17     
#>  3 3149391      2024 http://spo… http://sports.… http://… http://sports… 17     
#>  4 3149391      2024 http://spo… http://sports.… http://… http://sports… 17     
#>  5 3149391      2024 http://spo… http://sports.… http://… http://sports… 17     
#>  6 3149391      2024 http://spo… http://sports.… http://… http://sports… 17     
#>  7 3149391      2024 http://spo… http://sports.… http://… http://sports… 17     
#>  8 3149391      2024 http://spo… http://sports.… http://… http://sports… 17     
#>  9 3149391      2024 http://spo… http://sports.… http://… http://sports… 17     
#> 10 3149391      2024 http://spo… http://sports.… http://… http://sports… 17     
#> # ℹ 30 more rows
#> # ℹ 1 more variable: played <lgl>
# }
# \donttest{
  espn_wnba_player_statisticslog(athlete_id = "3149391", season = 2024)
#> ── ESPN WNBA Athlete Statisticslog from ESPN.com ─────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-26 00:36:16 UTC
#> # A tibble: 18 × 5
#>    athlete_id season type  team_id statistics_ref                               
#>    <chr>       <int> <chr> <chr>   <chr>                                        
#>  1 3149391      2026 total NA      http://sports.core.api.espn.com/v2/sports/ba…
#>  2 3149391      2026 team  17      http://sports.core.api.espn.com/v2/sports/ba…
#>  3 3149391      2025 total NA      http://sports.core.api.espn.com/v2/sports/ba…
#>  4 3149391      2025 team  17      http://sports.core.api.espn.com/v2/sports/ba…
#>  5 3149391      2024 total NA      http://sports.core.api.espn.com/v2/sports/ba…
#>  6 3149391      2024 team  17      http://sports.core.api.espn.com/v2/sports/ba…
#>  7 3149391      2023 total NA      http://sports.core.api.espn.com/v2/sports/ba…
#>  8 3149391      2023 team  17      http://sports.core.api.espn.com/v2/sports/ba…
#>  9 3149391      2022 total NA      http://sports.core.api.espn.com/v2/sports/ba…
#> 10 3149391      2022 team  17      http://sports.core.api.espn.com/v2/sports/ba…
#> 11 3149391      2021 total NA      http://sports.core.api.espn.com/v2/sports/ba…
#> 12 3149391      2021 team  17      http://sports.core.api.espn.com/v2/sports/ba…
#> 13 3149391      2020 total NA      http://sports.core.api.espn.com/v2/sports/ba…
#> 14 3149391      2020 team  17      http://sports.core.api.espn.com/v2/sports/ba…
#> 15 3149391      2019 total NA      http://sports.core.api.espn.com/v2/sports/ba…
#> 16 3149391      2019 team  17      http://sports.core.api.espn.com/v2/sports/ba…
#> 17 3149391      2018 total NA      http://sports.core.api.espn.com/v2/sports/ba…
#> 18 3149391      2018 team  17      http://sports.core.api.espn.com/v2/sports/ba…
# }
```
