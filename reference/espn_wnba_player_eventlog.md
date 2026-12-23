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

Columns as documented in the shared
[espn_basketball_player_overview_statistics_schema](https://wehoop.sportsdataverse.org/reference/espn_basketball_player_overview_statistics_schema.md)
table.

**Headlines**

|             |           |                                   |
|-------------|-----------|-----------------------------------|
| col_name    | types     | description                       |
| headline    | character | News headline.                    |
| description | character | Long-form description text.       |
| published   | character | Publication timestamp (ISO 8601). |

**FantasyOutlook**

Columns as documented in the shared
[espn_basketball_player_overview_statistics_schema](https://wehoop.sportsdataverse.org/reference/espn_basketball_player_overview_statistics_schema.md)
table.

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

A single tibble with one row per game. Column names reflect the stat
labels returned by ESPN and will vary by season and player.

A single long-format tibble. When data are present, columns include at
minimum `category` and `split_name`, plus per-stat columns driven by
ESPN labels.

A single tibble. Per-event `statistics.$ref` URLs from the ESPN core-v2
API are returned as the character column `statistics_ref` and are NOT
resolved. Similarly, `event_ref`, `competition_ref`, and `team_ref` are
returned as character columns.

|                 |           |                                          |
|-----------------|-----------|------------------------------------------|
| col_name        | types     | description                              |
| event_ref       | character | Reference link to the originating event. |
| competition_ref | character | Competition ref.                         |
| team_ref        | character | Team ref.                                |
| statistics_ref  | character | Statistics ref.                          |

A single tibble. When resolved, each row corresponds to one statistical
entry in the core-v2 statistics log, with `event_ref` and
`statistics_ref` character columns pointing to resolvable ESPN
endpoints.

|                |           |                                          |
|----------------|-----------|------------------------------------------|
| col_name       | types     | description                              |
| event_ref      | character | Reference link to the originating event. |
| statistics_ref | character | Statistics ref.                          |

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
#> ℹ Data updated: 2026-12-23 03:27:55 UTC
#> # A tibble: 0 × 0
#> 
#> $NextGame
#> ── ESPN WNBA Athlete Overview NextGame from ESPN.com ─────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-23 03:27:55 UTC
#> # A tibble: 1 × 4
#>   id        date                          name                        short_name
#>   <chr>     <chr>                         <chr>                       <chr>     
#> 1 401942638 2027-05-09T00:00:00.000+00:00 Minnesota Lynx at Las Vega… MIN @ LV  
#> 
#> $Last5Games
#> ── ESPN WNBA Athlete Overview Last5Games from ESPN.com ───────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-23 03:27:55 UTC
#> # A tibble: 0 × 0
#> 
#> $Headlines
#> ── ESPN WNBA Athlete Overview Headlines from ESPN.com ────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-23 03:27:55 UTC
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
#> ℹ Data updated: 2026-12-23 03:27:55 UTC
#> # A tibble: 1 × 1
#>   outlook
#>   <chr>  
#> 1 NA     
#> 
# }
# \donttest{
  espn_wnba_player_stats_v3(athlete_id = "4068159", season = 2024)
#> ── ESPN WNBA Athlete Stats from ESPN.com ─────────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-23 03:27:55 UTC
#> # A tibble: 9 × 47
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
#> # ℹ 41 more variables: avg_avg_minutes <dbl>, avg_avg_points <dbl>,
#> #   avg_avg_offensive_rebounds <dbl>, avg_avg_defensive_rebounds <dbl>,
#> #   avg_avg_rebounds <dbl>, avg_avg_assists <dbl>, avg_avg_steals <dbl>,
#> #   avg_avg_blocks <dbl>, avg_avg_turnovers <dbl>,
#> #   avg_avg_field_goals_made_avg_field_goals_attempted <dbl>,
#> #   avg_field_goal_pct <dbl>,
#> #   avg_avg_three_point_field_goals_made_avg_three_point_field_goals_attempted <dbl>, …
# }
# \donttest{
  espn_wnba_player_gamelog(athlete_id = "3149391", season = 2024)
#> ── ESPN WNBA Athlete Gamelog from ESPN.com ───────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-23 03:27:56 UTC
#> # A tibble: 46 × 27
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
#> # ℹ 19 more variables: home_team_score <chr>, away_team_score <chr>,
#> #   game_result <chr>, league_name <chr>, league_abbreviation <chr>,
#> #   league_short_name <chr>, event_note <chr>, team_id <chr>, team_uid <chr>,
#> #   team_abbreviation <chr>, team_logo <chr>, team_is_all_star <chr>,
#> #   opponent_id <chr>, opponent_uid <chr>, opponent_display_name <chr>,
#> #   opponent_abbreviation <chr>, opponent_logo <chr>, …
# }
# \donttest{
  espn_wnba_player_splits(athlete_id = "3149391", season = 2024)
#> ── ESPN WNBA Athlete Splits from ESPN.com ────────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-23 03:27:56 UTC
#> # A tibble: 7 × 5
#>   athlete_id season name       display_name splits       
#>   <chr>       <dbl> <chr>      <chr>        <list>       
#> 1 3149391      2024 split      split        <df [1 × 3]> 
#> 2 3149391      2024 byMonth    Month        <NULL>       
#> 3 3149391      2024 byResult   Result       <NULL>       
#> 4 3149391      2024 byPosition Position     <NULL>       
#> 5 3149391      2024 byDay      Day          <NULL>       
#> 6 3149391      2024 byOpponent Opponent     <df [19 × 3]>
#> 7 3149391      2024 byArena    Arena        <df [31 × 3]>
# }
# \donttest{
  espn_wnba_player_eventlog(athlete_id = "3149391", season = 2024)
#> ── ESPN WNBA Athlete Eventlog from ESPN.com ──────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-23 03:27:56 UTC
#> # A tibble: 25 × 8
#>    athlete_id season event_ref   competition_ref team_ref statistics_ref team_id
#>    <chr>       <dbl> <chr>       <chr>           <chr>    <chr>          <chr>  
#>  1 3149391      2024 http://spo… http://sports.… NA       http://sports… 17     
#>  2 3149391      2024 http://spo… http://sports.… NA       http://sports… 17     
#>  3 3149391      2024 http://spo… http://sports.… NA       http://sports… 17     
#>  4 3149391      2024 http://spo… http://sports.… NA       http://sports… 17     
#>  5 3149391      2024 http://spo… http://sports.… NA       http://sports… 17     
#>  6 3149391      2024 http://spo… http://sports.… NA       http://sports… 17     
#>  7 3149391      2024 http://spo… http://sports.… NA       http://sports… 17     
#>  8 3149391      2024 http://spo… http://sports.… NA       http://sports… 17     
#>  9 3149391      2024 http://spo… http://sports.… NA       http://sports… 17     
#> 10 3149391      2024 http://spo… http://sports.… NA       http://sports… 17     
#> # ℹ 15 more rows
#> # ℹ 1 more variable: played <lgl>
# }
# \donttest{
  espn_wnba_player_statisticslog(athlete_id = "3149391", season = 2024)
#> ── ESPN WNBA Athlete Statisticslog from ESPN.com ─────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-23 03:27:56 UTC
#> # A tibble: 9 × 3
#>   athlete_id season$`$ref`                                            statistics
#>   <chr>      <chr>                                                    <list>    
#> 1 3149391    http://sports.core.api.espn.com/v2/sports/basketball/le… <df>      
#> 2 3149391    http://sports.core.api.espn.com/v2/sports/basketball/le… <df>      
#> 3 3149391    http://sports.core.api.espn.com/v2/sports/basketball/le… <df>      
#> 4 3149391    http://sports.core.api.espn.com/v2/sports/basketball/le… <df>      
#> 5 3149391    http://sports.core.api.espn.com/v2/sports/basketball/le… <df>      
#> 6 3149391    http://sports.core.api.espn.com/v2/sports/basketball/le… <df>      
#> 7 3149391    http://sports.core.api.espn.com/v2/sports/basketball/le… <df>      
#> 8 3149391    http://sports.core.api.espn.com/v2/sports/basketball/le… <df>      
#> 9 3149391    http://sports.core.api.espn.com/v2/sports/basketball/le… <df>      
# }
```
