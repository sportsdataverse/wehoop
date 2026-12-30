# **Load every WNBA unit of one to five players by game**

Loads the `wnba_game_units` release: one row per game, team and unit of
one to five players (`n_players`), with the unit's minutes, possessions,
points for and against, ratings, four factors and shot mix. The same
minutes are counted again at every unit size, so filter on `n_players`
before adding rows up; `n_players == 5` is the full lineup.

## Usage

``` r
load_wnba_game_units(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `wnba_game_units` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_game_units>,
built by <https://github.com/sportsdataverse/wehoop-wnba-stats-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's calendar year. Published
  coverage starts at 1997. Pass `seasons = TRUE` for every published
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

Returns a `wehoop_data` tibble with one row per game, team and unit.
With both `dbConnection` and `tablename`, it writes the table to the
database and returns `NULL`.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, the calendar year. |
| game_id | character | stats.wnba.com game id (e.g. 1022500101). |
| team_id | integer | stats.wnba.com team id. |
| opp_team_id | integer | The opponent's team id. |
| n_players | integer | Unit size: 1 to 5 players. |
| lineup_id | character | The unit's player ids, sorted and joined with '-'. |
| player_1 | integer | Player 1 of the unit, in lineup_id order; NA past n_players. |
| player_2 | integer | Player 2 of the unit, in lineup_id order; NA past n_players. |
| player_3 | integer | Player 3 of the unit, in lineup_id order; NA past n_players. |
| player_4 | integer | Player 4 of the unit, in lineup_id order; NA past n_players. |
| player_5 | integer | Player 5 of the unit, in lineup_id order; NA past n_players. |
| minutes | numeric | Game-clock minutes the unit's players were all on the floor together (seconds / 60). |
| seconds | numeric | Game-clock seconds the unit's players were all on the floor together. |
| poss | integer | Offensive possessions with the unit on the floor (a possession counts for the five on the floor when it starts). |
| opp_poss | integer | Defensive possessions with the unit on the floor, counted as poss is. |
| pts | integer | The team's points with the unit on the floor, each scoring action credited to the lineup at that action (a free throw to the lineup at the last foul). |
| opp_pts | integer | The opponent's points with the unit on the floor, credited as pts is. |
| plus_minus | integer | The unit's +/- in the game: pts - opp_pts. |
| off_rtg | numeric | Offensive rating: pts per 100 poss. NA with a zero denominator. |
| def_rtg | numeric | Defensive rating: opp_pts per 100 opp_poss. NA with a zero denominator. |
| net_rtg | numeric | Net rating: off_rtg - def_rtg; NA when either is NA. |
| efg_pct | numeric | Effective field-goal percentage, (FGM + 0.5 \* 3PM) / FGA, as a fraction. NA with a zero denominator. |
| tov_pct | numeric | Turnovers per offensive possession, as a fraction. NA with a zero denominator. |
| orb_pct | numeric | Offensive-rebound rate: own offensive rebounds over own offensive rebounds plus the opponent's defensive rebounds. NA with a zero denominator. |
| ft_rate | numeric | Free-throw rate: FTA / FGA. NA with a zero denominator. |
| opp_efg_pct | numeric | The opponent's effective field-goal percentage with the unit on the floor. NA with a zero denominator. |
| opp_tov_pct | numeric | The opponent's turnovers per defensive possession, as a fraction. NA with a zero denominator. |
| opp_orb_pct | numeric | The opponent's offensive-rebound rate with the unit on the floor. NA with a zero denominator. |
| opp_ft_rate | numeric | The opponent's free-throw rate: FTA / FGA. NA with a zero denominator. |
| rim_rate | numeric | Share of the unit's field-goal attempts at the rim (a two under 4 feet). NA with a zero denominator. |
| mid_rate | numeric | Share of the unit's field-goal attempts that are other twos (mid-range). NA with a zero denominator. |
| fg3_rate | numeric | Share of the unit's field-goal attempts that are threes. NA with a zero denominator. |
| rim_pct | numeric | Field-goal percentage at the rim, as a fraction. NA with a zero denominator. |
| mid_pct | numeric | Mid-range field-goal percentage, as a fraction. NA with a zero denominator. |
| fg3_pct | numeric | Three-point percentage, as a fraction. NA with a zero denominator. |
| opp_rim_rate | numeric | Share of the opponent's field-goal attempts at the rim with the unit on the floor. NA with a zero denominator. |
| opp_mid_rate | numeric | Share of the opponent's field-goal attempts that are mid-range twos. NA with a zero denominator. |
| opp_fg3_rate | numeric | Share of the opponent's field-goal attempts that are threes. NA with a zero denominator. |
| opp_rim_pct | numeric | The opponent's field-goal percentage at the rim. NA with a zero denominator. |
| opp_mid_pct | numeric | The opponent's mid-range field-goal percentage with the unit on the floor. NA with a zero denominator. |
| opp_fg3_pct | numeric | The opponent's three-point percentage with the unit on the floor. NA with a zero denominator. |
| off_rtg_n | integer | Sample size of off_rtg: poss. |
| def_rtg_n | integer | Sample size of def_rtg: opp_poss. |
| net_rtg_n | integer | Sample size of net_rtg: poss + opp_poss. |
| efg_pct_n | integer | Sample size of efg_pct: the unit's field-goal attempts. |
| tov_pct_n | integer | Sample size of tov_pct: poss. |
| orb_pct_n | integer | Sample size of orb_pct: the unit's offensive-rebound chances. |
| ft_rate_n | integer | Sample size of ft_rate: the unit's field-goal attempts. |
| opp_efg_pct_n | integer | Sample size of opp_efg_pct: the opponent's field-goal attempts. |
| opp_tov_pct_n | integer | Sample size of opp_tov_pct: opp_poss. |
| opp_orb_pct_n | integer | Sample size of opp_orb_pct: the opponent's offensive-rebound chances. |
| opp_ft_rate_n | integer | Sample size of opp_ft_rate: the opponent's field-goal attempts. |
| rim_rate_n | integer | Sample size of rim_rate: the unit's field-goal attempts. |
| mid_rate_n | integer | Sample size of mid_rate: the unit's field-goal attempts. |
| fg3_rate_n | integer | Sample size of fg3_rate: the unit's field-goal attempts. |
| rim_pct_n | integer | Sample size of rim_pct: the unit's rim attempts. |
| mid_pct_n | integer | Sample size of mid_pct: the unit's mid-range attempts. |
| fg3_pct_n | integer | Sample size of fg3_pct: the unit's three-point attempts. |
| opp_rim_rate_n | integer | Sample size of opp_rim_rate: the opponent's field-goal attempts. |
| opp_mid_rate_n | integer | Sample size of opp_mid_rate: the opponent's field-goal attempts. |
| opp_fg3_rate_n | integer | Sample size of opp_fg3_rate: the opponent's field-goal attempts. |
| opp_rim_pct_n | integer | Sample size of opp_rim_pct: the opponent's rim attempts. |
| opp_mid_pct_n | integer | Sample size of opp_mid_pct: the opponent's mid-range attempts. |
| opp_fg3_pct_n | integer | Sample size of opp_fg3_pct: the opponent's three-point attempts. |

## See also

Other WNBA loader functions:
[`load_wnba_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wnba_coaches.md),
[`load_wnba_game_on_off()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_on_off.md),
[`load_wnba_game_player_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_player_splits.md),
[`load_wnba_game_stints()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_stints.md),
[`load_wnba_game_team_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_team_splits.md),
[`load_wnba_injuries()`](https://wehoop.sportsdataverse.org/reference/load_wnba_injuries.md),
[`load_wnba_official_seasons()`](https://wehoop.sportsdataverse.org/reference/load_wnba_official_seasons.md),
[`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md),
[`load_wnba_percentiles()`](https://wehoop.sportsdataverse.org/reference/load_wnba_percentiles.md),
[`load_wnba_shot_lineups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_lineups.md)

## Examples

``` r
# \donttest{
  # A season of this table is a multi-MB download, so the example runs interactively only.
  try(load_wnba_game_units(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 131,818 × 64
#>    season game_id      team_id opp_team_id n_players lineup_id player_1 player_2
#>     <int> <chr>          <int>       <int>     <int> <chr>        <int>    <int>
#>  1   2026 1022600001    1.61e9  1611661323         1 1627668    1627668       NA
#>  2   2026 1022600001    1.61e9  1611661323         1 1627673    1627673       NA
#>  3   2026 1022600001    1.61e9  1611661323         1 1629546    1629546       NA
#>  4   2026 1022600001    1.61e9  1611661323         1 1629566    1629566       NA
#>  5   2026 1022600001    1.61e9  1611661323         1 1631136    1631136       NA
#>  6   2026 1022600001    1.61e9  1611661323         1 1642210    1642210       NA
#>  7   2026 1022600001    1.61e9  1611661323         1 1642826    1642826       NA
#>  8   2026 1022600001    1.61e9  1611661323         1 203822      203822       NA
#>  9   2026 1022600001    1.61e9  1611661323         1 204335      204335       NA
#> 10   2026 1022600001    1.61e9  1611661323         2 1627668-…  1627668  1627673
#> # ℹ 131,808 more rows
#> # ℹ 56 more variables: player_3 <int>, player_4 <int>, player_5 <int>,
#> #   minutes <dbl>, seconds <dbl>, poss <int>, opp_poss <int>, pts <int>,
#> #   opp_pts <int>, plus_minus <int>, off_rtg <dbl>, def_rtg <dbl>,
#> #   net_rtg <dbl>, efg_pct <dbl>, tov_pct <dbl>, orb_pct <dbl>, ft_rate <dbl>,
#> #   opp_efg_pct <dbl>, opp_tov_pct <dbl>, opp_orb_pct <dbl>, opp_ft_rate <dbl>,
#> #   rim_rate <dbl>, mid_rate <dbl>, fg3_rate <dbl>, rim_pct <dbl>, …
# }
```
