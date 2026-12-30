# Derived season tables

Slices of the season-2026 `.rds` files that `R/load_derived.R` reads, each saved as `<tag>.rds` (short paths,
so the package tarball stays portable):

| File | Rows kept | Where it came from |
|---|---|---|
| `espn_wnba_percentiles.rds` | all 99 | downloaded from the release, 2026-12-22 |
| `espn_womens_college_basketball_rolling_windows.rds` | first 3 of 17,548 | built 2026-12-22 |
| `ncaa_wbb_metric_curves.rds` | first league, team and player row of 103,695 | built 2026-12-22 |
| `espn_womens_college_basketball_percentiles.rds` | all 99 | built 2026-12-22 |
| `ncaa_wbb_blended_rating.rds` | 3 of 4,599: a rated player, one under 1,000 possessions and one no roster lists | downloaded from the release, 2026-12-26 |

"Built" means the producer's own command, `python -m wbb_data_build --dataset <name> -s 2026 -e 2026`
in wehoop-wbb-data, over that repository's committed shots, box scores and schedules, before the
tags' first publish. Ids are character there; the loaders return them as integers.

`wbb_team_adjustment_ledger.parquet` holds every row of three teams from the
published season-2026 file (Parquet only, 65 rows: Auburn, Arkansas and a team with a single
game), downloaded 2026-12-22 and written with polars, so each column keeps the producer's type.

## Tables sportsdataverse-data builds itself

`*_official_seasons.rds`, `*_game_team_splits.rds`, `*_game_player_splits.rds` and `wnba_shot_lineups.rds` hold the
first three rows of the season-2026 files that `data-raw/basketball_derived/build.py` in sportsdataverse-data built
from the published releases on 2026-12-25, before the tags' first publish. Ids are whole numbers there, except the
league's own `game_id` in the shot lineups, which is text (its leading zeros matter).

## The WNBA lineup, gravity, injury and coach tables

Downloaded 2026-12-30, three rows of each season-2026 file. `wnba_game_on_off.rds` (first 3 of 7,023) and
`wnba_game_stints.rds` (first 3 of 31,057). `wnba_game_units.rds` holds the first unit of one, two and five players,
of 131,818. `wnba_stats_gravity.rds` holds two playoff rows and one regular-season row, of 112.
`espn_wnba_injuries.parquet` holds one player on two snapshot dates and the first row without an injury detail, of
5,001; `espn_wnba_coaches.parquet` one coach on two dates and the first with `experience`, of 195 (both Parquet only).

## The college tables

Downloaded 2026-12-30. `wbb_adjusted_breakdowns.rds` holds three teams of the season-2026 file (UConn, Duke,
Air Force). `wbb_head_coaches.rds` holds nine of 5,685 rows, one team season for each `basis` the file has (Longwood
2011 `record_split`, Northwestern State 2013 `co_head`, Houston 2014 `dated_change`, La Salle 2025 `unresolved`,
UConn 2026 `season_only`). `wbb_assistant_coaches.rds` holds UConn 2026, the first row with a `note` and the first
with a `coach_article`, of 3,671. The two coach tables are CC BY-SA 4.0: credit Wikipedia and SportsDataverse.
`.Rbuildignore` keeps both out of the built package, and the tests that read them skip there.

## The stats.ncaa.org box score tabs

`ncaa_wbb_linescore.rds` (every period of the first game of 21,160 rows), `ncaa_wbb_team_stats.rds` (three rows of
that game and one overtime row, of 348,192) and `ncaa_wbb_officials.rds` (that game's officials, of 7,557) are slices of
the released season-2027 files, downloaded 2026-12-26. Every id is text there.
