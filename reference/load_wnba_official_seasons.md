# **Load the officials of the WNBA by season**

Loads the `espn_wnba_official_seasons` release: how the regular-season
WNBA games each official worked were played (fouls, free throws, pace,
home results). It describes the games, not the official's calls, and the
officials of a game share its numbers. ESPN lists some officials under
two or three ids; each is one row here, under the lowest of the ids that
season, so match seasons on `official_name`.

## Usage

``` r
load_wnba_official_seasons(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_wnba_official_seasons` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_official_seasons>,
built by
<https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's calendar year. Published
  coverage starts at 2013. Pass `seasons = TRUE` for every published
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

Returns a `wehoop_data` tibble with one row per official per season.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, named by the year it ends (the WNBA season is its calendar year). |
| official_id | integer | ESPN official id where the officials release carries one (WNBA, WBB); NA where it has names only (NBA, MBB). |
| official_name | character | Official's name, whitespace-normalized; the key when official_id is NA. |
| games | integer | Completed games of the season type the officials table lists the official on. |
| fouls_per_game | numeric | Both teams' fouls per game (ESPN team box fouls), over fouls_per_game_n games. |
| fouls_per_game_n | integer | Games with a two-team box behind fouls_per_game. |
| fta_per_game | numeric | Both teams' free-throw attempts per game, over fta_per_game_n games. |
| fta_per_game_n | integer | Games with a two-team box behind fta_per_game. |
| pace | numeric | Possessions (FGA - ORB + TOV + 0.44 FTA, averaged over the two teams) per regulation length (48 minutes NBA, 40 otherwise), over the games' minutes including overtime. |
| pace_n | integer | Games with a box possession estimate and a known last period behind pace. |
| home_win_pct | numeric | Share of the official's non-neutral-site games with a recorded winner that the home team won. |
| home_win_pct_n | integer | Non-neutral-site games with a recorded home winner behind home_win_pct. |
| home_minus_away_fouls | numeric | Home team's fouls minus the away team's, per non-neutral-site game. |
| home_minus_away_fouls_n | integer | Non-neutral-site games with a two-team box behind home_minus_away_fouls. |

## See also

Other WNBA loader functions:
[`load_wnba_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wnba_coaches.md),
[`load_wnba_game_on_off()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_on_off.md),
[`load_wnba_game_player_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_player_splits.md),
[`load_wnba_game_stints()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_stints.md),
[`load_wnba_game_team_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_team_splits.md),
[`load_wnba_game_units()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_units.md),
[`load_wnba_injuries()`](https://wehoop.sportsdataverse.org/reference/load_wnba_injuries.md),
[`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md),
[`load_wnba_percentiles()`](https://wehoop.sportsdataverse.org/reference/load_wnba_percentiles.md),
[`load_wnba_shot_lineups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_lineups.md)

## Examples

``` r
# \donttest{
  try(load_wnba_official_seasons(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 34 × 14
#>    season official_id official_name    games fouls_per_game fouls_per_game_n
#>     <int>       <int> <chr>            <int>          <dbl>            <int>
#>  1   2026     4337401 Kevin Fahy          40           40.9               40
#>  2   2026       52042 Roy Gulbeyan        39           40.6               39
#>  3   2026        1183 Tim Greene          39           38.8               39
#>  4   2026     3081694 Isaac Barnett       38           37.9               38
#>  5   2026     4356457 Agon Abazi          37           35.8               37
#>  6   2026     3159369 Randy Richardson    37           39.8               37
#>  7   2026        1178 Maj Forsberg        36           38.3               36
#>  8   2026        1211 Angelica Suffren    35           36.4               35
#>  9   2026     3951614 Ryan Sassano        35           42.3               35
#> 10   2026       52049 Charles Watson      34           39.3               34
#> # ℹ 24 more rows
#> # ℹ 8 more variables: fta_per_game <dbl>, fta_per_game_n <int>, pace <dbl>,
#> #   pace_n <int>, home_win_pct <dbl>, home_win_pct_n <int>,
#> #   home_minus_away_fouls <dbl>, home_minus_away_fouls_n <int>
# }
```
