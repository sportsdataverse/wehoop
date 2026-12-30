# **Load the WNBA shots with the ten players on the court**

Loads the `wnba_shot_lineups` release: every WNBA field-goal attempt of
the league's shot chart with the five players of each side on the court.
`matched` is `FALSE` where no possession of the shooting team holds the
shot's clock, and the players are `NA` there. `game_id` and the player
and team ids are the league's own, not ESPN's.

## Usage

``` r
load_wnba_shot_lineups(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `wnba_shot_lineups` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_shot_lineups>,
built by
<https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.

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

Returns a `wehoop_data` tibble with one row per field-goal attempt.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, named by the year it ends (the WNBA season is its calendar year). |
| game_id | character | The league's own game id (ten digits, as text), the join key to the stats shots and possessions. |
| period | integer | Period of the game; 5 and up are overtimes. |
| clock_seconds | numeric | Seconds left in the period when the shot was taken. |
| team_id | integer | League id of the shooting team. |
| opp_team_id | integer | League id of the defending team. |
| shooter_id | integer | League person id of the shooter. |
| shot_value | integer | 2 or 3, the points the shot is worth. |
| made | logical | TRUE when the shot went in. |
| x_legacy | integer | Shot location, tenths of a foot left or right of the hoop. |
| y_legacy | integer | Shot location, tenths of a foot from the hoop toward midcourt. |
| off_player_1 | integer | League person id of the shooting team's player 1 of 5 on the court, in no order of position. |
| off_player_2 | integer | League person id of the shooting team's player 2 of 5 on the court, in no order of position. |
| off_player_3 | integer | League person id of the shooting team's player 3 of 5 on the court, in no order of position. |
| off_player_4 | integer | League person id of the shooting team's player 4 of 5 on the court, in no order of position. |
| off_player_5 | integer | League person id of the shooting team's player 5 of 5 on the court, in no order of position. |
| def_player_1 | integer | League person id of the defending team's player 1 of 5 on the court, in no order of position. |
| def_player_2 | integer | League person id of the defending team's player 2 of 5 on the court, in no order of position. |
| def_player_3 | integer | League person id of the defending team's player 3 of 5 on the court, in no order of position. |
| def_player_4 | integer | League person id of the defending team's player 4 of 5 on the court, in no order of position. |
| def_player_5 | integer | League person id of the defending team's player 5 of 5 on the court, in no order of position. |
| matched | logical | TRUE when a possession of the shooting team holds the shot's clock. |
| full_lineup | logical | TRUE when all ten players are known. |

## See also

Other WNBA loader functions:
[`load_wnba_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wnba_coaches.md),
[`load_wnba_game_on_off()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_on_off.md),
[`load_wnba_game_player_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_player_splits.md),
[`load_wnba_game_stints()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_stints.md),
[`load_wnba_game_team_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_team_splits.md),
[`load_wnba_game_units()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_units.md),
[`load_wnba_injuries()`](https://wehoop.sportsdataverse.org/reference/load_wnba_injuries.md),
[`load_wnba_official_seasons()`](https://wehoop.sportsdataverse.org/reference/load_wnba_official_seasons.md),
[`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md),
[`load_wnba_percentiles()`](https://wehoop.sportsdataverse.org/reference/load_wnba_percentiles.md)

## Examples

``` r
# \donttest{
  try(load_wnba_shot_lineups(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 48,363 × 23
#>    season game_id period clock_seconds team_id opp_team_id shooter_id shot_value
#>     <int> <chr>    <int>         <dbl>   <int>       <int>      <int>      <int>
#>  1   2026 102260…      1           584  1.61e9  1611661313    1642800          3
#>  2   2026 102260…      1           565  1.61e9  1611661323    1627668          2
#>  3   2026 102260…      1           557  1.61e9  1611661313    1641649          2
#>  4   2026 102260…      1           514  1.61e9  1611661323    1629546          3
#>  5   2026 102260…      1           501  1.61e9  1611661313     203398          2
#>  6   2026 102260…      1           495  1.61e9  1611661323    1631136          2
#>  7   2026 102260…      1           476  1.61e9  1611661323    1631136          2
#>  8   2026 102260…      1           456  1.61e9  1611661313     203398          2
#>  9   2026 102260…      1           440  1.61e9  1611661323    1629546          2
#> 10   2026 102260…      1           426  1.61e9  1611661323     204335          3
#> # ℹ 48,353 more rows
#> # ℹ 15 more variables: made <lgl>, x_legacy <int>, y_legacy <int>,
#> #   off_player_1 <int>, off_player_2 <int>, off_player_3 <int>,
#> #   off_player_4 <int>, off_player_5 <int>, def_player_1 <int>,
#> #   def_player_2 <int>, def_player_3 <int>, def_player_4 <int>,
#> #   def_player_5 <int>, matched <lgl>, full_lineup <lgl>
# }
```
