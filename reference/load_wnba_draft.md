# **Load cleaned WNBA play-by-play from the data repo**

helper that loads multiple seasons from the data repo either into memory
or writes it into a db using some forwarded arguments in the dots

helper that loads multiple seasons from the data repo either into memory
or writes it into a db using some forwarded arguments in the dots

helper that loads multiple seasons from the data repo either into memory
or writes it into a db using some forwarded arguments in the dots

helper that loads multiple seasons from the data repo either into memory
or writes it into a db using some forwarded arguments in the dots

`load_wnba_rosters_manifest()` returns the per-season manifest CSV
(`season`, `row_count`, `generated_at_utc`, `source_endpoint`) for the
rosters release tag without downloading any season's full data.

`load_wnba_player_stats_manifest()` returns the per-season manifest CSV
(`season`, `row_count`, `generated_at_utc`, `source_endpoint`) for the
player season stats release tag without downloading any season's full
data.

`load_wnba_team_stats_manifest()` returns the per-season manifest CSV
(`season`, `row_count`, `generated_at_utc`, `source_endpoint`) for the
team season stats release tag without downloading any season's full
data.

`load_wnba_standings_manifest()` returns the per-season manifest CSV
(`season`, `row_count`, `generated_at_utc`, `source_endpoint`) for the
standings release tag without downloading any season's full data.

`load_wnba_draft_manifest()` returns the per-season manifest CSV
(`season`, `row_count`, `generated_at_utc`, `source_endpoint`) for the
draft release tag without downloading any season's full data.

`load_wnba_shots_manifest()` returns the per-season manifest CSV
(`season`, `row_count`, `generated_at_utc`, `source_endpoint`) for the
shots release tag without downloading any season's full data.

`load_wnba_game_rosters_manifest()` returns the per-season manifest CSV
(`season`, `row_count`, `generated_at_utc`, `source_endpoint`) for the
game rosters release tag without downloading any season's full data.

`load_wnba_officials_manifest()` returns the per-season manifest CSV
(`season`, `row_count`, `generated_at_utc`, `source_endpoint`) for the
officials release tag without downloading any season's full data.

Loads season-level WNBA team rosters scraped from ESPN. One row per
athlete-team-season triple. ESPN serves only current rosters, so past
seasons are built from its box scores: a row per team and player listed
for at least one game, with `age`, `experience_years` and the `status_*`
columns `NA`. `roster_source` marks those rows
(`"derived_from_box_scores"`); the 2024 to 2026 files lack that column
(2024 and 2025 are box-score rosters too). Backed by the
`wehoop-wnba-data` pipeline that reads raw JSONs from `wehoop-wnba-raw`
and publishes parquet/rds artifacts to the `espn_wnba_rosters` release
tag.

Loads season-level WNBA player statistics scraped from ESPN. One row per
athlete-team-season-statistic-grouping. Backed by the `wehoop-wnba-data`
pipeline that reads raw JSONs from `wehoop-wnba-raw` and publishes
parquet/rds artifacts to the `espn_wnba_player_season_stats` release
tag.

Loads season-level WNBA team statistics scraped from ESPN. One row per
team-season-statistic-grouping. Backed by the `wehoop-wnba-data`
pipeline that reads raw JSONs from `wehoop-wnba-raw` and publishes
parquet/rds artifacts to the `espn_wnba_team_season_stats` release tag.

Loads season-level WNBA standings scraped from ESPN. One row per
team-season. Backed by the `wehoop-wnba-data` pipeline that reads raw
JSONs from `wehoop-wnba-raw` and publishes parquet/rds artifacts to the
`espn_wnba_standings` release tag.

Loads season-level WNBA draft picks scraped from ESPN. One row per pick.
Backed by the `wehoop-wnba-data` pipeline that reads raw JSONs from
`wehoop-wnba-raw` and publishes parquet/rds artifacts to the
`espn_wnba_draft` release tag.

Loads shot events parsed from ESPN WNBA play-by-play feeds. One row per
shot attempt (made or missed), with court coordinates and shot metadata.
Backed by the `wehoop-wnba-data` pipeline that reads raw JSONs from
`wehoop-wnba-raw` and publishes parquet/rds artifacts to the
`espn_wnba_shots` release tag.

Loads per-game rosters scraped from ESPN WNBA box scores. One row per
athlete-team-game triple, with athlete identifiers, jersey, position,
starter flag, and DNP status. Backed by the `wehoop-wnba-data` pipeline
that reads raw JSONs from `wehoop-wnba-raw` and publishes parquet/rds
artifacts to the `espn_wnba_game_rosters` release tag.

