# **Load the officials of women's college basketball by season**

Loads the `espn_womens_college_basketball_official_seasons` release: how
the regular-season women's college basketball games each official worked
were played (fouls, free throws, pace, home results). It describes the
games, not the official's calls, and the officials of a game share its
numbers. `official_id` is ESPN's; a few officials have two ids, so match
seasons on `official_name`.

## Usage

``` r
load_wbb_official_seasons(
  seasons = most_recent_wbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_womens_college_basketball_official_seasons` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_womens_college_basketball_official_seasons>,
built by
<https://github.com/sportsdataverse/sportsdataverse-data/tree/main/data-raw/basketball_derived>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 2020 (2019-20). Pass `seasons = TRUE` for
  every published season.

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

Other WBB loader functions:
[`load_wbb_game_player_splits()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_player_splits.md),
[`load_wbb_game_team_splits()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_team_splits.md),
[`load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md),
[`load_wbb_percentiles()`](https://wehoop.sportsdataverse.org/reference/load_wbb_percentiles.md),
[`load_wbb_rolling_windows()`](https://wehoop.sportsdataverse.org/reference/load_wbb_rolling_windows.md)

## Examples

``` r
# \donttest{
  try(load_wbb_official_seasons(seasons = most_recent_wbb_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 792 × 14
#>    season official_id official_name        games fouls_per_game fouls_per_game_n
#>     <int>       <int> <chr>                <int>          <dbl>            <int>
#>  1   2027     4419542 Ashlee Goode            44           32.1               44
#>  2   2027     3985227 Josh Howell             44           36                 44
#>  3   2027       18960 Karen Preato            42           31.9               42
#>  4   2027       18942 Maj Forsberg            42           32.0               42
#>  5   2027       18794 Cameron Inouye          41           31.5               41
#>  6   2027       19193 Fatou Cissoko-Steph…    41           32.6               41
#>  7   2027       18906 Joseph Vaszily          41           34.4               41
#>  8   2027       18857 Michael McConnell       41           32.8               41
#>  9   2027       18863 Brian Hall              40           35.0               40
#> 10   2027       19116 Julie Krommenhoek       40           35.0               40
#> # ℹ 782 more rows
#> # ℹ 8 more variables: fta_per_game <dbl>, fta_per_game_n <int>, pace <dbl>,
#> #   pace_n <int>, home_win_pct <dbl>, home_win_pct_n <int>,
#> #   home_minus_away_fouls <dbl>, home_minus_away_fouls_n <int>
# }
```
