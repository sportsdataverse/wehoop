# **Second-chance season totals per player**

Sums
[`wnba_player_second_chance_box()`](https://wehoop.sportsdataverse.org/reference/wnba_player_second_chance_box.md)'s
rows per player, team, season and season type (a player traded within
the season gets a row per team). The rows match sportsdataverse-py's
`player_second_chance_season()` column for column.

## Usage

``` r
wnba_player_second_chance_season(player_box)

wbb_player_second_chance_season(player_box)
```

## Arguments

- player_box:

  The rows of
  [`wnba_player_second_chance_box()`](https://wehoop.sportsdataverse.org/reference/wnba_player_second_chance_box.md)
  or
  [`wbb_player_second_chance_box()`](https://wehoop.sportsdataverse.org/reference/wnba_player_second_chance_box.md)
  with `season` and `season_type` joined on (whole numbers; a fraction
  stops). A count that is `NA` adds nothing to its sum.

## Value

A tibble, one row per `season`, `season_type`, `athlete_id` and
`team_id`, in that order; zero rows with these columns when there is
none.

|                 |         |                                                    |
|-----------------|---------|----------------------------------------------------|
| col_name        | type    | description                                        |
| season          | integer | Season.                                            |
| season_type     | integer | ESPN season type (2 regular season, 3 postseason). |
| athlete_id      | integer | ESPN athlete id.                                   |
| team_id         | integer | ESPN team id.                                      |
| games           | integer | Games with a box row.                              |
| sc_fga          | integer | The season's sum of `sc_fga`.                      |
| sc_fgm          | integer | The season's sum of `sc_fgm`.                      |
| sc_fg3a         | integer | The season's sum of `sc_fg3a`.                     |
| sc_fg3m         | integer | The season's sum of `sc_fg3m`.                     |
| sc_fta          | integer | The season's sum of `sc_fta`.                      |
| sc_ftm          | integer | The season's sum of `sc_ftm`.                      |
| sc_fg_pts       | integer | The season's sum of `sc_fg_pts`.                   |
| sc_ft_pts       | integer | The season's sum of `sc_ft_pts`.                   |
| sc_pts          | integer | The season's sum of `sc_pts`.                      |
| sc_ast          | integer | The season's sum of `sc_ast`.                      |
| sc_fg_pct       | double  | `sc_fgm / sc_fga` over the season.                 |
| sc_pts_per_game | double  | `sc_pts / games`.                                  |

## See also

[`wnba_team_second_chance_season()`](https://wehoop.sportsdataverse.org/reference/wnba_team_second_chance_season.md)
for the teams.

## Examples

``` r
# Downloads a season of play-by-play and player box scores.
pb <- load_wnba_player_box(2024)
games <- merge(
  wnba_player_second_chance_box(load_wnba_pbp(2024), pb),
  unique(pb[, c("game_id", "athlete_id", "team_id", "season", "season_type")]),
  by = c("game_id", "athlete_id", "team_id")
)
season <- wnba_player_second_chance_season(games)
head(season[order(-season$sc_pts), ])
#> # A tibble: 6 × 17
#>   season season_type athlete_id team_id games sc_fga sc_fgm sc_fg3a sc_fg3m
#>    <int>       <int>      <int>   <int> <int>  <int>  <int>   <int>   <int>
#> 1   2024           2    3913903       3    39     86     52       0       0
#> 2   2024           2    4433402      19    39    117     52       0       0
#> 3   2024           2        918      20    39    102     56       4       2
#> 4   2024           2    3058895      18    40     71     47       2       1
#> 5   2024           2    3149391      17    39     79     46       4       1
#> 6   2024           2    4432831       5    40     91     54       4       1
#> # ℹ 8 more variables: sc_fta <int>, sc_ftm <int>, sc_fg_pts <int>,
#> #   sc_ft_pts <int>, sc_pts <int>, sc_ast <int>, sc_fg_pct <dbl>,
#> #   sc_pts_per_game <dbl>
```
