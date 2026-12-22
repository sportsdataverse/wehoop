# WNBA shot-zone parity fixture

`wnba_shot_zones.csv`: every play-by-play row of three regular-season games from the `wnba_stats_pbp` release
(assets as of 2026-12-22), with the columns the classifier reads and the `shot_zone` sportsdataverse-py gives them.

| Game | Why |
|---|---|
| 1021000183 (2010) | the 20 ft 6.25 in three-point line (2004-2012), and 37 attempts parked at (0, 0) because the feed had no location |
| 1021200142 (2012) | the last season of that line |
| 1022600241 (2026) | today's line, whose corner is still just under 22 ft |

The zones are `sportsdataverse.nba.nba_shot_zones.add_shot_zones(pbp, corner_min_abs_x=0)`, the corner rule
sportsdataverse-py uses for the WNBA, from sportsdataverse-py 485d631b, with the (0, 0) attempts of seasons through
2010 set to no zone as `sportsdataverse.nba.nba_shot_zone_profiles` does.
