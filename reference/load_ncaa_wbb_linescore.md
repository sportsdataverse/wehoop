# **Load NCAA women's college basketball line scores, team stats and officials**

`load_ncaa_wbb_linescore()` loads the `ncaa_wbb_linescore` release: the
points each team scored in each period, from the stats.ncaa.org box
score of each women's college basketball game. `final`, `game_date`,
`venue` and `attendance` repeat on every row of a game, so take one row
per game and team before adding up `final`, and one per game before
adding up `attendance`. Seasons start at 2027 (2026-27), the first one
published, and hold only the games whose page has been captured.

`load_ncaa_wbb_team_stats()` loads the `ncaa_wbb_team_stats` release:
both teams' statistics for the whole game and by period, from the
stats.ncaa.org team stats page of each women's college basketball game.
Values are text, as printed. The period `total` is the whole game, so
filter `period` before adding up. Games parsed before December 26, 2026
carry the overtime label (`1stOT`) in `stat` and `total` in `period`:
drop rows whose `stat` ends in `OT` until the file is rebuilt. Seasons
start at 2027 (2026-27), the first one published, and hold only the
games whose page has been captured.

`load_ncaa_wbb_officials()` loads the `ncaa_wbb_officials` release: the
officials who worked each women's college basketball game, from its
stats.ncaa.org officials page.
[`load_wbb_officials()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
reads ESPN's list, which goes back further and has ESPN's own official
ids. Seasons start at 2027 (2026-27), the first one published, and hold
only the games whose page has been captured.

## Usage

``` r
load_ncaa_wbb_linescore(
  seasons = most_recent_wbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_wbb_team_stats(
  seasons = most_recent_wbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_ncaa_wbb_officials(
  seasons = most_recent_wbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `ncaa_wbb_linescore` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_wbb_linescore>,
published by <https://github.com/sportsdataverse/ncaa-wbb-hoops-data>.

The `ncaa_wbb_team_stats` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_wbb_team_stats>,
published by <https://github.com/sportsdataverse/ncaa-wbb-hoops-data>.

The `ncaa_wbb_officials` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_wbb_officials>,
published by <https://github.com/sportsdataverse/ncaa-wbb-hoops-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2027 = 2026-27).
  Published coverage starts at 2027. Pass `seasons = TRUE` for every
  published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

`load_ncaa_wbb_linescore()` returns a `wehoop_data` tibble with one row
per game, team and period.

|  |  |  |
|----|----|----|
| col_name | types | description |
| contest_id | integer | stats.ncaa.org contest (game) id (e.g., 6607281). |
| team | character | Team name, as stats.ncaa.org writes it. |
| home_away | character | "home" or "away"; at a neutral site, the side the stats.ncaa.org page lists. |
| period | character | Period of play, as text: 1 to 4 are the quarters, then 1OT, 2OT and so on. |
| points | integer | Points the team scored in the period; NA when the page leaves it blank. |
| final | integer | Team's final score, repeated on each of its rows. |
| game_date | character | Date and start time as the page prints them, as text ("MM/DD/YYYY HH:MM AM"). |
| venue | character | Arena and city, as the page prints them. NA when the page gives none. |
| attendance | integer | Attendance as the page prints it; 0 where the page prints 0. |
| team_ncaa_team_id | integer | stats.ncaa.org team id, new every season; NA for a team outside Division I. |
| team_espn_team_id | integer | ESPN team id; NA when the team has no match. |
| espn_game_id | integer | ESPN game id matched to the contest; NA when no ESPN game was matched. |
| season | integer | Season, as the year it ends in (2027 is 2026-27). |

`load_ncaa_wbb_team_stats()` returns a `wehoop_data` tibble with one row
per game, statistic and period.

|  |  |  |
|----|----|----|
| col_name | types | description |
| contest_id | integer | stats.ncaa.org contest (game) id (e.g., 6607281). |
| stat | character | Name of the statistic as the page prints it; two pages can name the same one differently ("Fouls" and "PF", "FB pts" and "Fastbreak Pts"). |
| period | character | Period the values cover: "total" for the whole game, "1st Period" to "4th Period" for the quarters, then "1stOT", "2ndOT" and so on. |
| away_team | character | Away team's name. |
| away_value | character | Away team's value as printed, as text: a count, a percentage ("52.83") or minutes ("200:00"). |
| home_team | character | Home team's name. |
| home_value | character | Home team's value as printed, as text; see away_value. |
| away_team_ncaa_team_id | integer | stats.ncaa.org team id of the away team, new every season; NA for a team outside Division I. |
| away_team_espn_team_id | integer | ESPN team id of the away team; NA when the team has no match. |
| home_team_ncaa_team_id | integer | stats.ncaa.org team id of the home team, new every season; NA for a team outside Division I. |
| home_team_espn_team_id | integer | ESPN team id of the home team; NA when the team has no match. |
| espn_game_id | integer | ESPN game id matched to the contest; NA when no ESPN game was matched. |
| season | integer | Season, as the year it ends in (2027 is 2026-27). |

`load_ncaa_wbb_officials()` returns a `wehoop_data` tibble with one row
per game and official.

|  |  |  |
|----|----|----|
| col_name | types | description |
| contest_id | integer | stats.ncaa.org contest (game) id (e.g., 6607281). |
| role | character | The official's role in the crew; NA on every row of the first season, because the page gives none. |
| official | character | Official's name, as the page prints it. |
| espn_game_id | integer | ESPN game id matched to the contest; NA when no ESPN game was matched. |
| season | integer | Season, as the year it ends in (2027 is 2026-27). |

## See also

Other NCAA WBB loader functions:
[`load_ncaa_wbb_blended_rating()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_blended_rating.md),
[`load_ncaa_wbb_metric_curves()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_metric_curves.md),
[`load_ncaa_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md)

## Examples

``` r
# \donttest{
  try(load_ncaa_wbb_linescore(seasons = most_recent_wbb_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 21,770 × 13
#>    contest_id team      home_away period points final game_date venue attendance
#>         <int> <chr>     <chr>     <chr>   <int> <int> <chr>     <chr>      <int>
#>  1    6607281 Lindenwo… away      1           8    46 11/02/20… Moby…       1414
#>  2    6607281 Lindenwo… away      2          14    46 11/02/20… Moby…       1414
#>  3    6607281 Lindenwo… away      3          10    46 11/02/20… Moby…       1414
#>  4    6607281 Lindenwo… away      4          14    46 11/02/20… Moby…       1414
#>  5    6607281 Colorado… home      1          10    63 11/02/20… Moby…       1414
#>  6    6607281 Colorado… home      2          16    63 11/02/20… Moby…       1414
#>  7    6607281 Colorado… home      3          17    63 11/02/20… Moby…       1414
#>  8    6607281 Colorado… home      4          20    63 11/02/20… Moby…       1414
#>  9    6607283 Lindenwo… away      1          15    52 11/04/20… Hami…        368
#> 10    6607283 Lindenwo… away      2          15    52 11/04/20… Hami…        368
#> # ℹ 21,760 more rows
#> # ℹ 4 more variables: team_ncaa_team_id <int>, team_espn_team_id <int>,
#> #   espn_game_id <int>, season <int>
# }
# \donttest{
  try(load_ncaa_wbb_team_stats(seasons = most_recent_wbb_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 358,479 × 13
#>    contest_id stat  period     away_team  away_value home_team    home_value
#>         <int> <chr> <chr>      <chr>      <chr>      <chr>        <chr>     
#>  1    6607281 MP    total      Lindenwood 200:00     Colorado St. 200:00    
#>  2    6607281 MP    1st Period Lindenwood 50:00      Colorado St. 50:00     
#>  3    6607281 MP    2nd Period Lindenwood 50:00      Colorado St. 50:00     
#>  4    6607281 MP    3rd Period Lindenwood 50:00      Colorado St. 50:00     
#>  5    6607281 MP    4th Period Lindenwood 50:00      Colorado St. 50:00     
#>  6    6607281 FGM   total      Lindenwood 17         Colorado St. 24        
#>  7    6607281 FGM   1st Period Lindenwood 3          Colorado St. 4         
#>  8    6607281 FGM   2nd Period Lindenwood 5          Colorado St. 7         
#>  9    6607281 FGM   3rd Period Lindenwood 4          Colorado St. 6         
#> 10    6607281 FGM   4th Period Lindenwood 5          Colorado St. 7         
#> # ℹ 358,469 more rows
#> # ℹ 6 more variables: away_team_ncaa_team_id <int>,
#> #   away_team_espn_team_id <int>, home_team_ncaa_team_id <int>,
#> #   home_team_espn_team_id <int>, espn_game_id <int>, season <int>
# }
# \donttest{
  try(load_ncaa_wbb_officials(seasons = most_recent_wbb_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 7,776 × 5
#>    contest_id role  official              espn_game_id season
#>         <int> <chr> <chr>                        <int>  <int>
#>  1    6607281 NA    Devorah Robinson-Ashe    401927946   2027
#>  2    6607281 NA    Chaka Wade               401927946   2027
#>  3    6607281 NA    Karen Lasuik             401927946   2027
#>  4    6607283 NA    Hayley Sprenger          401923193   2027
#>  5    6607283 NA    Debbie Clausen           401923193   2027
#>  6    6607283 NA    Chuck Gonzalez           401923193   2027
#>  7    6607284 NA    Blair Stephenson         401919679   2027
#>  8    6607284 NA    Paige Hurst              401919679   2027
#>  9    6607284 NA    Missy Brooks             401919679   2027
#> 10    6607285 NA    Alganese G. Carr         401906077   2027
#> # ℹ 7,766 more rows
# }
```
