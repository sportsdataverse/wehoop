# **Second-chance season totals per team**

Sums
[`wnba_team_second_chance_box()`](https://wehoop.sportsdataverse.org/reference/wnba_team_second_chance_box.md)'s
rows per team, season and season type; the rates are recomputed from the
sums, never averaged. The rows match sportsdataverse-py's
`team_second_chance_season()` column for column.

## Usage

``` r
wnba_team_second_chance_season(team_box)

wbb_team_second_chance_season(team_box)
```

## Arguments

- team_box:

  The rows of
  [`wnba_team_second_chance_box()`](https://wehoop.sportsdataverse.org/reference/wnba_team_second_chance_box.md)
  or
  [`wbb_team_second_chance_box()`](https://wehoop.sportsdataverse.org/reference/wnba_team_second_chance_box.md)
  with `season` and `season_type` (ESPN's: 2 regular season, 3
  postseason; any other kept as its own rows; a fraction stops) joined
  on, and `points` (the team's points, e.g. the team box's `team_score`)
  when `sc_pts_share` is wanted. A count that is `NA` adds nothing to
  its sum.

## Value

A tibble, one row per `season`, `season_type` and `team_id`, in that
order; zero rows with these columns when there is none.

|  |  |  |
|----|----|----|
| col_name | type | description |
| season | integer | Season. |
| season_type | integer | ESPN season type (2 regular season, 3 postseason). |
| team_id | integer | ESPN team id. |
| games | integer | Games counted. |
| sc_poss | integer | The season's sum of the team box's `sc_poss`. |
| sc_fga | integer | The season's sum of `sc_fga`. |
| sc_fgm | integer | The season's sum of `sc_fgm`. |
| sc_fg3a | integer | The season's sum of `sc_fg3a`. |
| sc_fg3m | integer | The season's sum of `sc_fg3m`. |
| sc_fta | integer | The season's sum of `sc_fta`. |
| sc_ftm | integer | The season's sum of `sc_ftm`. |
| sc_fg_pts | integer | The season's sum of `sc_fg_pts`. |
| sc_ft_pts | integer | The season's sum of `sc_ft_pts`. |
| sc_pts | integer | The season's sum of `sc_pts`. |
| sc_ast | integer | The season's sum of `sc_ast`. |
| sc_pts_unattributed | integer | The season's sum of `sc_pts_unattributed`. |
| sc_fg_pct | double | `sc_fgm / sc_fga` over the season. |
| sc_fg3_pct | double | `sc_fg3m / sc_fg3a` over the season. |
| sc_ft_pct | double | `sc_ftm / sc_fta` over the season. |
| sc_ppp | double | `sc_pts / sc_poss` over the season. |
| opp_sc_poss | integer | The season's sum of `opp_sc_poss`. |
| opp_sc_fga | integer | The season's sum of `opp_sc_fga`. |
| opp_sc_fgm | integer | The season's sum of `opp_sc_fgm`. |
| opp_sc_fg3a | integer | The season's sum of `opp_sc_fg3a`. |
| opp_sc_fg3m | integer | The season's sum of `opp_sc_fg3m`. |
| opp_sc_fta | integer | The season's sum of `opp_sc_fta`. |
| opp_sc_ftm | integer | The season's sum of `opp_sc_ftm`. |
| opp_sc_fg_pts | integer | The season's sum of `opp_sc_fg_pts`. |
| opp_sc_ft_pts | integer | The season's sum of `opp_sc_ft_pts`. |
| opp_sc_pts | integer | The season's sum of `opp_sc_pts`. |
| opp_sc_ast | integer | The season's sum of `opp_sc_ast`. |
| opp_sc_fg_pct | double | `opp_sc_fgm / opp_sc_fga` over the season. |
| opp_sc_ppp | double | `opp_sc_pts / opp_sc_poss` over the season. |
| sc_pts_per_game | double | `sc_pts / games`. |
| sc_pts_share | double | `sc_pts / points` (`NA` without a `points` column or when a game lacks it). |

## See also

[`wnba_player_second_chance_season()`](https://wehoop.sportsdataverse.org/reference/wnba_player_second_chance_season.md)
for the players.

## Examples

``` r
# Downloads a season of play-by-play and team box scores.
tb <- load_wnba_team_box(2024)
tb$points <- tb$team_score
games <- merge(
  wnba_team_second_chance_box(load_wnba_pbp(2024)),
  tb[, c("game_id", "team_id", "season", "season_type", "points")],
  by = c("game_id", "team_id")
)
season <- wnba_team_second_chance_season(games)
season[order(-season$sc_pts), c("team_id", "sc_pts", "sc_ppp", "sc_pts_share")]
#> # A tibble: 22 × 4
#>    team_id sc_pts sc_ppp sc_pts_share
#>      <int>  <int>  <dbl>        <dbl>
#>  1       3    578  1.19         0.172
#>  2      18    461  1.15         0.144
#>  3      20    451  1.06         0.146
#>  4      19    449  0.976        0.145
#>  5       9    447  1.07         0.127
#>  6      14    441  1.05         0.132
#>  7       5    426  1.12         0.125
#>  8       8    409  1.11         0.121
#>  9       6    391  1.01         0.125
#> 10      11    367  1.12         0.113
#> # ℹ 12 more rows
```