Loads game-level officials data scraped from ESPN WNBA summary feeds.
One row per official-game pair. Backed by the `wehoop-wnba-data`
pipeline that reads raw JSONs from `wehoop-wnba-raw` and publishes
parquet/rds artifacts to the `espn_wnba_officials` release tag.

Loads ESPN WNBA athlete core records – identity and biographical fields,
one row per athlete who appeared in the season. Backed by the
`wehoop-wnba-data` pipeline that reads raw JSONs from `wehoop-wnba-raw`
and publishes parquet/rds artifacts to the `espn_wnba_player_core`
release tag.

This is the only source of athlete bio in the pipeline: the player
season stats payload carries no identity at all – not even the athlete
id.

Two properties of the source are worth knowing before joining:

- `current_team_id` is the athlete's CURRENT team, not their team in the
  requested season. Season team lives in `load_wnba_player_box()` /
  `load_wnba_player_stats()`.

- Bio (height / weight / jersey) is a current snapshot that ESPN
  overwrites in place; it is not era-correct for a historical season.
  The season dimension here is participation, not the bio's vintage.

Field coverage is era-dependent by nature – headshots exist only for
modern players, while college and date of birth thin out the other way.

## Usage

``` r
load_wnba_pbp(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_wnba_team_box(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_wnba_player_box(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_wnba_schedule(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_wnba_rosters_manifest()

load_wnba_player_stats_manifest()

load_wnba_team_stats_manifest()

load_wnba_standings_manifest()

load_wnba_draft_manifest()

load_wnba_shots_manifest()

load_wnba_game_rosters_manifest()

load_wnba_officials_manifest()

load_wnba_rosters(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_wnba_player_stats(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_wnba_team_stats(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_wnba_standings(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_wnba_draft(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_wnba_shots(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_wnba_game_rosters(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_wnba_officials(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)

load_wnba_player_core(
  seasons = most_recent_wnba_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_pbp>

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_team_boxscores>

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_player_boxscores>

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_schedules>

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_rosters>

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_player_season_stats>

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_team_season_stats>

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_standings>

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_draft>

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_shots>

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_game_rosters>

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_officials>

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/espn_wnba_player_core>

## Arguments

- seasons:

  A vector of 4-digit years associated with given WNBA seasons, or
  `TRUE` for every published season. Each loader accepts only the
  seasons its release tag publishes (any other season is an error):

  - `load_wnba_pbp()`, `load_wnba_player_box()`,
    `load_wnba_standings()`, `load_wnba_shots()`,
    `load_wnba_game_rosters()`, `load_wnba_player_core()`,
    `load_wnba_rosters()`: 2002 onward.

  - `load_wnba_team_box()`, `load_wnba_officials()`: 2003 onward.

  - `load_wnba_schedule()`, `load_wnba_team_stats()`,
    `load_wnba_player_stats()`: 1997 onward. ESPN has no Sacramento
    Monarchs team stats in any season.

  - `load_wnba_draft()`: 2018 onward. ESPN has no earlier drafts;
    [`load_wnba_stats_draft()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md)
    has 1997 onward, keyed on WNBA Stats ids.

  For rosters before 2002,
  [`load_wnba_stats_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md)
  has 1997 onward, keyed on WNBA Stats ids, and
  [`load_wnba_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_crosswalk.md)
  maps those ids to ESPN `athlete_id`.

  The upper bound is
  [`most_recent_wnba_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wnba_season.md).
  When `seasons` is left at its default and that season's file is not
  published yet, the loader reads the newest published season instead,
  with a message. An explicit request for an unpublished season is kept
  as asked: the read warns and returns an empty frame. ESPN join ids are
  integer: `game_id` in `load_wnba_game_rosters()` and
  `load_wnba_officials()`, `athlete_id` in `load_wnba_rosters()` (the
  release publishes them as character).

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the player core table within the database

## Value

A dataframe with the columns documented below:

|  |  |
|----|----|
| col_name | description |
| shooting_play | Logical value (TRUE/FALSE) indicating whether the play was a shooting play |
| sequence_number | Sequence number is supposed to represent a shot-possession, examine the last two numbers to see if there are multiple events that occur within the same shot-possession. A shot-possession is basically any sequence of plays until there is a shot, change in possession, and probably things like technical fouls and the like. So as soon as a shot goes up, a new sequence starts regardless, even if the shooting team retains possession via offensive or deadball rebound. The first portion of the number is usually time related (i.e. the numeric representation of when the sequence started, from a seconds remaining in the period perspective or so) |
| period_display_value | Long form of period (1st quarter, 2nd Quarter, OT, etc.) |
| period_number | The numeric period of play in the game |
| home_score | Home score after the play. Rebuilt from the scoring plays in feed order when that reaches the official final (score_source 'rebuilt', or 'patched' where points the feed is missing were filled in from ESPN's scores), otherwise ESPN's per-play value (score_source 'espn') |
| coordinate_x | The entire scale is a rectangle of size 25x47, intended as a half-court representation of the basketball court (i.e. on the side of the offense), with each coordinate unit representing a foot. It appears that the basket is roughly represented as the (25, 0) point. This is a nonsensical definition when considering that the basket overhangs the court, with the backboard aligned 48 inches from the baseline, then the center of the hoop being roughly 11 inches from there. This is an idiosyncrasy of either sensor placement or software and data entry. Use your best judgment in making your charts, I think you will find that making some translations will be helpful. |
| coordinate_y |  |
| scoring_play | Logical value (TRUE/FALSE) indicating whether the play was a play on which the offense scored |
| clock_display_value | Time left within the period |
| team_id | Unique team identification number for the offensive team |
| type_id | Unique play type identification number |
| type_text | Play type text description, passed through verbatim from ESPN. Note: ESPN labels the free-throw play TYPE "MadeFreeThrow" for made AND missed free throws; filter makes vs. misses with `scoring_play` (TRUE = made), not `type_text` |
| away_score | Away score after the play. Rebuilt from the scoring plays in feed order when that reaches the official final (score_source 'rebuilt', or 'patched' where points the feed is missing were filled in from ESPN's scores), otherwise ESPN's per-play value (score_source 'espn') |
| id | Unique play identification number |
| text | Text description of the play |
| score_value | The points value of the shot taken (1 / 2 / 3). Set to the attempt's value even on misses (a missed free throw still carries 1); use `scoring_play` to identify points actually scored |
| participants_0_athlete_id | Unique player identification number |
| participants_1_athlete_id | Unique player identification number |
| participants_2_athlete_id | Unique player identification number |
| type_abbreviation | Play type abbreviation |
| season | Season of the game |
| season_type | Season type of the game, 1 is pre-season, 2 is regular season, 3 is post-season, 4 is off-season |
| away_team_id | Unique away team identification number |
| away_team_name | Away team name |
| away_team_mascot | Away team mascot |
| away_team_abbrev | Text abbreviation for the away team |
| away_team_name_alt | Alternate versions of the away team abbreviation |
| home_team_id | Unique home team identification number |
| home_team_name | home team name |
| home_team_mascot | home team mascot |
| home_team_abbrev | Text abbreviation for the home team |
| home_team_name_alt | Alternate versions of the home team abbreviation |
| home_team_spread | Home team's expected margin from the line, the negative of game_spread |
| game_spread | Home team's point spread, negative when the home team is favored. NA where ESPN published no line: every 2026 game has one, and many earlier seasons have none |
| home_favorite | Logical (TRUE/FALSE) indicating whether the home team is favored |
| clock_minutes | Clock minutes split from seconds for developer convenience |
| clock_seconds | Clock seconds split from minutes for developer convenience |
| half | Half of the game |
| lag_half | A lag column on the half |
| lead_half | A lead column on the half |
| game_play_number | Game play number |
| game_id | Unique identifier for the game event |
| score_source | Where this game's home_score/away_score come from: 'rebuilt' (summed from the scoring plays and equal to the official final on the last play), 'patched' (the feed is missing scoring plays and ESPN's scores fall somewhere: the same sum plus the missing points, placed where ESPN's scores show them, so it never falls) or 'espn' (ESPN's per-play values, kept for every other game). Absent from seasons published before the repair |

Returns a tibble

Returns a tibble

Returns a tibble

Returns a `wehoop_data` tibble with one row per athlete-team-season.

Returns a `wehoop_data` tibble of player season stats.

Returns a `wehoop_data` tibble of team season stats.

Columns as documented in the shared
[basketball_load_wbb_team_stats_schema](https://wehoop.sportsdataverse.org/reference/basketball_load_wbb_team_stats_schema.md)
table.

Returns a `wehoop_data` tibble of team standings.

Columns as documented in the shared
[basketball_load_wbb_standings_schema](https://wehoop.sportsdataverse.org/reference/basketball_load_wbb_standings_schema.md)
table.

Returns a `wehoop_data` tibble of WNBA draft picks.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season identifier (4-digit year or 'YYYY-YY' string). |
| round | integer | Tournament / playoff round. |
| pick | integer | Pick. |
| overall | integer | Overall. |
| team_id | character | Unique team identifier. |
| team_display_name | character | Full team display name. |
| athlete_id | character | Unique athlete identifier (ESPN). |
| athlete_display_name | character | Athlete display name (full). |
| athlete_position | character | Athlete position. |
| college_id | character | Unique identifier for college. |
| college_name | character | College name. |

Returns a `wehoop_data` tibble with one row per shot attempt.

Columns as documented in the shared
[basketball_load_wbb_shots_schema](https://wehoop.sportsdataverse.org/reference/basketball_load_wbb_shots_schema.md)
table.

Returns a `wehoop_data` tibble with one row per athlete-team-game.

Columns as documented in the shared
[basketball_load_wbb_game_rosters_schema](https://wehoop.sportsdataverse.org/reference/basketball_load_wbb_game_rosters_schema.md)
table.

Returns a `wehoop_data` tibble with one row per official-game pair.

Columns as documented in the shared
[basketball_load_wbb_officials_schema](https://wehoop.sportsdataverse.org/reference/basketball_load_wbb_officials_schema.md)
table.

Returns a `wehoop_data` tibble of athlete core records.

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
[`load_wnba_percentiles()`](https://wehoop.sportsdataverse.org/reference/load_wnba_percentiles.md),
[`load_wnba_shot_lineups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_lineups.md)

