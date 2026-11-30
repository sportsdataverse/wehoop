# Second-chance parity fixtures

Inputs and oracle for `test-second_chance.R`, written by `data-raw/parity_second_chance_oracle.py` (see its
docstring for the run command). The inputs are real released games read with sportsdataverse-py's loaders (the
wehoop data releases), projected to the columns the second-chance count reads plus `season` and `season_type`;
the oracles are sportsdataverse-py's `second_chance_plays()`, `team_second_chance_box()`,
`player_second_chance_box()`, `team_second_chance_season()` and `player_second_chance_season()`
(`sportsdataverse/nba/nba_second_chance.py`) on the same inputs, one parquet per frame keyed by `case` and `grp`.
The directory is in `.Rbuildignore`; the test skips without it.

| Group | Games | Why |
|---|---|---|
| `wnba` (2024) | 401620350, 401620226 (OT) | sdv-py's own hand-counted fixtures: team rebounds, two or more offensive rebounds, putbacks, a rebound at 0.0 (opens no window), dead-ball rebounds between free throws (open none), free throws by the rebounder, a window play in overtime |
| | 401620263 | the season's first game with a technical free throw by the offense inside a window (counted) |
| | 401620178 | the season's first game with a third chance (`chance_number` 3) |
| `wbb` (2025; no `points_attempted`) | 401724564, 401718040, 401700493 (OT) | sdv-py's own hand-counted fixtures, adding an offensive rebound of a missed last free throw and assisted window makes |
| | 401724048 | an and-one free throw logged before its layup, the running score dipping (the team's `sc_pts` reads the running high) |
| | 401700527 | the season's first game whose free throws are all marked non-shooting (a free throw names the offense by its play type, sdv-py #1430) |
| | 401708179 | the season's first game with `sc_pts_unattributed` non-zero |
| | 401714945 | the season's first game with a window shot whose shooter is null (team count only) |
| | 401700473 | the season's first game with a third chance |
| `wbb15` (2015; two halves) | 400585649 | the season's first game, `points_attempted` present |
| `wnba25` (2025) | 401736153 | Kelsey Plum's technical free throw before the third quarter's first play that names an offense, after a second quarter that ends on an offensive rebound: it belongs to no possession (sdv-py #1430) |
| `wbb26` (2025-26) | 401824213 | a stretch the feed wrote with the sides' scores swapped: put back before the running score is read (sdv-py #1431) |

Cases (`pbp_<case>_<grp>.parquet`): `released` (as above), `no_points_attempted` (the text reads a three),
`legacy_xy` (`x_legacy` / `y_legacy` from sdv-py's `shot_coordinates()`, no `points_attempted`: the arc reads a
three), `no_passer` (no `athlete_id_2`: the text credits an assist, and the player box refuses the plays),
`mid_game` (games cut at a play), `shuffled` (rows reversed, `game_play_number` as text), `reflagged` (the six flag
columns already present with wrong values), `period_clock` (the clock as `start_period_seconds_remaining`), `heave`
(a missed and a made window shot retyped "Heave Jump Shot": the miss is no attempt), `no_offense` (one game's plays
cut to those that name no offense), `nulls` (in 401620226 a null clock on the first offensive rebound, a null
home score on a window make and the play after it, a null period on a possession's first play, a null team on a
rebound and a null clock on a shot; the generator and the test assert the flags and the team box differ from the
released game's) and `empty`. An edit case keeps only the games it needs. `sc_cases.parquet`
lists every case and group. The season inputs are the released boxes with `season`, `season_type` and `points`
(the team box's `team_score`) joined on, plus `one_game_no_points` (401724564's `points` NA), `no_points` (the
column dropped) and `season_na` (401620350's `season` NA: its own group, sorted first). The generator refuses an
sdv-py checkout other than the pinned commit, or one with uncommitted changes.

Captured 2026-11-30 from sportsdataverse-py b37de954ea1704eeff9eff2808b177f2a1e8925a (sportsdataverse/sportsdataverse-py#1430, after
#1431; the generator prints the commit and the date). On the same date the whole 2025 WNBA, 2024-25 and 2025-26 WBB
seasons gave identical plays tags, team boxes and player boxes in wehoop and sportsdataverse-py (not committed).
