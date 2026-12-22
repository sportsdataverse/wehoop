# stats.wnba.com responses

Real response bodies for `test-wnba_stats_offline.R` and `test-wnba_pbp_v2_clock.R`.
`index.json` maps each request URL to a gzipped body. Nothing here is hand-written, and
nothing is requested from stats.wnba.com to build it: `data-raw/http_fixtures/import_wnba_stats.R`
copies the bodies from two public SportsDataverse repositories.

| Source | Commit | What |
|---|---|---|
| `sportsdataverse/sportsdataverse-py`, `tests/fixtures/wnba_stats/endpoints/` | `485d631b` | one capture per endpoint, cut to a few rows per result set |
| `sportsdataverse/wehoop-wnba-stats-raw`, `wnba_stats/json/` | `39fcbc9` | whole payloads for the calls that name a saved game |

The import compares the parameters a payload says it was requested with to the
wrapper's own request, and stops if they differ. The calls are listed in
`data-raw/http_fixtures/wnba_stats_calls.txt`.
