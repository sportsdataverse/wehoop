# Game story parity fixtures

Inputs and oracle for `test-game_story.R`, written by `data-raw/parity_game_story_oracle.py` (see its
docstring for the run command). The inputs are real released games read with sportsdataverse-py's loaders
(the wehoop data releases), projected to the columns `wnba_game_story()` / `wbb_game_story()` read, with a
`case` and a `league` column; the oracles are sportsdataverse-py's `nba_game_story()` output on the same
inputs, one parquet per frame.

| Games | Why |
|---|---|
| WBB 401724564 (2025) | free throws tie it 7-7 and one stale row drops them: without win probability the deciding score is the next UNC layup, not the earlier lead the free throws tied |
| WNBA 401736168 (2025, OT), WBB 401700493 (2025, OT) | the season's first overtime game in each league |
| WBB 401708176 (2025) | the season's first women's college game whose running score goes down (a score correction) |
| WBB 400585649 (2015) | two halves: women's college basketball played quarters from 2015-16 |

Cases: `scored` (as released, `wp_delta` from sportsdataverse-py's win-probability model), `no_wp` (`wp_delta`
null), `null_game_id` (three plays and one player row without a `game_id`), `one_side_count` (one side's
`offensive_rebounds` null in 401724564), `no_splits` (the box's split columns dropped), `tie` (401724564's
finals both 60) and `loser_only_split` (the 401724564 winner's `fast_break_points` null).

Captured 2026-11-29 from sportsdataverse-py bc1cd7a7ca4 (the generator prints the commit and the date).
