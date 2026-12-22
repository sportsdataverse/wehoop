# Whole saved games for the players on court

Real payloads for `test-wnba_pbp_on_court.R`, gzipped, and sportsdataverse-py's lineups for
them. `data-raw/on_court_goldens.py` writes everything here and says why each game was
chosen. Nothing is requested from the stats sites.

| File | What | Source |
|---|---|---|
| `<game>_playbyplayv3`, `_gamerotation`, `_boxscoretraditionalv3.json.gz` | the responses | `sportsdataverse/wehoop-wnba-stats-raw` at `39fcbc9`, or sportsdataverse-py's own fixtures |
| `<game>_rotation.csv.gz` | `players_on_court_from_rotation()` | sportsdataverse-py at `485d631b` |
| `<game>_substitutions.csv.gz` | `players_on_court_from_pbp()`, for a game whose rotation does not cover it | the same |
