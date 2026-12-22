# Derived season tables

Slices of the season-2026 `.rds` files that `R/load_derived.R` reads, each at `<tag>/<file>`:

| File | Rows kept | Where it came from |
|---|---|---|
| `espn_wnba_percentiles/percentiles_2026.rds` | all 99 | downloaded from the release, 2026-12-22 |
| `espn_womens_college_basketball_rolling_windows/rolling_windows_2026.rds` | first 3 of 17,548 | built 2026-12-22 |
| `ncaa_wbb_metric_curves/metric_curves_2026.rds` | first league, team and player row of 103,695 | built 2026-12-22 |
| `espn_womens_college_basketball_percentiles/percentiles_2026.rds` | all 99 | built 2026-12-22 |

"Built" means the producer's own command, `python -m wbb_data_build --dataset <name> -s 2026 -e 2026`
in wehoop-wbb-data, over that repository's committed shots, box scores and schedules, before the
tags' first publish. Ids are character there; the loaders return them as integers.
