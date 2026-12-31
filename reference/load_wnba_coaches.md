# **Load the daily ESPN WNBA head coaches**

Loads the `espn_wnba_coaches` release: ESPN's list of WNBA head coaches,
saved once a day, one row per coach per snapshot date (`as_of_date`).
Every coach repeats on every date, so filter to one `as_of_date` for a
single list. ESPN's record names no team so far, so `team_id` is `NA` on
every row. ESPN keeps no history, so nothing before the first snapshot
(December 16, 2026) can be filled in. Needs the 'arrow' package.

## Usage

``` r
load_wnba_coaches(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_wnba_coaches` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_coaches>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's calendar year. Published
  coverage starts at 2026. Pass `seasons = TRUE` for every published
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

Returns a `wehoop_data` tibble with one row per coach and snapshot date.
With both `dbConnection` and `tablename`, it writes the table to the
database and returns `NULL`.

|  |  |  |
|----|----|----|
| col_name | types | description |
| as_of_date | Date | Day of the snapshot (Date, UTC). Every coach repeats on every snapshot, so filter to one as_of_date for the current list. |
| league | character | League code ("wnba" on every row). |
| season | integer | Season of the snapshot, the calendar year. |
| coach_id | integer | ESPN coach id. |
| first_name | character | Coach's first name. |
| last_name | character | Coach's last name. |
| team_id | integer | ESPN team id of the team they coach; NA on every row so far, because ESPN's coach record for this league names no team. Use coach_id. |
| experience | integer | Years of head-coaching experience as ESPN lists it; NA on most rows. |

## See also

Other WNBA loader functions:
[`load_wnba_game_on_off()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_on_off.md),
[`load_wnba_game_player_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_player_splits.md),
[`load_wnba_game_stints()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_stints.md),
[`load_wnba_game_team_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_team_splits.md),
[`load_wnba_game_units()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_units.md),
[`load_wnba_injuries()`](https://wehoop.sportsdataverse.org/reference/load_wnba_injuries.md),
[`load_wnba_official_seasons()`](https://wehoop.sportsdataverse.org/reference/load_wnba_official_seasons.md),
[`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md),
[`load_wnba_percentiles()`](https://wehoop.sportsdataverse.org/reference/load_wnba_percentiles.md),
[`load_wnba_shot_lineups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_lineups.md)

## Examples

``` r
# \donttest{
  try(load_wnba_coaches(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 208 × 8
#>    as_of_date league season coach_id first_name last_name team_id experience
#>    <date>     <chr>   <int>    <int> <chr>      <chr>       <int>      <int>
#>  1 2026-12-16 wnba     2026       14 Becky      Hammon         NA         NA
#>  2 2026-12-16 wnba     2026     1118 Sandy      Brondello      NA         NA
#>  3 2026-12-16 wnba     2026    52061 Sydney     Johnson        NA         NA
#>  4 2026-12-16 wnba     2026    52063 Jose       Fernandez      NA         NA
#>  5 2026-12-16 wnba     2026  2064590 Natalie    Nakase         NA         NA
#>  6 2026-12-16 wnba     2026  2233263 Tyler      Marsh          NA         NA
#>  7 2026-12-16 wnba     2026  2354148 Cheryl     Reeve          NA         NA
#>  8 2026-12-16 wnba     2026  2497107 Karl       Smesko         NA         NA
#>  9 2026-12-16 wnba     2026  2613450 Nate       Tibbetts       NA         NA
#> 10 2026-12-16 wnba     2026  3026461 James      Wade           NA         NA
#> # ℹ 198 more rows
# }
```
