# **Load the daily ESPN WNBA injury lists**

Loads the `espn_wnba_injuries` release: daily snapshots of ESPN's WNBA
injury list, one row per injured player per snapshot date
(`as_of_date`), with the status, the injury and the expected return. A
player still on the list repeats on every date, so filter to the latest
`as_of_date` for the current list. ESPN lists the present only, so
nothing before the first snapshot (September 8, 2026) can be filled in.
Needs the 'arrow' package.

## Usage

``` r
load_wnba_injuries(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `espn_wnba_injuries` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_injuries>.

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

Returns a `wehoop_data` tibble with one row per player and snapshot
date. With both `dbConnection` and `tablename`, it writes the table to
the database and returns `NULL`.

|  |  |  |
|----|----|----|
| col_name | types | description |
| as_of_date | Date | UTC date the snapshot was taken. ESPN reports current state only, so the file stacks one snapshot per day (a rerun replaces that day's rows). |
| league | character | League code ("wnba" on every row). |
| season | integer | Season ESPN's injuries payload reports, the calendar year. |
| team_id | integer | ESPN team id (joins to the ESPN roster and schedule assets). |
| team_display_name | character | Team's full display name on ESPN (e.g. Dallas Wings). |
| injury_id | integer | ESPN identifier of the injury record. |
| athlete_id | integer | ESPN athlete id, recovered from the player-card link (or the headshot URL) because ESPN omits athlete.id on this endpoint. |
| athlete_display_name | character | Athlete's full name on ESPN. |
| athlete_short_name | character | Athlete's short name on ESPN (e.g. K. Plum). |
| athlete_position | character | Position abbreviation (e.g. G, F). |
| athlete_position_name | character | Position name (e.g. Guard). |
| status | character | Injury status as displayed (e.g. Out, Day-To-Day). |
| injury_date | character | Date and time ESPN gives the injury record, ISO 8601 in UTC (e.g. 2026-09-08T20:42Z); can be long before as_of_date. |
| type_id | integer | ESPN identifier of the injury status type. |
| type_name | character | ESPN constant naming the injury status (e.g. INJURY_STATUS_OUT). |
| type_abbreviation | character | Injury status abbreviation (e.g. O, DD). |
| type_description | character | Injury status in words, mostly lower case (e.g. out, day-to-day). |
| detail_type | character | Body part or reason from ESPN's details object (e.g. Knee, Coach's Decision). |
| detail_location | character | Body region of the injury; NA in every WNBA row published so far. |
| detail_detail | character | Finer detail of the injury (e.g. Surgery, Sprain); NA on most rows. |
| detail_side | character | Side of the body injured (Left, Right or Not Specified); NA when not given. |
| detail_return_date | character | Expected return date as ESPN lists it, a YYYY-MM-DD string. |
| detail_fantasy_status | character | Fantasy-game status label (e.g. GTD, OUT, OFS). |
| short_comment | character | Short news note on the injury. |
| long_comment | character | Longer news note on the injury. |
| source_id | integer | ESPN identifier of the injury record's source. |
| source_description | character | Where ESPN's injury record came from (e.g. basic/manual). |

## See also

Other WNBA loader functions:
[`load_wnba_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wnba_coaches.md),
[`load_wnba_game_on_off()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_on_off.md),
[`load_wnba_game_player_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_player_splits.md),
[`load_wnba_game_stints()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_stints.md),
[`load_wnba_game_team_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_team_splits.md),
[`load_wnba_game_units()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_units.md),
[`load_wnba_official_seasons()`](https://wehoop.sportsdataverse.org/reference/load_wnba_official_seasons.md),
[`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md),
[`load_wnba_percentiles()`](https://wehoop.sportsdataverse.org/reference/load_wnba_percentiles.md),
[`load_wnba_shot_lineups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_lineups.md)

## Examples

``` r
# \donttest{
  try(load_wnba_injuries(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 5,046 × 27
#>    as_of_date league season team_id team_display_name  injury_id athlete_id
#>    <date>     <chr>   <int>   <int> <chr>                  <int>      <int>
#>  1 2026-09-08 wnba     2026       3 Dallas Wings           35576    4433790
#>  2 2026-09-08 wnba     2026       3 Dallas Wings           34927    5345473
#>  3 2026-09-08 wnba     2026       6 Los Angeles Sparks     36191    4597509
#>  4 2026-09-08 wnba     2026       8 Minnesota Lynx         36335    4398938
#>  5 2026-09-08 wnba     2026       8 Minnesota Lynx         35933    4873358
#>  6 2026-09-08 wnba     2026       8 Minnesota Lynx         36203    5208984
#>  7 2026-09-08 wnba     2026       9 New York Liberty       51120    4281929
#>  8 2026-09-08 wnba     2026      11 Phoenix Mercury        36195    2998938
#>  9 2026-09-08 wnba     2026      11 Phoenix Mercury        36225    3065570
#> 10 2026-09-08 wnba     2026      11 Phoenix Mercury        33060    3906769
#> # ℹ 5,036 more rows
#> # ℹ 20 more variables: athlete_display_name <chr>, athlete_short_name <chr>,
#> #   athlete_position <chr>, athlete_position_name <chr>, status <chr>,
#> #   injury_date <chr>, type_id <int>, type_name <chr>, type_abbreviation <chr>,
#> #   type_description <chr>, detail_type <chr>, detail_location <chr>,
#> #   detail_detail <chr>, detail_side <chr>, detail_return_date <chr>,
#> #   detail_fantasy_status <chr>, short_comment <chr>, long_comment <chr>, …
# }
```