## Examples

``` r
# \donttest{
  # A season of this table is a multi-MB download, so the example runs interactively only.
  try(load_wnba_pbp())
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 144,783 × 170
#>    game_play_number id        sequence_number type_id type_text text  away_score
#>               <int> <chr>               <int>   <int> <chr>     <chr>      <int>
#>  1                1 40191831…               4     615 "Jumpbal… "Ang…          0
#>  2                2 40191831…               7      62 "Bad Pas… "Jor…          0
#>  3                3 40191831…              10      63 "Lost Ba… "Tif…          0
#>  4                4 40191831…              12     144 "Driving… "Ver…          0
#>  5                5 40191831…              14     155 "Defensi… "Kai…          0
#>  6                6 40191831…              15     121 "Fade Aw… "Ver…          0
#>  7                7 40191831…              16     110 "Driving… "Gab…          0
#>  8                8 40191831…              18     156 "Offensi… "Dre…          0
#>  9                9 40191831…              20      92 "Jump Sh… "Rhy…          0
#> 10               10 40191831…              21     155 "Defensi… "Gab…          0
#> # ℹ 144,773 more rows
#> # ℹ 163 more variables: home_score <int>, period_number <int>,
#> #   period_display_value <chr>, clock_display_value <chr>, scoring_play <lgl>,
#> #   score_value <int>, team_id <int>, athlete_id_1 <int>, athlete_id_2 <int>,
#> #   athlete_id_3 <int>, wallclock <chr>, shooting_play <lgl>,
#> #   coordinate_x_raw <dbl>, coordinate_y_raw <dbl>, points_attempted <int>,
#> #   short_description <chr>, game_id <int>, season <int>, season_type <int>, …
# }
# \donttest{
  # Interactive only: this help page documents a dozen loaders, and each downloads a file.
  try(load_wnba_team_box())
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 710 × 88
#>      game_id season season_type game_date  game_date_time      team_id team_uid 
#>        <int>  <int>       <int> <date>     <dttm>                <int> <chr>    
#>  1 401918311   2026           3 2026-10-31 2026-10-31 20:00:00      20 s:40~l:5…
#>  2 401918311   2026           3 2026-10-31 2026-10-31 20:00:00  129689 s:40~l:5…
#>  3 401918310   2026           3 2026-10-29 2026-10-29 12:30:00  129689 s:40~l:5…
#>  4 401918310   2026           3 2026-10-29 2026-10-29 12:30:00      20 s:40~l:5…
#>  5 401918309   2026           3 2026-10-26 2026-10-26 20:00:00      20 s:40~l:5…
#>  6 401918309   2026           3 2026-10-26 2026-10-26 20:00:00  129689 s:40~l:5…
#>  7 401918308   2026           3 2026-10-24 2026-10-24 13:00:00  129689 s:40~l:5…
#>  8 401918308   2026           3 2026-10-24 2026-10-24 13:00:00      20 s:40~l:5…
#>  9 401918307   2026           3 2026-10-21 2026-10-21 20:00:00  129689 s:40~l:5…
#> 10 401918307   2026           3 2026-10-21 2026-10-21 20:00:00      20 s:40~l:5…
#> # ℹ 700 more rows
#> # ℹ 81 more variables: team_slug <chr>, team_location <chr>, team_name <chr>,
#> #   team_abbreviation <chr>, team_display_name <chr>,
#> #   team_short_display_name <chr>, team_color <chr>,
#> #   team_alternate_color <chr>, team_logo <chr>, team_home_away <chr>,
#> #   team_score <int>, team_winner <lgl>, assists <int>, blocks <int>,
#> #   defensive_rebounds <int>, fast_break_points <chr>, field_goal_pct <dbl>, …
# }
# \donttest{
  # Interactive only: this help page documents a dozen loaders, and each downloads a file.
  try(load_wnba_player_box())
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 8,620 × 68
#>      game_id season season_type game_date  game_date_time      athlete_id
#>        <int>  <int>       <int> <date>     <dttm>                   <int>
#>  1 401918311   2026           3 2026-10-31 2026-10-31 20:00:00    4398915
#>  2 401918311   2026           3 2026-10-31 2026-10-31 20:00:00    4433402
#>  3 401918311   2026           3 2026-10-31 2026-10-31 20:00:00    3058901
#>  4 401918311   2026           3 2026-10-31 2026-10-31 20:00:00    3142250
#>  5 401918311   2026           3 2026-10-31 2026-10-31 20:00:00    4398674
#>  6 401918311   2026           3 2026-10-31 2026-10-31 20:00:00        869
#>  7 401918311   2026           3 2026-10-31 2026-10-31 20:00:00    5208983
#>  8 401918311   2026           3 2026-10-31 2026-10-31 20:00:00    5017721
#>  9 401918311   2026           3 2026-10-31 2026-10-31 20:00:00    5108587
#> 10 401918311   2026           3 2026-10-31 2026-10-31 20:00:00    3058893
#> # ℹ 8,610 more rows
#> # ℹ 62 more variables: athlete_display_name <chr>, team_id <int>,
#> #   team_name <chr>, team_location <chr>, team_short_display_name <chr>,
#> #   minutes <dbl>, field_goals_made <int>, field_goals_attempted <int>,
#> #   three_point_field_goals_made <int>,
#> #   three_point_field_goals_attempted <int>, free_throws_made <int>,
#> #   free_throws_attempted <int>, offensive_rebounds <int>, …
# }
# \donttest{
  # Interactive only: this help page documents a dozen loaders, and each downloads a file.
  try(load_wnba_schedule())
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 356 × 79
#>         id uid   date  attendance time_valid neutral_site play_by_play_available
#>      <int> <chr> <chr>      <dbl> <lgl>      <lgl>        <lgl>                 
#>  1  4.02e8 s:40… 2026…      18064 TRUE       FALSE        TRUE                  
#>  2  4.02e8 s:40… 2026…      17099 TRUE       FALSE        TRUE                  
#>  3  4.02e8 s:40… 2026…      18064 TRUE       FALSE        TRUE                  
#>  4  4.02e8 s:40… 2026…      17099 TRUE       FALSE        TRUE                  
#>  5  4.02e8 s:40… 2026…      17099 TRUE       FALSE        TRUE                  
#>  6  4.02e8 s:40… 2026…      18064 TRUE       FALSE        TRUE                  
#>  7  4.02e8 s:40… 2026…      18064 TRUE       FALSE        TRUE                  
#>  8  4.02e8 s:40… 2026…      10218 TRUE       FALSE        TRUE                  
#>  9  4.02e8 s:40… 2026…      17991 TRUE       FALSE        TRUE                  
#> 10  4.02e8 s:40… 2026…      18064 TRUE       FALSE        TRUE                  
#> # ℹ 346 more rows
#> # ℹ 72 more variables: recent <lgl>, start_date <chr>, broadcast <chr>,
#> #   notes_type <chr>, notes_headline <chr>, broadcast_market <chr>,
#> #   broadcast_name <chr>, type_id <int>, type_abbreviation <chr>,
#> #   venue_id <int>, venue_full_name <chr>, venue_address_city <chr>,
#> #   venue_address_state <chr>, venue_indoor <lgl>, status_clock <dbl>,
#> #   status_display_clock <chr>, status_period <dbl>, status_type_id <int>, …
# }
# \donttest{
  # Interactive only: this help page documents a dozen loaders, and each downloads a file.
  try(load_wnba_rosters(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 221 × 36
#>    season team_id team_slug team_abbreviation team_display_name
#>     <int>   <int> <chr>     <chr>             <chr>            
#>  1   2026      11 NA        PHX               Phoenix Mercury  
#>  2   2026      11 NA        PHX               Phoenix Mercury  
#>  3   2026      11 NA        PHX               Phoenix Mercury  
#>  4   2026      11 NA        PHX               Phoenix Mercury  
#>  5   2026      11 NA        PHX               Phoenix Mercury  
#>  6   2026      11 NA        PHX               Phoenix Mercury  
#>  7   2026      11 NA        PHX               Phoenix Mercury  
#>  8   2026      11 NA        PHX               Phoenix Mercury  
#>  9   2026      11 NA        PHX               Phoenix Mercury  
#> 10   2026      11 NA        PHX               Phoenix Mercury  
#> # ℹ 211 more rows
#> # ℹ 31 more variables: team_short_display_name <chr>, team_color <chr>,
#> #   team_alternate_color <chr>, team_logo <chr>, athlete_id <int>, uid <chr>,
#> #   guid <chr>, full_name <chr>, display_name <chr>, short_name <chr>,
#> #   first_name <chr>, last_name <chr>, jersey <chr>,
#> #   position_abbreviation <chr>, position_name <chr>, position_id <chr>,
#> #   height <chr>, weight <chr>, age <chr>, date_of_birth <chr>, …
# }
# \donttest{
  # Interactive only: this help page documents a dozen loaders, and each downloads a file.
  try(load_wnba_player_stats(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 13,135 × 16
#>    season athlete_id athlete_display_name athlete_first_name athlete_last_name
#>     <int>      <int> <chr>                <chr>              <chr>            
#>  1   2026       1054 Tiffany Hayes        Tiffany            Hayes            
#>  2   2026       1054 Tiffany Hayes        Tiffany            Hayes            
#>  3   2026       1054 Tiffany Hayes        Tiffany            Hayes            
#>  4   2026       1054 Tiffany Hayes        Tiffany            Hayes            
#>  5   2026       1054 Tiffany Hayes        Tiffany            Hayes            
#>  6   2026       1054 Tiffany Hayes        Tiffany            Hayes            
#>  7   2026       1054 Tiffany Hayes        Tiffany            Hayes            
#>  8   2026       1054 Tiffany Hayes        Tiffany            Hayes            
#>  9   2026       1054 Tiffany Hayes        Tiffany            Hayes            
#> 10   2026       1054 Tiffany Hayes        Tiffany            Hayes            
#> # ℹ 13,125 more rows
#> # ℹ 11 more variables: athlete_position_abbreviation <chr>,
#> #   athlete_jersey <chr>, team_id <int>, team_display_name <chr>,
#> #   category <chr>, stat_label <chr>, stat_name <chr>, stat_display_name <chr>,
#> #   stat_description <chr>, display_value <chr>, value <dbl>
# }
# \donttest{
  # Interactive only: this help page documents a dozen loaders, and each downloads a file.
  try(load_wnba_team_stats(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 675 × 16
#>    season team_id team_slug team_abbreviation team_display_name
#>     <int>   <int> <chr>     <chr>             <chr>            
#>  1   2026      11 NA        PHX               Phoenix Mercury  
#>  2   2026      11 NA        PHX               Phoenix Mercury  
#>  3   2026      11 NA        PHX               Phoenix Mercury  
#>  4   2026      11 NA        PHX               Phoenix Mercury  
#>  5   2026      11 NA        PHX               Phoenix Mercury  
#>  6   2026      11 NA        PHX               Phoenix Mercury  
#>  7   2026      11 NA        PHX               Phoenix Mercury  
#>  8   2026      11 NA        PHX               Phoenix Mercury  
#>  9   2026      11 NA        PHX               Phoenix Mercury  
#> 10   2026      11 NA        PHX               Phoenix Mercury  
#> # ℹ 665 more rows
#> # ℹ 11 more variables: team_short_display_name <chr>, team_color <chr>,
#> #   team_alternate_color <chr>, team_logo <chr>, category <chr>,
#> #   stat_label <chr>, stat_name <chr>, stat_display_name <chr>,
#> #   stat_description <chr>, display_value <chr>, value <dbl>
# }
# \donttest{
  try(load_wnba_standings(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 345 × 24
#>    season group_id group_name        group_abbreviation group_short_name team_id
#>     <int> <chr>    <chr>             <chr>              <chr>              <int>
#>  1   2026 1        Eastern Conferen… E                  NA                    20
#>  2   2026 1        Eastern Conferen… E                  NA                    20
#>  3   2026 1        Eastern Conferen… E                  NA                    20
#>  4   2026 1        Eastern Conferen… E                  NA                    20
#>  5   2026 1        Eastern Conferen… E                  NA                    20
#>  6   2026 1        Eastern Conferen… E                  NA                    20
#>  7   2026 1        Eastern Conferen… E                  NA                    20
#>  8   2026 1        Eastern Conferen… E                  NA                    20
#>  9   2026 1        Eastern Conferen… E                  NA                    20
#> 10   2026 1        Eastern Conferen… E                  NA                    20
#> # ℹ 335 more rows
#> # ℹ 18 more variables: team_uid <chr>, team_slug <chr>, team_location <chr>,
#> #   team_name <chr>, team_abbreviation <chr>, team_display_name <chr>,
#> #   team_short_display_name <chr>, team_color <chr>,
#> #   team_alternate_color <chr>, team_logo <chr>, stat_name <chr>,
#> #   stat_display_name <chr>, stat_short_display_name <chr>,
#> #   stat_description <chr>, stat_abbreviation <chr>, stat_type <chr>, …
# }
# \donttest{
  try(load_wnba_draft(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 45 × 35
#>    season round round_display_name  pick overall_pick pick_traded pick_notes    
#>     <int> <int> <chr>              <int>        <int> <chr>       <chr>         
#>  1   2026     1 NA                     1            1 FALSE       NA            
#>  2   2026     1 NA                     2            2 TRUE        Pick acquired…
#>  3   2026     1 NA                     3            3 TRUE        Pick acquired…
#>  4   2026     1 NA                     4            4 FALSE       NA            
#>  5   2026     1 NA                     5            5 TRUE        Pick acquired…
#>  6   2026     1 NA                     6            6 FALSE       NA            
#>  7   2026     1 NA                     7            7 FALSE       NA            
#>  8   2026     1 NA                     8            8 TRUE        Player rights…
#>  9   2026     1 NA                     9            9 TRUE        Pick acquired…
#> 10   2026     1 NA                    10           10 FALSE       NA            
#> # ℹ 35 more rows
#> # ℹ 28 more variables: athlete_id <int>, athlete_uid <chr>, athlete_guid <chr>,
#> #   athlete_first_name <chr>, athlete_last_name <chr>, athlete_full_name <chr>,
#> #   athlete_display_name <chr>, athlete_short_name <chr>, athlete_height <chr>,
#> #   athlete_weight <chr>, athlete_position_abbreviation <chr>,
#> #   athlete_position_name <chr>, athlete_headshot_href <chr>, college_id <int>,
#> #   college_name <chr>, college_short_name <chr>, college_abbreviation <chr>, …
# }
# \donttest{
  # Interactive only: this help page documents a dozen loaders, and each downloads a file.
  try(load_wnba_shots(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 63,449 × 20
#>      game_id season period_number clock_display_value team_id athlete_id_1
#>        <int>  <int>         <int> <chr>                 <int>        <int>
#>  1 401918311   2026             1 9:44                     20      3058901
#>  2 401918311   2026             1 9:18                 129689      4398935
#>  3 401918311   2026             1 9:04                     20      4433402
#>  4 401918311   2026             1 8:53                     20      4398674
#>  5 401918311   2026             1 8:27                 129689      2590093
#>  6 401918311   2026             1 7:45                 129689      3142328
#>  7 401918311   2026             1 7:22                     20      3142250
#>  8 401918311   2026             1 7:18                     20      4398674
#>  9 401918311   2026             1 7:01                 129689      4065780
#> 10 401918311   2026             1 6:47                     20      3142250
#> # ℹ 63,439 more rows
#> # ℹ 14 more variables: athlete_id_2 <int>, type_id <int>, type_text <chr>,
#> #   scoring_play <lgl>, score_value <int>, coordinate_x <dbl>,
#> #   coordinate_y <dbl>, coordinate_x_raw <dbl>, coordinate_y_raw <dbl>,
#> #   athlete_name_1 <chr>, athlete_name_2 <chr>, team_name <chr>,
#> #   team_mascot <chr>, team_abbrev <chr>
# }
# \donttest{
  # Interactive only: this help page documents a dozen loaders, and each downloads a file.
  try(load_wnba_game_rosters(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 8,620 × 22
#>    season   game_id team_id team_slug       team_abbreviation team_display_name
#>     <int>     <int>   <int> <chr>           <chr>             <chr>            
#>  1   2026 401856890      18 connecticut-sun CON               Connecticut Sun  
#>  2   2026 401856890      18 connecticut-sun CON               Connecticut Sun  
#>  3   2026 401856890      18 connecticut-sun CON               Connecticut Sun  
#>  4   2026 401856890      18 connecticut-sun CON               Connecticut Sun  
#>  5   2026 401856890      18 connecticut-sun CON               Connecticut Sun  
#>  6   2026 401856890      18 connecticut-sun CON               Connecticut Sun  
#>  7   2026 401856890      18 connecticut-sun CON               Connecticut Sun  
#>  8   2026 401856890      18 connecticut-sun CON               Connecticut Sun  
#>  9   2026 401856890      18 connecticut-sun CON               Connecticut Sun  
#> 10   2026 401856890      18 connecticut-sun CON               Connecticut Sun  
#> # ℹ 8,610 more rows
#> # ℹ 16 more variables: home_away <chr>, athlete_id <int>, athlete_uid <chr>,
#> #   athlete_guid <chr>, athlete_display_name <chr>, athlete_short_name <chr>,
#> #   athlete_first_name <chr>, athlete_last_name <chr>, athlete_jersey <chr>,
#> #   athlete_position <chr>, athlete_headshot <chr>, starter <lgl>,
#> #   did_not_play <lgl>, active <lgl>, ejected <lgl>, reason <chr>
# }
# \donttest{
  # Interactive only: this help page documents a dozen loaders, and each downloads a file.
  try(load_wnba_officials(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 1,082 × 11
#>    season   game_id official_id official_uid official_full_name    
#>     <int>     <int>       <int> <chr>        <chr>                 
#>  1   2026 401856890       52042 NA           Roy Gulbeyan          
#>  2   2026 401856890     3951614 NA           Ryan Sassano          
#>  3   2026 401856890     4236122 NA           Tyler Mirkovich       
#>  4   2026 401856891       52044 NA           Fatou Cissoko-Stephens
#>  5   2026 401856891       52049 NA           Charles Watson        
#>  6   2026 401856891     4356548 NA           Clare Simmons         
#>  7   2026 401856892        1211 NA           Angelica Suffren      
#>  8   2026 401856892     5113092 NA           Sarah Williams        
#>  9   2026 401856892     5184398 NA           Josh Reed             
#> 10   2026 401856893        1183 NA           Tim Greene            
#> # ℹ 1,072 more rows
#> # ℹ 6 more variables: official_display_name <chr>, official_first_name <chr>,
#> #   official_last_name <chr>, official_order <int>, position_name <chr>,
#> #   position_display_name <chr>
# }
# \donttest{
  # Interactive only: this help page documents a dozen loaders, and each downloads a file.
  try(load_wnba_player_core(seasons = most_recent_wnba_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 245 × 36
#>    season athlete_id guid       uid   slug  type  first_name last_name full_name
#>     <int>      <int> <chr>      <chr> <chr> <chr> <chr>      <chr>     <chr>    
#>  1   2026        869 74bfe609-… s:40… dewa… bask… DeWanna    Bonner    DeWanna …
#>  2   2026        887 c74956ad-… s:40… sami… bask… Sami       Whitcomb  Sami Whi…
#>  3   2026        924 09609790-… s:40… alys… bask… Alysha     Clark     Alysha C…
#>  4   2026        981 1d736065-… s:40… cour… bask… Courtney   Vandersl… Courtney…
#>  5   2026       1054 026e19c6-… s:40… tiff… bask… Tiffany    Hayes     Tiffany …
#>  6   2026       1068 759b52cb-… s:40… nnek… bask… Nneka      Ogwumike  Nneka Og…
#>  7   2026       1107 5530f9d2-… s:40… shey… bask… Shey       Peddy     Shey Ped…
#>  8   2026    2284331 3f0f0fd1-… s:40… emma… bask… Emma       Cannon    Emma Can…
#>  9   2026    2327695 cea6f839-… s:40… rebe… bask… Rebekah    Gardner   Rebekah …
#> 10   2026    2490553 40e7dc87-… s:40… brit… bask… Brittney   Griner    Brittney…
#> # ℹ 235 more rows
#> # ℹ 27 more variables: display_name <chr>, short_name <chr>, height <dbl>,
#> #   display_height <chr>, weight <dbl>, display_weight <chr>, age <int>,
#> #   date_of_birth <chr>, birth_city <chr>, birth_state <chr>,
#> #   birth_country <chr>, jersey <chr>, position_id <int>, position_name <chr>,
#> #   position_abbreviation <chr>, position_display_name <chr>, college_id <int>,
#> #   current_team_id <int>, headshot_href <chr>, experience_years <int>, …
# }
```
