# **Get WNBA Stats API Draft Combine Stats**

**Get WNBA Stats API Draft Combine Stats**

**Get WNBA Stats API Draft Combine Stats**

**Get WNBA Stats API Draft Combine Drill Results**

**Get WNBA Stats API Draft Combine Non-Stationary Shooting**

**Get WNBA Stats API Draft Combine Player Anthropological Measurements**

**Get WNBA Stats API Draft Combine - Spot Shooting**

## Usage

``` r
wnba_draftcombinestats(
  league_id = "10",
  season_year = most_recent_wnba_season() - 1,
  ...
)

wnba_draftcombinedrillresults(
  league_id = "10",
  season_year = most_recent_wnba_season() - 1,
  ...
)

wnba_draftcombinenonstationaryshooting(
  league_id = "10",
  season_year = most_recent_wnba_season() - 1,
  ...
)

wnba_draftcombineplayeranthro(
  league_id = "10",
  season_year = most_recent_wnba_season() - 1,
  ...
)

wnba_draftcombinespotshooting(
  league_id = "10",
  season_year = most_recent_wnba_season() - 1,
  ...
)
```

## Arguments

- league_id:

  league_id

- season_year:

  season_year

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Returns a named list of data frames: DraftCombineStats

**DraftCombineStats**

|  |  |  |
|----|----|----|
| col_name | types | description |
| SEASON | character | Season identifier (4-digit year or 'YYYY-YY' string). |
| PLAYER_ID | character | Unique player identifier. |
| FIRST_NAME | character | Player's first name. |
| LAST_NAME | character | Player's last name. |
| PLAYER_NAME | character | Player name. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| HEIGHT_WO_SHOES | character | Height without shoes, in inches. |
| HEIGHT_WO_SHOES_FT_IN | character | Height without shoes, written in feet and inches. |
| HEIGHT_W_SHOES | character | Height in shoes, in inches. |
| HEIGHT_W_SHOES_FT_IN | character | Height in shoes, written in feet and inches. |
| WEIGHT | character | Player weight in pounds. |
| WINGSPAN | character | Wingspan, in inches. |
| WINGSPAN_FT_IN | character | Wingspan, written in feet and inches. |
| STANDING_REACH | character | Standing reach, in inches. |
| STANDING_REACH_FT_IN | character | Standing reach, written in feet and inches. |
| BODY_FAT_PCT | character | Body fat percentage. |
| HAND_LENGTH | character | Hand length, in inches. |
| HAND_WIDTH | character | Hand width, in inches. |
| STANDING_VERTICAL_LEAP | character | Vertical leap from a standing start, in inches. |
| MAX_VERTICAL_LEAP | character | Vertical leap with a running start, in inches. |
| LANE_AGILITY_TIME | character | Lane agility drill time, in seconds. |
| MODIFIED_LANE_AGILITY_TIME | character | Shuttle run time, in seconds. |
| THREE_QUARTER_SPRINT | character | Three-quarter-court sprint time, in seconds. |
| BENCH_PRESS | character | Bench press repetitions. |
| SPOT_FIFTEEN_CORNER_LEFT | character | Spot-up shooting from 15 feet, left corner, as made-attempted. |
| SPOT_FIFTEEN_BREAK_LEFT | character | Spot-up shooting from 15 feet, left wing, as made-attempted. |
| SPOT_FIFTEEN_TOP_KEY | character | Spot-up shooting from 15 feet, top of the key, as made-attempted. |
| SPOT_FIFTEEN_BREAK_RIGHT | character | Spot-up shooting from 15 feet, right wing, as made-attempted. |
| SPOT_FIFTEEN_CORNER_RIGHT | character | Spot-up shooting from 15 feet, right corner, as made-attempted. |
| SPOT_COLLEGE_CORNER_LEFT | character | Spot-up shooting from the college three-point line, left corner, as made-attempted. |
| SPOT_COLLEGE_BREAK_LEFT | character | Spot-up shooting from the college three-point line, left wing, as made-attempted. |
| SPOT_COLLEGE_TOP_KEY | character | Spot-up shooting from the college three-point line, top of the key, as made-attempted. |
| SPOT_COLLEGE_BREAK_RIGHT | character | Spot-up shooting from the college three-point line, right wing, as made-attempted. |
| SPOT_COLLEGE_CORNER_RIGHT | character | Spot-up shooting from the college three-point line, right corner, as made-attempted. |
| SPOT_NBA_CORNER_LEFT | character | Spot-up shooting from the NBA three-point line, left corner, as made-attempted. |
| SPOT_NBA_BREAK_LEFT | character | Spot-up shooting from the NBA three-point line, left wing, as made-attempted. |
| SPOT_NBA_TOP_KEY | character | Spot-up shooting from the NBA three-point line, top of the key, as made-attempted. |
| SPOT_NBA_BREAK_RIGHT | character | Spot-up shooting from the NBA three-point line, right wing, as made-attempted. |
| SPOT_NBA_CORNER_RIGHT | character | Spot-up shooting from the NBA three-point line, right corner, as made-attempted. |
| OFF_DRIB_FIFTEEN_BREAK_LEFT | character | Shooting off the dribble from 15 feet, left wing, as made-attempted. |
| OFF_DRIB_FIFTEEN_TOP_KEY | character | Shooting off the dribble from 15 feet, top of the key, as made-attempted. |
| OFF_DRIB_FIFTEEN_BREAK_RIGHT | character | Shooting off the dribble from 15 feet, right wing, as made-attempted. |
| OFF_DRIB_COLLEGE_BREAK_LEFT | character | Shooting off the dribble from the college three-point line, left wing, as made-attempted. |
| OFF_DRIB_COLLEGE_TOP_KEY | character | Shooting off the dribble from the college three-point line, top of the key, as made-attempted. |
| OFF_DRIB_COLLEGE_BREAK_RIGHT | character | Shooting off the dribble from the college three-point line, right wing, as made-attempted. |
| ON_MOVE_FIFTEEN | character | Shooting on the move from 15 feet, as made-attempted, such as "9-25". |
| ON_MOVE_COLLEGE | character | Shooting on the move from the college three-point line, as made-attempted, such as "9-25". |

Returns a named list of data frames: Results

Returns a named list of data frames: Results

Returns a named list of data frames: Results

Returns a named list of data frames: Results

## Details

      wnba_draftcombinestats(season_year = most_recent_wnba_season() - 1)

(Possibly Defunct)

      wnba_draftcombinedrillresults(season_year = most_recent_wnba_season() - 2)

(Possibly Defunct)

      wnba_draftcombinenonstationaryshooting(season_year = most_recent_wnba_season() - 2)

(Possibly Defunct)

      wnba_draftcombineplayeranthro(season_year = most_recent_wnba_season() - 2)

(Possibly Defunct)

      wnba_draftcombinespotshooting(season_year = most_recent_wnba_season() - 2)

## See also

Other WNBA Draft Functions:
[`wnba_draftboard()`](https://wehoop.sportsdataverse.org/reference/wnba_draftboard.md),
[`wnba_drafthistory()`](https://wehoop.sportsdataverse.org/reference/wnba_drafthistory.md)

## Author

Saiem Gilani
