# shot_quality_power_index fixtures

The first three rows of `sportsdataverse/sportsdataverse-data` release assets,
downloaded 2026-12-23 from
`https://github.com/sportsdataverse/sportsdataverse-data/releases/download/<tag>/<file>`.
Every column and dtype is the producer's own. Used by
`test-load_wnba_shot_quality_power_index.R`.

| file | release tag | producer |
|---|---|---|
| `shot_quality_2026.rds` | `wnba_stats_shot_quality` | wehoop-wnba-stats-data |
| `team_power_index_{2023,2026}.parquet` | `espn_wnba_team_power_index` | cfbfastR-cfb-data |

The `.rds` file was cut with `saveRDS(as.data.frame(d)[1:3, ], version = 2)`,
the `.parquet` files with polars `head(3).write_parquet()`.
