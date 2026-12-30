# Changelog

## **wehoop 3.1.0**

#### **Loader seasons after the 2026-11-13 backfill**

- The release holes are filled, so the loaders stop refusing those
  seasons:
  - [`load_wbb_standings()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md),
    [`load_wbb_player_stats()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md),
    [`load_wbb_team_stats()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
    and
    [`load_wbb_officials()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
    accept 2024-2025.
  - [`load_wbb_player_core()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
    accepts 2005.
  - [`load_wbb_team_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_crosswalk.md)
    accepts 2004-2013, and
    [`load_wbb_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_crosswalk.md)
    2023-2024.
  - [`load_wbb_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_crosswalk.md)
    now starts in 2007 (2007-2009 rows carry ESPN columns only), and
    [`load_wbb_schedule_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_crosswalk.md)
    includes 2027.
  - The WBB schedule and player crosswalks carry the stats.ncaa.org ids:
    `ncaa_contest_id` (after `yahoo_game_id`) and `ncaa_player_id`
    (after `yahoo_player_name`; NA before 2010), returned as integer so
    they join the `load_ncaa_wbb_*()` ids without a cast. Both loaders
    now document their columns.
  - [`load_wnba_schedule()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
    accepts 1998 and 2000.
  - [`load_wnba_player_stats()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
    and
    [`load_wnba_team_stats()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
    accept 2022.
  - [`load_wnba_player_core()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
    now starts in 2002.
  - [`load_wbb_standings()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
    now starts in 2001 and
    [`load_wnba_team_stats()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
    in 1997 (new ESPN scrapes; ESPN has no Sacramento Monarchs team
    stats in any season).
  - [`load_wnba_player_stats()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
    now starts in 1997 (1997-2001 athletes listed from ESPN’s
    statistics-by-athlete endpoint).
  - [`load_wnba_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
    now starts in 2002. ESPN serves only current rosters, so 2002-2023
    are built from its box scores: a row per team and player listed for
    a game, with age, experience and status `NA`. The new
    `roster_source` column marks those rows
    (`"derived_from_box_scores"`), and a database table written before
    it gains the column.
  - The
    [`load_wnba_draft()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
    and
    [`load_wnba_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
    help points to
    [`load_wnba_stats_draft()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md)
    and
    [`load_wnba_stats_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md)
    for earlier seasons (1997 onward): ESPN has no drafts before 2018.
  - [`load_wbb_player_stats()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
    now starts in 2010. The 2006-2009 release files held multi-season
    totals, since ESPN has no single-season WBB player rows before
    2009-10, and were withdrawn.
- Every season in each documented range is now published as `.rds`, so
  the WBB 2005 box scores, the WBB 2023-2025 game rosters and the WNBA
  2018-2025 drafts no longer need . Before, a reader without arrow got
  empty columns from some 2004-2022 WBB and WNBA files (wehoop#120).

#### **Game story**

- [`wnba_game_story()`](https://wehoop.sportsdataverse.org/reference/wnba_game_story.md)
  and
  [`wbb_game_story()`](https://wehoop.sportsdataverse.org/reference/wnba_game_story.md)
  turn the play-by-play and box scores of one or many games into six
  tibbles that explain the result: the winner’s edges in points (the
  four factors, which add up to the margin exactly, and the box’s point
  splits), the play with the largest win-probability swing (`wp_delta`
  where the plays carry it, else the winner’s score that put it ahead
  for good), the score by period (halves before the WNBA’s 2006 season
  and women’s college basketball’s 2015-16), each side’s longest
  unanswered run and each side’s leading scorer. Same columns as
  sportsdataverse-py’s `nba_game_story()`; a parity test replays its
  output on five real games in seven cases.

- A row whose `game_id` is NA, NaN, or a blank, whitespace-only or
  non-numeric string belongs to no game: the game story drops it, with
  one warning that counts the dropped rows per input, as
  sportsdataverse-py does. A blank or non-numeric string id used to slip
  past the drop and its count.

- The game story and the second-chance functions read each game’s plays
  in the corrected order the releases carry (`order_index`), as
  sportsdataverse-py does, and in `game_play_number` order only where a
  play of the game lacks a distinct one. ESPN writes some plays late, so
  in `game_play_number` order the running score steps back. That order
  moved plays in 289 of 354 WNBA games in 2026 and 44 of 6,011 women’s
  college games in 2025-26; longest runs change in 7 and 4 of them, the
  second-chance box in 9 and 3. A parity test replays four of those
  games in seven cases.

#### **Second-chance stats**

- [`wnba_second_chance_plays()`](https://wehoop.sportsdataverse.org/reference/wnba_second_chance_plays.md)
  and
  [`wbb_second_chance_plays()`](https://wehoop.sportsdataverse.org/reference/wnba_second_chance_plays.md)
  flag every play with its possession, the possession’s offense and its
  chance number, and mark the second-chance window: the plays of a
  possession after its first offensive rebound (team rebounds included;
  not the dead-ball one between free throws, one after a technical free
  throw or one at 0.0). They work on a game in progress.
- [`wnba_team_second_chance_box()`](https://wehoop.sportsdataverse.org/reference/wnba_team_second_chance_box.md)
  /
  [`wbb_team_second_chance_box()`](https://wehoop.sportsdataverse.org/reference/wnba_team_second_chance_box.md)
  and
  [`wnba_player_second_chance_box()`](https://wehoop.sportsdataverse.org/reference/wnba_player_second_chance_box.md)
  /
  [`wbb_player_second_chance_box()`](https://wehoop.sportsdataverse.org/reference/wnba_player_second_chance_box.md)
  count the window’s plays by the offense per team and game and per
  player and game: field-goal attempts and makes, threes, free throws
  (by play type, as some college feeds mark no free throw a shooting
  play; the offense’s technical free throws included), points and
  assists (to the passer). The team’s `sc_pts` reads the running score,
  as the game story does, with the gap to the plays’ own points in
  `sc_pts_unattributed`; the opponent’s counts sit beside them.
- [`wnba_team_second_chance_season()`](https://wehoop.sportsdataverse.org/reference/wnba_team_second_chance_season.md)
  /
  [`wbb_team_second_chance_season()`](https://wehoop.sportsdataverse.org/reference/wnba_team_second_chance_season.md)
  and
  [`wnba_player_second_chance_season()`](https://wehoop.sportsdataverse.org/reference/wnba_player_second_chance_season.md)
  /
  [`wbb_player_second_chance_season()`](https://wehoop.sportsdataverse.org/reference/wnba_player_second_chance_season.md)
  sum the boxes per season and season type, rates recomputed from the
  sums.
- Same columns and values as sportsdataverse-py’s `nba_second_chance`
  module (sportsdataverse/sportsdataverse-py#1412); a parity test
  replays its output on 15 real games in 12 cases. A play without a
  `game_id` is left out with a warning, as sportsdataverse-py drops it.
- Second-chance fixes from sportsdataverse-py
  [\#1430](https://github.com/sportsdataverse/wehoop/issues/1430) and
  [\#1431](https://github.com/sportsdataverse/wehoop/issues/1431), which
  settle wehoop#140’s review: a possession ends with its period, so a
  play before a period’s first play that names an offense (a technical
  free throw) belongs to none; a free throw names the offense by its
  play type, so the college feeds that mark every free throw
  `shooting_play` false (322 women’s 2024-25 games) change the offense
  on a trip and open no window on the dead-ball rebound between free
  throws; a team’s `sc_pts` reads the score the offense keeps (a stale
  dip it recovers from adds nothing, a rescinded score counts nowhere, a
  stretch written with the sides’ scores swapped is put back); a
  supplied player box with no rows gives no rows; and a `season` /
  `season_type` that is not a whole number (2.5, `NaN`, a word) stops.
  The parity test adds WNBA 401736153 (2025) and WBB 401824213
  (2025-26).

#### **WNBA “Inside the Game” leaders**

- [`wnba_shotqualityleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_shotqualityleaders.md)
  returns each qualified player’s season shot quality
  (`stats.wnba.com/stats/shotqualityleaders`): average shot quality of
  all, made and missed attempts, by two and three, field-goal percentage
  against the expected rate and the defender context of the shots, each
  with a rank.
- [`wnba_gravityleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_gravityleaders.md)
  returns each qualified player’s season gravity
  (`stats.wnba.com/stats/gravityleaders`), in total and on/off the ball
  on the perimeter and in the interior, with the tracking frames behind
  each score and per-game minutes, points, rebounds and assists.
- Both start with the 2025 season (2023 and 2024 return HTTP 500) and
  come for the regular season and the playoffs. `team_id` (default
  `'0'`, all teams; `''` or `NULL` also mean all) keeps one team’s
  players. The API returns qualified players only and no parameter lifts
  the cut. The other “Inside the Game” endpoints (leverage, zone
  defense, handle score, dunk score) return HTTP 500 for every WNBA
  season, so wehoop does not wrap them.

#### **International basketball**

- New wrappers mirroring sportsdataverse-py’s international basketball
  families (same function names, arguments and columns): FIBA, Genius
  Sports, Sportradar Atrium, NBL / WNBL (Rosetta), SCB (DBBL), FEB, TBF
  and the W League (WJBL), plus the women’s per-competition aliases;
  shared engines default to the women’s league. They share one polite
  transport (at least 1 s between requests to a host) and raise classed
  conditions instead of returning empty (but see HTTP 204 below):
  `wehoop_no_data`, `wehoop_asset_fetch` (with a `transient` field) and
  `wehoop_bad_request`, all inheriting `wehoop_error`. In all, 289 new
  exports (8 families plus 108 per-competition aliases). Every route is
  tested at parity with sportsdataverse-py on the same fixtures (column
  names, types, every cell and the request sent). Python-only arguments
  (`return_parsed`, `return_as_pandas`) are not ported, and a
  whole-number double is accepted wherever sportsdataverse-py takes an
  integer. Live tests run only with `WEHOOP_INTL_LIVE_TESTS=1`; Genius
  needs `GENIUS_PROXY`.
  ([\#100](https://github.com/sportsdataverse/wehoop/issues/100),
  [\#101](https://github.com/sportsdataverse/wehoop/issues/101),
  [\#103](https://github.com/sportsdataverse/wehoop/issues/103))
- The 32 `tbf_*()` functions (Turkish Basketball Federation) are
  deprecated and will be removed in a later release, as in
  sportsdataverse-py. The federation’s app API answers every request
  with HTTP 403 and a bot-check page (checked 2026-12-15), wehoop does
  not solve bot checks, and the federation publishes no other API. Each
  call warns once per session and then fails with `wehoop_asset_fetch`,
  or `wehoop_bad_request` when an argument is invalid.
- [`tbf_leaders_minutes()`](https://wehoop.sportsdataverse.org/reference/tbf_leaders.md)
  returns `value` in minutes. It was `NA` on every row, because the
  league sends a clock (`01:51:58` is 111.97).
- [`nbl_rosetta_match_pbp()`](https://wehoop.sportsdataverse.org/reference/nbl_rosetta_match_pbp.md)
  lists plays in period order and keeps a play the feed sends twice
  once. A placeholder id is no longer read as a player, and the new
  `rosetta_player_id` holds the only player key of NBL1 plays from 2021
  to 2024.
  [`nbl_rosetta_match_team_box()`](https://wehoop.sportsdataverse.org/reference/nbl_rosetta_match_team_box.md)
  keeps the team id when the feed sends the team as a bare id.
- [`nbl_rosetta_matches()`](https://wehoop.sportsdataverse.org/reference/nbl_rosetta_matches.md)
  drops a stray preseason exhibition of another of the three leagues
  instead of refusing the season.
- [`nbl_rosetta_player_game_log()`](https://wehoop.sportsdataverse.org/reference/nbl_rosetta_player_game_log.md)
  gains `sc_breakdown_double_double_value` and
  `sc_breakdown_double_double_points`.
- [`feb_standings()`](https://wehoop.sportsdataverse.org/reference/feb_standings.md)
  reads the older tables that print league points (LF2 2019-20, 2020-21
  and 2023-24, for example), in the new `league_points`.
- The new `rosetta_player_id` and `league_points` columns stand in the
  middle of their tables, so code that picks columns by position must be
  adjusted.
- [`scb_game_teams()`](https://wehoop.sportsdataverse.org/reference/scb_game_teams.md)
  corrects the 2-point and field-goal totals of BBL teams
  (`league = "bbl"`) up to 2016-17, which the API splits between two
  columns, when the points confirm it.
- An HTTP 204 or 205 to a data request is a frame with zero rows in
  `scb_*()` (the box score of a game before 2002-03), `feb_*()`,
  `genius_*()`, `nbl_rosetta_*()` and `atrium_*()` with its league
  functions such as
  [`nbl1_schedule()`](https://wehoop.sportsdataverse.org/reference/nbl1_competition.md),
  not an error. For what a request needs first (the Atrium season list,
  the FEB token page, the SCB key page) it stays an error.
- A bot-check page is refused at once (`wehoop_asset_fetch`), under any
  HTTP status, instead of being asked for again.
- One odd value in a FIBA or NBL answer no longer empties or shifts a
  table:
  - In the plays, box scores and lineups of `fiba_*()` and the plays of
    [`nbl_rosetta_match_pbp()`](https://wehoop.sportsdataverse.org/reference/nbl_rosetta_match_pbp.md)
    a list or object where a plain value belongs is `NA`, with a warning
    that names the game. In the FIBA functions such a list could move
    the values below it to another row.
  - [`nbl_rosetta_match_pbp()`](https://wehoop.sportsdataverse.org/reference/nbl_rosetta_match_pbp.md)
    reads an `action_id` sent as `"5"`, `"5.0"` or `5.0` as 5, counts
    plays that differ only in that as one, reads a period sent as
    `"1.0"`, and reads a home team sent as its id alone. An `action_id`
    that is no whole number is `NA`, with a warning.
  - In the FIBA functions a whole number sent as text with a decimal
    (`"12.0"`) is that number.
  - When reading a body fails in `fiba_*()`, `nbl_rosetta_*()` or
    `tbf_*()`, the frame with zero rows now comes with a warning.
  - [`nbl_rosetta_next_matches()`](https://wehoop.sportsdataverse.org/reference/nbl_rosetta_next_matches.md)
    gives the division and conference of an NBL1 team by name
    (`"South Men"`) instead of as JSON text.
- The Genius league functions ask again for a game whose page named no
  competition, instead of refusing it for an hour.
- The reference number of a stats.ncaa.org block page is shown as plain
  text in the error, never read as code.

#### **Behavior changes and bug fixes**

- The ESPN player functions return the player’s statistics. They came
  back empty or `NA`, because the parsers expected another layout than
  ESPN sends:

  - [`espn_wnba_player_gamelog()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_player_eventlog.md)
    and
    [`espn_wbb_player_gamelog()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_player_eventlog.md)
    have one row per game, with the game, the opponent and one numeric
    column per statistic (`points`, `total_rebounds`,
    `field_goals_made`, …).
  - `espn_*_player_splits()` has one row per split (month, opponent,
    arena, …), and `espn_*_player_overview()` fills its statistics, last
    games and fantasy outlook.
  - In `espn_*_player_stats_v3()` a made-attempted pair, such as field
    goals, is two numeric columns. It was one column of `NA`.
  - `espn_*_player_statisticslog()` has a row per season total and per
    team, `espn_*_player_eventlog()` adds `team_id` and `played`, and
    `espn_*_player_awards()` fills `name` and `description`.

- [`espn_wnba_game_rosters()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
  and
  [`espn_wbb_game_rosters()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md)
  return the roster again. ESPN leaves a field out when it has no value
  for it (a jersey, a team color, the statistics link), and one such gap
  emptied the whole game. A missing field is now `NA` and the documented
  columns are always there.

  - [`espn_wnba_game_rosters()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
    no longer drops players without a birthplace. It did so without a
    message: 19 of 24 players came back for game 400445822.
  - A listed player whose ESPN profile is gone (HTTP 404) is left out
    with a warning; any other failed request is reported and the result
    is empty.
  - `jersey` falls back to the number on the player’s profile where the
    game’s roster has none.

- `espn_*_team_leaders()` ranks the players of the team and `season`
  asked for. `category` is ESPN’s key for the statistic, such as
  `pointsPerGame`. `rank` is ESPN’s order, which puts players with
  enough games first.

- `espn_*_team_injuries()` reads the league’s injury report, because
  ESPN’s page for one team is always empty.

- [`espn_wnba_conferences()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_conferences.md)
  lists the conferences, with the league’s group id in
  `parent_group_id`; the ESPN list it read is empty for the WNBA.

- [`espn_wbb_franchises()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_franchises.md)
  returns every franchise (1,525 in December 2026). It stopped at the
  first 200.

- [`espn_wnba_transactions()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_transactions.md)
  returns the transactions of the year asked for (by default the current
  calendar year). ESPN sends the date, the team and a description, so
  the other columns are `NA`.

- [`espn_wnba_scoreboard()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_scoreboard.md)
  returns `NULL` without an error message for a date with no games.

- `score_value` is 1 on a play ESPN labels a made free throw in
  [`espn_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md).
  ESPN ships 0 on them from 2013 to 2019 and on some in 2012, so summing
  the column missed those points. Clear-path free throws
  (`Free_Throw_Clear_Path_1_of_2`) now count in the rebuilt running
  score too.

- [`espn_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
  and
  [`espn_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md)
  no longer fail on a game whose plays list no players.

- [`espn_wnba_injuries()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_injuries.md)
  and
  [`espn_wbb_injuries()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_injuries.md)
  return a row per injured player. They returned one row of `NA` per
  team, because ESPN nests the players under the team. `athlete_id`
  comes from the player’s page link, and `season` is the season of
  ESPN’s report, which is always the current one.

- [`espn_wnba_team_schedule()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team_schedule.md)
  /
  [`espn_wbb_team_schedule()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_team_schedule.md)
  fill the opponent, home or away, score, winner, season type and
  broadcast columns, and
  [`espn_wnba_game_odds()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_broadcasts.md)
  /
  [`espn_wbb_game_odds()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_broadcasts.md)
  the money lines with the opening and closing ones. All of these were
  `NA`.

- `espn_*_venues()`, `espn_*_coaches()`, `espn_*_athletes_index()` and
  `espn_*_seasons()` return the details, not only ids: venue names and
  cities, coach names and teams, player names, positions and headshots,
  season dates. ESPN now lists all four as links only, so every other
  column was `NA` and `espn_*_seasons()` had one row. Each link is now
  read, ten at a time: most lists take under 5 seconds, the college
  venues up to 15 and a full college season of athletes about 45
  (`limit` reads fewer). An athlete’s `link` is the player’s page on
  ESPN.com; it was the address in ESPN’s API, which stays in `ref_url`.
  The athletes’ `team_id`, `jersey` and `status` are ESPN’s latest, not
  those of `season`, and `active` has no effect: filter by `status`.
  ESPN no longer sends a venue’s `capacity`.

- `espn_*_leaders()` fills `athlete_name` and `team_abbrev`, which were
  `NA` for the same reason.

- Where ESPN lists links only, the id in the link is read: `season` and
  `award_id` in `espn_*_player_awards()`, and `play_id` in
  `espn_*_game_probabilities()`. `espn_*_player_overview()` finds the
  next game again.

- `wnba_pbp(version = "v3")`, the default, returns the right players on
  court when a play and a substitution share a clock time. Every play at
  that time got the lineup after the substitution, so on 14% of fouls in
  the 62 games checked, the player charged with it was not among the
  five. The lineups are now those of sportsdataverse-py: a play before
  the team’s substitution has the lineup before it, and the clock’s
  tenths of a second count. A game whose `gamerotation` does not add up
  to five players for the whole game (about one in ten from 2016 to
  2019, and every one of 2004 and 2005 checked) gets its lineups from
  the substitutions. The players were wrong on a third of its plays.
  Inferring lineups no longer asks for a second box score.

- [`wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_pbp.md)
  names the right assister, stealer, blocker and incoming player when
  both teams have a player of that last name. The first one in the box
  score was taken, an opponent about 1% of the time. A name that still
  fits several players gives `NA`.

- `wnba_pbp(version = "v2")` returns the right `minute_game` and
  `time_remaining`. The seconds were added with the wrong sign, so
  `time_remaining` rose as a minute ran (40.27 with 9:44 left in the
  first quarter, now 39.73), and an overtime counted as 10 minutes
  instead of 5. The two columns now follow the default `version = "v3"`
  path.

- [`wnba_shot_zones()`](https://wehoop.sportsdataverse.org/reference/wnba_shot_zones.md)
  finds every corner three. It asked for 22 ft to the side, the NBA’s
  corner, which the WNBA’s line has never reached: 1,239 of 2,088 corner
  threes in 2012 and 234 of 3,954 in 2026 were labeled
  `above_the_break_3`. A corner three is now a three with
  `y_legacy <= 87.5`, sportsdataverse-py’s rule for the WNBA.
  `restricted_area` uses sportsdataverse-py’s shared rim: under 4 ft by
  the whole-foot `shot_distance` where it reads 3 or under or 5 or over,
  else by the exact `x_legacy` / `y_legacy` distance, and with no
  location by a dunk, layup, tip-in or finger-roll `sub_type` (12,494 to
  14,198 twos in 2026). Attempts the feed parks at `(0, 0)` through
  2010, because it had no location, get `NA` instead of
  `restricted_area`.

- A stats.wnba.com result set with headers and no rows now keeps its
  columns: a 0-row tibble of character columns instead of a 0x0 tibble
  (for example the `NextGame` set of
  [`wnba_playerprofilev2()`](https://wehoop.sportsdataverse.org/reference/wnba_playerprofilev2.md)
  for a player with no game scheduled). `wnba_stats_map_result_sets()`
  also maps a `resultSet` object (one set), so
  [`wnba_leagueleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_leagueleaders.md),
  [`wnba_playerestimatedmetrics()`](https://wehoop.sportsdataverse.org/reference/wnba_playerestimatedmetrics.md)
  and
  [`wnba_teamestimatedmetrics()`](https://wehoop.sportsdataverse.org/reference/wnba_teamestimatedmetrics.md)
  call it in place of their own copies. Ported from hoopR.

- [`wnba_leaguedashplayershotlocations()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayershotlocations.md)
  and
  [`wnba_leaguedashteamshotlocations()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashteamshotlocations.md)
  keep their columns on an empty result too, instead of returning a 0x0
  tibble.

- The `SeasonHighs` and `CareerHighs` sets of
  [`wnba_playerprofilev2()`](https://wehoop.sportsdataverse.org/reference/wnba_playerprofilev2.md)
  and
  [`wnba_playercareerstats()`](https://wehoop.sportsdataverse.org/reference/wnba_playercareerstats.md)
  always name the value column `STAT_VALUE`. The API sends `STATS_VALUE`
  (and no `GAME_ID`) in an older layout it still uses for some players,
  such as `SeasonHighs` for a player with no current-season games.

- Warnings no longer cut a result short. 245
  [`tryCatch()`](https://rdrr.io/r/base/conditions.html) blocks in the
  WNBA Stats, ESPN, NCAA, Fox, Basketball-Reference, Her Hoop Stats,
  Torvik and crosswalk wrappers had a `warning =` handler (244 printed
  the warning, one was empty). Any warning while parsing (a coercion
  `NA`, a partial read) stopped the parse there, so the function
  returned an empty or half-built result, with the warning printed as a
  message (or, for the empty handler in
  [`wnba_playbyplayv3()`](https://wehoop.sportsdataverse.org/reference/wnba_playbyplayv3.md),
  not at all). Each warning is now raised as an R warning of class
  `wehoop_warning` that names the function, for example
  `espn_wbb_conferences(): NAs introduced by coercion`, and the function
  finishes and returns its data. Since these are now warnings rather
  than messages,
  [`suppressMessages()`](https://rdrr.io/r/base/message.html) no longer
  hides them; wrap the call as
  `suppressWarnings(espn_wbb_teams(), classes = "wehoop_warning")`. A
  classed warning (an rlang or lifecycle one, say) also keeps its own
  class. The ESPN helpers’ warnings name the internal helper (for
  example `.espn_basketball_team_roster()`), which the `espn_wbb_*()`
  and `espn_wnba_*()` wrappers of the same name share.

- Failed requests now say why. Six ESPN helpers that fetched a page with
  `tryCatch(error = function(e) NULL)` (season leaders, season groups
  and weeks, team records, athlete career stats and prop-bet pages)
  returned an empty result on a timeout or connection error without a
  message; they now report the URL and the underlying error.
  [`update_wbb_db()`](https://wehoop.sportsdataverse.org/reference/update_wbb_db.md),
  [`update_wnba_db()`](https://wehoop.sportsdataverse.org/reference/update_wnba_db.md)
  and
  [`update_wnba_stats_db()`](https://wehoop.sportsdataverse.org/reference/update_wnba_stats_db.md)
  report a failed dataset with
  [`conditionMessage()`](https://rdrr.io/r/base/conditions.html), an FEB
  schedule page that fails to parse says why, and
  [`wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_pbp.md)
  says why its substitution-based lineup fallback failed before leaving
  the on-court columns `NA`.

- Parts of a result that fail to build are now reported once. The eight
  sub-frames of
  [`wnba_boxscoresummaryv3()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoresummaryv3.md)
  (`game_info` to `available_video`) fell back to an empty frame on any
  error with no message. The crosswalk builders’ per-source lookups
  ([`wnba_team_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wnba_team_crosswalk.md)’s
  Fox teams,
  [`wnba_schedule_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wnba_schedule_crosswalk.md)’s
  per-date ESPN scoreboards, and
  [`wnba_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wnba_player_crosswalk.md)
  and
  [`wbb_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wbb_player_crosswalk.md)’s
  per-team ESPN, WNBA Stats and Fox rosters) dropped any error that
  escaped the inner function, while the inner function’s own report
  printed three lines per date or team (about 450 for a season of
  scoreboards). They still fall back, but each function now prints one
  warning-level alert naming itself, how many parts failed and why, for
  example
  `wnba_schedule_crosswalk(): 3 parts failed and were left out of the result: espn_wnba_scoreboard(20240601): HTTP 503 ...`.
  [`ncaa_wbb_teams()`](https://wehoop.sportsdataverse.org/reference/ncaa_wbb_teams.md)
  does the same for a conference page that fails, which is left out
  instead of losing every other conference’s teams.

- [`espn_wbb_scoreboard()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_scoreboard.md)
  makes one request per date. It sent four identical requests for each
  date and returned every game four times. It now takes a vector of
  dates, leaves out a date that fails and reports the failed dates in
  one alert
  (`espn_wbb_scoreboard(): 2 parts failed ...: dates=20250105: HTTP 500 ...`)
  instead of an extra “no scoreboard data” line; a date with no games
  returns no rows without a message.
  [`wbb_schedule_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wbb_schedule_crosswalk.md)
  pulls all its dates in one such call, so its failed dates are reported
  in that one
  [`espn_wbb_scoreboard()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_scoreboard.md)
  alert.
  [`espn_wnba_scoreboard()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_scoreboard.md)
  and the team-schedule wrappers already made one request per call.

- [`espn_wbb_player_career_stats()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_player_career_stats.md),
  [`espn_wbb_season_leaders()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_leaders.md),
  [`espn_wbb_game_propbets()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_propbets.md),
  [`espn_wnba_team_record()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team_record.md),
  [`espn_wbb_season_groups()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_groups.md),
  [`espn_wbb_season_weeks()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_weeks.md)
  and their WNBA twins returned an empty part with no message on a
  non-200 answer. A 404 stays quiet where it is the answer “none”:
  postseason stats for an athlete without any, leaders for a season type
  that has none, a provider without prop bets (on the first page). Team
  records, season groups and weeks answer 200 with no items when there
  is nothing, so a 404 there is a failure too. Any other status (5xx,
  401, 403, 429) is reported in one alert naming the helper, and the
  parts that succeeded are kept.

- An HTTP error answer is no longer parsed as data. The shared request
  helper turns off httr2’s status errors, and the WNBA Stats request
  helper
  [`request_with_proxy()`](https://wehoop.sportsdataverse.org/reference/request_with_proxy.md)
  (behind every `wnba_*()` Stats wrapper), the WNBA CDN wrappers
  ([`wnba_schedule()`](https://wehoop.sportsdataverse.org/reference/wnba_schedule.md),
  [`wnba_todays_scoreboard()`](https://wehoop.sportsdataverse.org/reference/wnba_todays_scoreboard.md),
  [`wnba_live_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_live_pbp.md),
  [`wnba_live_boxscore()`](https://wehoop.sportsdataverse.org/reference/wnba_live_boxscore.md)),
  [`wnba_draftboard()`](https://wehoop.sportsdataverse.org/reference/wnba_draftboard.md),
  [`wnba_homepagewidget()`](https://wehoop.sportsdataverse.org/reference/wnba_homepagewidget.md),
  the Bart Torvik and Basketball-Reference helpers and the
  per-conference pages of
  [`ncaa_wbb_teams()`](https://wehoop.sportsdataverse.org/reference/ncaa_wbb_teams.md)
  parsed the body without looking at the status. A JSON error body (a
  401 or 403) came back as rows, and an HTML error page failed with a
  JSON parse error that hid the status. They now raise a classed
  `wehoop_http_error` (also a `wehoop_fetch_error`) naming the status,
  the endpoint and the error body’s `message`, which the function’s
  error handler reports.
  [`check_status()`](https://wehoop.sportsdataverse.org/reference/check_status.md),
  used by the ESPN and Fox wrappers, raises the same error instead of
  “The API returned an error”, so their reports name the status too; it
  now accepts any 2xx status, not only 200. A 200 response is parsed as
  before.

- [`espn_wbb_game_team_roster()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_team_leaders.md)
  and
  [`espn_wnba_game_team_roster()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_team_leaders.md)
  returned 0 rows for every game: ESPN serves the game-day roster inline
  under `entries`, and the parser read only `items`. They now return one
  row per athlete, with the display name, jersey, starter, active,
  did-not-play, ejected and reason fields.

- [`fox_wnba_odds()`](https://wehoop.sportsdataverse.org/reference/fox_basketball_boxscore.md)
  and
  [`fox_wbb_odds()`](https://wehoop.sportsdataverse.org/reference/fox_basketball_boxscore.md)
  returned 0 rows: Fox moved the odds six-pack into a “six-pack” module
  under `sectionList`. Both read it there now.

- [`update_wbb_db()`](https://wehoop.sportsdataverse.org/reference/update_wbb_db.md)
  and
  [`update_wnba_db()`](https://wehoop.sportsdataverse.org/reference/update_wnba_db.md)
  failed on an existing table unless dbplyr was installed: the
  missing-games check used
  [`dplyr::tbl()`](https://dplyr.tidyverse.org/reference/tbl.html) on
  the connection, and wehoop does not declare dbplyr. It now reads the
  game ids with a plain
  [`DBI::dbGetQuery()`](https://dbi.r-dbi.org/reference/dbGetQuery.html).

- [`wnba_rapm()`](https://wehoop.sportsdataverse.org/reference/wnba_rapm.md)
  now fits an unpenalized intercept. In 3.0.0 it fit without one, so the
  ridge pushed the average points per possession into the player
  coefficients: O-RAPM came out about +9 and D-RAPM about -9 per 100
  possessions on a single game. The `o_rapm` and `d_rapm` values change:
  both are now relative to average, and each sums to 0 across players.
  The absolute O, D and total levels are a convention of the ridge fit;
  the data identify differences between players. It also fits with
  `standardize = FALSE`, so every player’s coefficient gets the same
  ridge penalty, as in Sill (2010) and other glmnet RAPM code. glmnet’s
  default standardized each 0/1 column, which penalized rarely used
  players least. In a simulation with uneven playing time this halved
  the error against the true player effects, so individual ratings and
  rankings change too, not only the level. Inputs that made glmnet error
  now return a result: when no player column correlates with the points
  (including constant points) every rating is 0, a cross-validation fold
  with constant points uses a fixed-lambda fit, and possessions with
  missing or non-finite points are dropped.

- [`wnba_rapm()`](https://wehoop.sportsdataverse.org/reference/wnba_rapm.md)
  takes `alpha`, a ridge penalty to fit at instead of the one
  cross-validation picks. At the same `alpha` it returns the same
  ratings as sportsdataverse-py, whose default is one fixed penalty for
  every WNBA season, about 1930.7.

- [`wnba_live_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_live_pbp.md)
  and
  [`wnba_live_boxscore()`](https://wehoop.sportsdataverse.org/reference/wnba_live_boxscore.md)
  got cdn.wnba.com’s “Access Denied” page on every call in 3.0.0 because
  they sent no browser headers; they now send the WNBA CDN header set.
  [`wnba_homepagewidget()`](https://wehoop.sportsdataverse.org/reference/wnba_homepagewidget.md)
  also failed on every call in 3.0.0: it assigned 19 hardcoded names to
  a season-leaders payload that now has 18 sections. It names the tables
  from the payload instead.

- [`espn_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md),
  [`espn_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md),
  the `Plays` frame of
  [`espn_wnba_game_all()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
  /
  [`espn_wbb_game_all()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md),
  and
  [`helper_espn_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/helper_espn_wnba_pbp.md)
  /
  [`helper_espn_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/helper_espn_wbb_pbp.md)
  now rebuild `home_score` / `away_score` from the scoring plays (in
  ESPN’s order, a made free throw shipped with `scoreValue` 0
  counting 1) and keep the rebuild only when its last row equals the
  official final. When the feed is missing scoring plays and ESPN’s
  score falls somewhere on its way to the final, the missing points are
  added where ESPN’s scores show them; otherwise ESPN’s per-play scores
  are kept. A new last column, `score_source` (`"rebuilt"` / `"patched"`
  / `"espn"`), says which. This repairs plays keyed late (ESPN’s score
  ran backwards and could end short of the final), WNBA 2013-2019 free
  throws, and college neutral-site games whose scores were stored on the
  wrong side. Mirrors sportsdataverse/sportsdataverse-py#830 and
  sportsdataverse/hoopR#237;
  [`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
  /
  [`load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
  carry the column once a season is republished.
  ([\#97](https://github.com/sportsdataverse/wehoop/issues/97))

- [`helper_espn_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/helper_espn_wnba_pbp.md)
  /
  [`helper_espn_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/helper_espn_wbb_pbp.md),
  which the R creation scripts of `wehoop-wnba-data` / `wehoop-wbb-data`
  run on sportsdataverse-py’s processed `json/final` payloads, no longer
  fail with “Names must be unique” on a payload whose plays already
  carry `coordinate.x.raw` / `coordinate.y.raw` (sportsdataverse-py#844
  and later). Such a payload is already transformed, so its coordinates
  are kept as they are; any other payload is transformed exactly as
  before, except that the transformed pair now puts every free throw on
  the line, matched case-insensitively: the college “MadeFreeThrow” type
  (made or missed) was transformed from ESPN’s (25, 0) (`coordinate_x` =
  +/-41.75) and now reads `coordinate_x` = +/-28, `coordinate_y` = 0, as
  in sportsdataverse-py; its raw pair still keeps ESPN’s (25, 0). A
  “MadeFreeThrow” row carrying ESPN’s “no location” sentinel (about
  -2.1e8) also lands at +/-28 on the transformed pair; its raw pair
  keeps the sentinel.
  [`espn_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
  /
  [`espn_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md)
  share the helper. Seasons already published by
  [`load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
  (wehoop-wbb-data) keep “MadeFreeThrow” `coordinate_x` at +/-41.75
  until they are republished; new processing gives +/-28.
  ([\#106](https://github.com/sportsdataverse/wehoop/issues/106))

- [`espn_wnba_team_roster()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team.md)
  /
  [`espn_wbb_team_roster()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_team.md)
  for a past season now build the roster from that season’s published
  player box scores
  ([`load_wnba_player_box()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
  /
  [`load_wbb_player_box()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)).
  ESPN’s roster endpoint ignores `?season=`, so a past season used to
  return today’s roster under the past season’s label, which also fed
  [`wnba_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wnba_player_crosswalk.md)
  /
  [`wbb_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wbb_player_crosswalk.md).
  Mirrors sportsdataverse/sportsdataverse-py#782.
  ([\#93](https://github.com/sportsdataverse/wehoop/issues/93))

- When that season’s player box scores cannot be read (not published, or
  no network),
  [`espn_wnba_team_roster()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team.md)
  /
  [`espn_wbb_team_roster()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_team.md)
  warn with the release url and return a zero-row roster with the
  documented columns instead of erroring, like wehoop’s other ESPN
  wrappers. A failed read is not cached, so the next call tries the
  download again.

- 24 WNBA Stats wrappers now default `season` to the previous season,
  `most_recent_wnba_season() - 1`, like wehoop’s other 54 WNBA Stats
  wrappers. 23 defaulted to the current season, which stats.wnba.com
  answers with empty tables until that season’s games begin: the team
  dashboards and game logs (`wnba_teamdashboardby*()`,
  [`wnba_teamdashlineups()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdashlineups.md),
  [`wnba_teamgamelog()`](https://wehoop.sportsdataverse.org/reference/wnba_teamgamelog.md),
  [`wnba_teamgamelogs()`](https://wehoop.sportsdataverse.org/reference/wnba_teamgamelogs.md),
  [`wnba_teaminfocommon()`](https://wehoop.sportsdataverse.org/reference/wnba_teaminfocommon.md),
  [`wnba_teamplayerdashboard()`](https://wehoop.sportsdataverse.org/reference/wnba_teamplayerdashboard.md),
  `wnba_teamplayeronoff*()`,
  [`wnba_teamvsplayer()`](https://wehoop.sportsdataverse.org/reference/wnba_teamvsplayer.md),
  [`wnba_teamestimatedmetrics()`](https://wehoop.sportsdataverse.org/reference/wnba_teamestimatedmetrics.md)),
  [`wnba_leaguestandingsv3()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguestandingsv3.md),
  [`wnba_playercompare()`](https://wehoop.sportsdataverse.org/reference/wnba_playercompare.md)
  and
  [`wnba_shotchartlineupdetail()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartlineupdetail.md),
  plus three that are defunct and always error
  ([`wnba_teamgamestreakfinder()`](https://wehoop.sportsdataverse.org/reference/wnba_teamgamestreakfinder.md),
  [`wnba_videodetails()`](https://wehoop.sportsdataverse.org/reference/wnba_videodetailsasset.md),
  [`wnba_videodetailsasset()`](https://wehoop.sportsdataverse.org/reference/wnba_videodetailsasset.md)).
  [`wnba_commonplayoffseries()`](https://wehoop.sportsdataverse.org/reference/wnba_commonplayoffseries.md)
  defaulted two seasons back; the previous season’s playoffs are always
  complete once the season rolls over in May. Pass `season` for another
  season.
  [`most_recent_wnba_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wnba_season.md)
  rolls over in May, so from January to April the default is two seasons
  back from the one about to start.
  [`wnba_draftboard()`](https://wehoop.sportsdataverse.org/reference/wnba_draftboard.md)
  keeps the current year, which is already the latest completed draft,
  and
  [`wnba_teams()`](https://wehoop.sportsdataverse.org/reference/wnba_teams.md)
  keeps the current season so expansion teams appear. sportsdataverse-py
  uses the same previous-season rule, and hoopR adopts it in
  sportsdataverse/hoopR#225.
  ([\#89](https://github.com/sportsdataverse/wehoop/issues/89))

- [`wnba_todays_scoreboard()`](https://wehoop.sportsdataverse.org/reference/wnba_todays_scoreboard.md)
  returned nothing on every call: it sent no browser headers, and
  cdn.nba.com answered with a 403 “Access Denied” page. It also read
  cdn.nba.com’s `todaysScoreboard_10.json`, which has been frozen at
  2020-10-06; it now reads the current one on cdn.wnba.com. The four CDN
  wrappers
  ([`wnba_live_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_live_pbp.md),
  [`wnba_live_boxscore()`](https://wehoop.sportsdataverse.org/reference/wnba_live_boxscore.md),
  [`wnba_schedule()`](https://wehoop.sportsdataverse.org/reference/wnba_schedule.md)
  and
  [`wnba_todays_scoreboard()`](https://wehoop.sportsdataverse.org/reference/wnba_todays_scoreboard.md))
  now share one header set that adds Chrome’s client hints and fetch
  metadata, as hoopR’s NBA CDN wrappers do. The old set only worked over
  HTTP/2; over HTTP/1.1 cdn.nba.com answered 403 and cdn.wnba.com a 200
  HTML page instead of the JSON (verified on Windows R). On a day
  without games the scoreboard now returns an empty result instead of
  printing an `unnest` error (a payload with no games list at all is
  still reported), and a warning raised while parsing no longer discards
  the result: the wrappers’ `warning` handler abandoned the parse at the
  first warning. New offline tests parse captured cdn.wnba.com payloads.
  ([\#87](https://github.com/sportsdataverse/wehoop/issues/87))

- [`wbb_team_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wbb_team_crosswalk.md)
  now reads every source as of the requested season, matching the
  sportsdataverse-py builder (sportsdataverse-py
  [\#604](https://github.com/sportsdataverse/wehoop/issues/604) /
  [\#605](https://github.com/sportsdataverse/wehoop/issues/605)) that
  `wehoop-wbb-data` runs by default
  ([\#86](https://github.com/sportsdataverse/wehoop/issues/86)):

  - `espn_conference` is the conference each team was in that season,
    under that season’s name, from the `wbb_groups` release. It used to
    be today’s ESPN name. The ESPN Core v2 group walk is gone.
  - `fox_section` comes from Fox’s `league/standings?groupId=&season=`
    for that season (2018-19 on; earlier seasons get `NA`), not today’s
    standings. Fox lists teams under the conference they join the next
    season, so `fox_section` is `NA` where it disagrees with
    `espn_conference`, or where fewer than two teams that stay put the
    next season confirm the Fox conference. `fox_team_id` is kept.
  - A blocked (403) or empty Torvik response now raises an error of
    class `crosswalk_source_error` instead of writing an all-`NA`
    `bart_conf`. Seasons before 2021 skip Torvik, whose women’s data
    starts there.
  - Any failed source (ESPN, Fox, Torvik, or the conference reference)
    now raises instead of being reported and returned as an empty
    tibble.
  - The team list is that season’s Division I membership, not today’s:
    ESPN’s Division I group for the season and the `wbb_groups`
    conference reference, plus any team listed under a Division I
    conference in at least ten distinct games on that season’s schedule
    ([`load_wbb_schedule()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)).
    This adds the reclassifying programs ESPN’s women’s group leaves out
    (Southern Indiana, Stonehill, Le Moyne, Queens, Lindenwood and East
    Texas A&M in 2024-2027), the conferences missing from ESPN’s early
    groups (the Ohio Valley and Southland in 2003), and drops programs
    that had left or not yet joined. The team counts match the NCAA’s
    Division I list for 2016, 2020 and 2023-2027 and Torvik’s for
    2021-2026; in 2003 and 2010 they also count reclassifying programs
    the NCAA list leaves out. Four teams still miss their Torvik match,
    as on main (New Orleans, St. Thomas and both Saint Francis
    programs). Names stay ESPN’s current ones; a program ESPN no longer
    lists keeps that season’s, and so does any name field ESPN’s current
    list leaves blank. A season whose schedule file is not published yet
    (early October) raises an error. The live builder now differs from
    the sportsdataverse-py builder the published
    [`load_wbb_team_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_crosswalk.md)
    files come from.
    ([\#105](https://github.com/sportsdataverse/wehoop/issues/105),
    [\#143](https://github.com/sportsdataverse/wehoop/issues/143))

- [`espn_wbb_season_group_teams()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_group.md)
  and
  [`espn_wnba_season_group_teams()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_group.md)
  read every page instead of stopping at the first 200 teams (ESPN’s
  women’s Division I group has more than 350).
  ([\#143](https://github.com/sportsdataverse/wehoop/issues/143))

- [`bart_wbb_ratings()`](https://wehoop.sportsdataverse.org/reference/bart_wbb_ratings.md)
  returned an empty tibble for 2021 and 2022: those files quote one
  header, `fread()` warns while fixing it, and the warning discarded the
  season. That warning is no longer fatal.
  ([\#86](https://github.com/sportsdataverse/wehoop/issues/86))

- [`update_wbb_db()`](https://wehoop.sportsdataverse.org/reference/update_wbb_db.md),
  [`update_wnba_db()`](https://wehoop.sportsdataverse.org/reference/update_wnba_db.md)
  and
  [`update_wnba_stats_db()`](https://wehoop.sportsdataverse.org/reference/update_wnba_stats_db.md)
  no longer write to the working directory by default. `dbdir` now
  defaults to the per-user data directory
  `tools::R_user_dir("wehoop", "data")` (created on first use, with a
  message naming it). To keep using a database in the working directory,
  pass `dbdir = "."`.

- Every `load_*()` loader given a `dbConnection` now writes nothing when
  no file was read. Most stopped with a database error (“`x` must be
  character or SQL”) that hid the failed download.

#### **Loader seasons and join ids**

- Every `load_wbb_*()`, `load_wnba_*()`, `load_ncaa_wbb_*()` and model
  loader now checks the requested seasons against what is published. The
  minimum season is the first season actually released (team and player
  box scores accept 2004-05,
  [`load_wbb_ratings()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md)
  starts at 2009, WBB rosters at 2026, WNBA rosters at 2024, the WNBA
  draft at 2018), and a season missing from the release is an error that
  names the published range.
  ([\#109](https://github.com/sportsdataverse/wehoop/issues/109))
- Called with its default season, a loader whose newest season is not
  published yet (WBB 2027 before the first games) reads the newest
  published season and says so. An explicit request for an unpublished
  season still returns an empty table with a warning.
  ([\#109](https://github.com/sportsdataverse/wehoop/issues/109))
- Seasons published only as parquet (some WBB box scores, the WNBA draft
  2018-2025) are read with arrow when it is installed.
  ([\#109](https://github.com/sportsdataverse/wehoop/issues/109))
- [`most_recent_wbb_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wbb_season.md)
  and
  [`most_recent_wnba_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wnba_season.md)
  return an integer.
  ([\#109](https://github.com/sportsdataverse/wehoop/issues/109))
- WNBA and WBB `game_id`/`athlete_id` and the crosswalk
  `wnba_*`/`espn_*` ids are integer at load, so they join with the WNBA
  Stats and ESPN tables (`wnba_game_id` stays character).
  ([\#109](https://github.com/sportsdataverse/wehoop/issues/109))
- The 13 `load_ncaa_wbb_*()` loaders return their numeric join ids as
  integer too: `contest_id`, `espn_game_id`, the `*ncaa_team_id` /
  `*espn_team_id` columns, `player_id`, the `player_*_id` and on-court
  `home_*_player_id` / `away_*_player_id` columns, `shooter_player_id`,
  the RAPM-within-team and team-rosters `team_id` and the team-ids `id`.
  The release publishes them as character. Columns holding names or
  hashes (the shots `team_id` / `shooter_id`, the lineups
  `player_1`-`player_5` and `lineup_id`, the RAPM `person_id`) stay
  character.
- [`load_wnba_stats_metric_curves()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_metric_curves.md)
  and
  [`load_wnba_stats_rolling_windows()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_rolling_windows.md)
  return `entity_id` and `team_id` as integer, like the other WNBA Stats
  ids. The release files publish them as character.
- A loader id that is not a whole number (`"1.5"`) now becomes `NA` with
  a warning when it is cast to integer, instead of being truncated
  without one.
- Three new loaders read the static stats.ncaa.org to ESPN tables on the
  `wbb_crosswalk` release:
  [`load_wbb_ncaa_espn_team_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_ncaa_espn_team_crosswalk.md)
  (one row per season and stats.ncaa.org team id, 2009-10 onward, with
  the ESPN team and each source’s conference; the table behind
  sportsdataverse-py’s `ncaa_espn_team_crosswalk(league = "wbb")`),
  [`load_wbb_ncaa_espn_schools()`](https://wehoop.sportsdataverse.org/reference/load_wbb_ncaa_espn_team_crosswalk.md)
  (one row per NCAA school) and
  [`load_wbb_ncaa_espn_school_seasons()`](https://wehoop.sportsdataverse.org/reference/load_wbb_ncaa_espn_team_crosswalk.md)
  (each school’s stats.ncaa.org team id per sport and season). They link
  the `load_ncaa_wbb_*()` tables to the ESPN-based `load_wbb_*()`
  tables; `espn_team_id` and `espn_conference_id` are integer.
- The ESPN WBB/WNBA game helpers return the home team’s default logo
  rather than its dark-mode variant.
  ([\#109](https://github.com/sportsdataverse/wehoop/issues/109))
- [`tail()`](https://rdrr.io/r/utils/head.html) works on the result of
  every loader and every function that returns a `wehoop_data` tibble.
  The class vector they set, in the loaders and in `make_wehoop_data()`,
  still listed `data.table`, so
  [`tail()`](https://rdrr.io/r/utils/head.html) failed with “Can’t
  subset columns past the end” (the bug fixed in hoopR as
  [hoopR#88](https://github.com/sportsdataverse/hoopR/issues/88)). The
  class is now `wehoop_data` / `tbl_df` / `tbl` / `data.frame`.
- A slow release download no longer drops a season from a multi-season
  load. The `.rds` and `.parquet` readers behind every release-backed
  `load_*()` loader raise the download timeout to at least 150 seconds
  (a larger `options(timeout)` is kept, and the option is restored
  afterwards) and retry a failed download twice. A 404 is not retried.
  If a file still fails, the warning names its URL and says the result
  is incomplete; the seasons that loaded are still returned.
- The release `.csv` files behind the 28 `*_manifest()` loaders get the
  same raised timeout and retries. A manifest that still fails warns
  with its URL and then raises the error, as before.
- [`update_wbb_db()`](https://wehoop.sportsdataverse.org/reference/update_wbb_db.md)
  and
  [`update_wnba_db()`](https://wehoop.sportsdataverse.org/reference/update_wnba_db.md)
  build from the published releases. They took their seasons from a list
  of games that is not kept current: the women’s college one had no
  2026-27 season.
- [`update_wbb_db()`](https://wehoop.sportsdataverse.org/reference/update_wbb_db.md)
  and
  [`update_wnba_db()`](https://wehoop.sportsdataverse.org/reference/update_wnba_db.md)
  bring an existing table up to date. The check for missing games read
  the first four digits of a game id as its season, so it never added
  anything. Each season that lacks a published game is now downloaded
  again and replaced.
- The same two functions write one season at a time, since the full
  women’s college table (21 million plays, about 10 GB) does not fit in
  memory, and they,
  [`load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
  and
  [`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
  add the columns an existing table lacks. A season’s old rows go only
  once its new ones are downloaded, and nothing is changed when a
  schedule cannot be read.
- Release `.csv` and `.parquet` files are now downloaded with the
  `"libcurl"` method whatever `options(download.file.method)` says: with
  `"curl"`, an HTTP 503 error page was read as csv and the raised
  timeout did not apply.

#### **Deprecations**

- The eight hustle and video wrappers deprecated in 3.0.0
  ([`wnba_boxscorehustlev2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscorehustlev2.md),
  [`wnba_hustlestatsboxscore()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoreplayertrackv2.md),
  [`wnba_leaguehustlestatsplayer()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguehustlestatsplayer.md),
  [`wnba_leaguehustlestatsplayerleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguehustlestatsplayer.md),
  [`wnba_leaguehustlestatsteam()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguehustlestatsplayer.md),
  [`wnba_leaguehustlestatsteamleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguehustlestatsplayer.md),
  [`wnba_videodetails()`](https://wehoop.sportsdataverse.org/reference/wnba_videodetailsasset.md),
  [`wnba_videodetailsasset()`](https://wehoop.sportsdataverse.org/reference/wnba_videodetailsasset.md))
  stay exported in 3.1.0. They will be removed in a future release, no
  earlier than 3.2.0.
  ([\#109](https://github.com/sportsdataverse/wehoop/issues/109))

#### **Internal**

- Examples that call stats.wnba.com or basketball-reference.com now run
  only in interactive sessions.
  ([\#109](https://github.com/sportsdataverse/wehoop/issues/109))
- Long-running examples now run only in interactive sessions:
  [`wnba_schedule_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wnba_schedule_crosswalk.md)
  (one ESPN scoreboard per game date) and the multi-MB season loaders
  ([`load_ncaa_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md),
  `_shots()`, `_lineups()`, `_matchup_stints()`, `_possessions()`,
  `_player_box()`;
  [`load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md),
  [`load_wbb_shots()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md),
  [`load_wbb_game_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md),
  [`load_wbb_player_box()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md);
  [`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md);
  [`load_wnba_stats_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md)).
  The
  [`fox_wbb_teams_all()`](https://wehoop.sportsdataverse.org/reference/fox_wbb_teams_all.md)
  and
  [`wbb_team_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wbb_team_crosswalk.md)
  examples make fewer calls, and the
  [`nbl_rosetta_matches()`](https://wehoop.sportsdataverse.org/reference/nbl_rosetta_matches.md)
  example reads the smaller WNBL season.
  ([\#118](https://github.com/sportsdataverse/wehoop/issues/118))
- The
  [`load_wnba_stats_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md),
  [`load_wnba_draft()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
  and
  [`load_wbb_game_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
  help pages each document about a dozen loaders. Each page now runs two
  cheap loader examples, and the others run only in interactive
  sessions. The
  [`wjbl_pbp()`](https://wehoop.sportsdataverse.org/reference/wjbl_pbp.md)
  call runs only in interactive sessions (its route takes 5 to 10 s),
  and its page runs a
  [`wjbl_game()`](https://wehoop.sportsdataverse.org/reference/wjbl_game.md)
  call instead. The
  [`atrium_player_stats()`](https://wehoop.sportsdataverse.org/reference/atrium_player_stats.md)
  call is interactive-only too, and its page runs
  [`atrium_players()`](https://wehoop.sportsdataverse.org/reference/atrium_players.md)
  instead. So is
  [`espn_wbb_teams()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_teams.md)
  (one request per conference), and its page runs
  [`espn_wbb_conferences()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_conferences.md)
  instead. On the
  [`espn_wbb_game_all()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md)
  and
  [`espn_wnba_game_all()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
  pages, the team box, player box and game roster examples run only in
  interactive sessions. The
  [`nbl_rosetta_matches()`](https://wehoop.sportsdataverse.org/reference/nbl_rosetta_matches.md)
  example asks for 10 matches (`limit = 10`).
- Tests that call live APIs are gated behind their `*_TESTS` toggles and
  skip on CRAN and CI; CI adds R-devel, urlchecker and test-coverage
  jobs, and the toggles are read from repository variables.
  ([\#107](https://github.com/sportsdataverse/wehoop/issues/107))
- The ESPN and Fox wrappers have offline tests:
  `tests/testthat/test-espn_offline.R` and `test-fox_offline.R` replay
  HTTP responses recorded once by
  `data-raw/http_fixtures/record_fixtures.R`, so they run on CI with no
  network. The fixtures stay out of the built package (`.Rbuildignore`)
  and the tests skip without them. `test-wnba_stats_offline.R` does the
  same for 124 WNBA Stats calls, on responses sportsdataverse-py and
  wehoop-wnba-stats-raw had already saved; nothing is requested from
  stats.wnba.com to build it. Offline tests also cover the loaders’
  database write path and the `update_*_db()` functions, with the
  release reads mocked.

#### **New data loaders**

- Eight new loaders read the `wbb_groups` and `wnba_groups` releases on
  sportsdataverse-data, which record conference and division membership
  as it was each season rather than back-applying today’s alignment:
  [`load_wbb_groups()`](https://wehoop.sportsdataverse.org/reference/load_wbb_groups.md)
  /
  [`load_wnba_groups()`](https://wehoop.sportsdataverse.org/reference/load_wbb_groups.md)
  (one row per lineage, with one `group_id` kept across renames),
  [`load_wbb_group_seasons()`](https://wehoop.sportsdataverse.org/reference/load_wbb_group_seasons.md)
  /
  [`load_wnba_group_seasons()`](https://wehoop.sportsdataverse.org/reference/load_wbb_group_seasons.md)
  (names, parent group and member count as of each season),
  [`load_wbb_group_aliases()`](https://wehoop.sportsdataverse.org/reference/load_wbb_group_aliases.md)
  /
  [`load_wnba_group_aliases()`](https://wehoop.sportsdataverse.org/reference/load_wbb_group_aliases.md)
  (the names and ids ESPN, NCAA and WNBA Stats use for each group) and
  `load_wbb_team_group_seasons(seasons)` (2002 onward, ending years) /
  `load_wnba_team_group_seasons(seasons)` (1997 onward), one row per
  team per season. The loaders read parquet, not the tags’ csv copies,
  so `team_id` stays character.
  ([\#85](https://github.com/sportsdataverse/wehoop/issues/85))
- Four more loaders read the provider alias tables in the same releases:
  [`load_wbb_team_aliases()`](https://wehoop.sportsdataverse.org/reference/load_wbb_team_aliases.md)
  /
  [`load_wnba_team_aliases()`](https://wehoop.sportsdataverse.org/reference/load_wbb_team_aliases.md)
  map a Fox, Yahoo, 247Sports, On3, Torvik, NCAA or WNBA Stats team id
  or name to the ESPN `team_id`, and
  [`load_wbb_player_aliases()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_aliases.md)
  /
  [`load_wnba_player_aliases()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_aliases.md)
  map an NCAA, Fox, Yahoo or WNBA Stats player id to the ESPN
  `athlete_id`. Each row carries the seasons it holds (`valid_from` /
  `valid_to`), how it was matched and where it came from.
- Six WNBA Stats release tags that had no wehoop loader now have one,
  named as in sportsdataverse-py:
  [`load_wnba_stats_game_lineups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_game_lineups.md)
  (the ten players on court at every play-by-play event, 1997 onward),
  [`load_wnba_stats_player_boxscores()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_player_boxscores.md)
  /
  [`load_wnba_stats_team_boxscores()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_player_boxscores.md)
  (`boxscoretraditionalv3` box scores, 2026 onward),
  [`load_wnba_stats_metric_curves()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_metric_curves.md)
  (field-goal percentage by shot distance for the league, each team and
  each player, 1997 onward),
  [`load_wnba_stats_rolling_windows()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_rolling_windows.md)
  (player shooting over her last 50 and 200 attempts, 1997 onward) and
  [`load_wnba_stats_team_strength()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_team_strength.md)
  (adjusted team ratings, strength of schedule, pace and the four
  factors, each with its rank, percentile and sample, 1997 onward). They
  accept only published seasons.
- [`load_ncaa_wbb_linescore()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_linescore.md),
  [`load_ncaa_wbb_team_stats()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_linescore.md)
  and
  [`load_ncaa_wbb_officials()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_linescore.md)
  read three new releases of stats.ncaa.org women’s college basketball
  games: points by period, both teams’ statistics by period, and the
  officials who worked each game. The first season is 2027 (2026-27).
  The Python twins have the same names.
- [`load_wbb_adjusted_breakdowns()`](https://wehoop.sportsdataverse.org/reference/load_wbb_adjusted_breakdowns.md)
  reads the new `wbb_adjusted_breakdowns` release: shooting, shooting
  allowed, offensive rebounds, offensive rebounds allowed and opponents’
  share of threes for every women’s Division I team, adjusted for the
  opponents it played, 2017 to 2026.
- [`load_wbb_head_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wbb_head_coaches.md)
  (2011 to 2026) and
  [`load_wbb_assistant_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wbb_assistant_coaches.md)
  (2024 to 2026) read two new releases of women’s college basketball
  coaches: each head coach with the games of each spell, and each team’s
  assistants. Part of the first table and all of the second come from
  Wikipedia, so both are under CC BY-SA 4.0: credit Wikipedia and
  SportsDataverse. The Python twins have the same names.
- [`load_ncaa_wbb_blended_rating()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_blended_rating.md)
  reads the new `ncaa_wbb_blended_rating` release: one rating per
  women’s college basketball player per season, 2013 onward, in points
  per 100 possessions against an average Division I player, from the box
  score and on-court results together, with its offense and defense
  parts. Players under 1,000 possessions are listed without a rating.
  The Python twin has the same name.
- Seven loaders for tables sportsdataverse-data builds from the
  published play-by-play, box scores, officials and shots, named as in
  sportsdataverse-py:
  [`load_wnba_official_seasons()`](https://wehoop.sportsdataverse.org/reference/load_wnba_official_seasons.md)
  /
  [`load_wbb_official_seasons()`](https://wehoop.sportsdataverse.org/reference/load_wbb_official_seasons.md)
  (how the games each official worked were played),
  [`load_wnba_game_team_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_team_splits.md)
  /
  [`load_wbb_game_team_splits()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_team_splits.md)
  and
  [`load_wnba_game_player_splits()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_player_splits.md)
  /
  [`load_wbb_game_player_splits()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_player_splits.md)
  (transition, second-chance, points-off-turnover and shot-zone splits
  by game), and
  [`load_wnba_shot_lineups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_lineups.md)
  (every WNBA shot since 1997 with the ten players on the court).
- Six loaders for WNBA releases only the Python package could read:
  [`load_wnba_game_on_off()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_on_off.md)
  (the team’s results with each player on and off the floor),
  [`load_wnba_game_stints()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_stints.md)
  (each stretch a player was on the floor) and
  [`load_wnba_game_units()`](https://wehoop.sportsdataverse.org/reference/load_wnba_game_units.md)
  (every unit of one to five teammates), all since 1997;
  [`load_wnba_stats_gravity()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_gravity.md)
  (wnba.com’s gravity scores, 2025 onward); and
  [`load_wnba_injuries()`](https://wehoop.sportsdataverse.org/reference/load_wnba_injuries.md)
  and
  [`load_wnba_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wnba_coaches.md)
  (ESPN’s injury list and head coaches, saved daily since September 8
  and December 16, 2026). The Python twins have the same names.
- Four loaders for the season tables wehoop-wbb-data and
  wehoop-wnba-data build from the box scores and the shots, named as in
  sportsdataverse-py:
  [`load_wbb_rolling_windows()`](https://wehoop.sportsdataverse.org/reference/load_wbb_rolling_windows.md)
  (every Division I shooter’s field-goal and three-point percentage over
  her last 50 and 200 attempts, 2004 onward),
  [`load_ncaa_wbb_metric_curves()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_metric_curves.md)
  (field-goal percentage by shot distance for the league, each team and
  each player, 2019 onward), and
  [`load_wbb_percentiles()`](https://wehoop.sportsdataverse.org/reference/load_wbb_percentiles.md)
  /
  [`load_wnba_percentiles()`](https://wehoop.sportsdataverse.org/reference/load_wnba_percentiles.md)
  (2004 onward), the 1st to 99th percentile of a season’s team-games for
  24 box-score rates.
- [`load_wbb_team_adjustment_ledger()`](https://wehoop.sportsdataverse.org/reference/load_wbb_team_adjustment_ledger.md)
  shows how each game adds up to a women’s college team’s
  opponent-adjusted rating in
  [`load_wbb_ratings()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md):
  one row per team per game with the game’s efficiency, the opponent’s
  rating, the home edge, the game’s own adjusted margin, its share of
  the season `adj_em` (`contribution_em`) and how far it moved it
  (`loo_influence`). The two tables agree to about 0.001, except in 2021
  (up to 0.25) and when one file of the current season was rebuilt after
  the other. Seasons 2017 onward, the same table as in
  sportsdataverse-py; needs `arrow`.
- [`load_wnba_stats_matchups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_matchups.md)
  reads the new `wnba_stats_matchups` release: one row per (offensive
  player, defender) pair per season, season type and per mode, 2023
  onward, with
  [`load_wnba_stats_matchups_manifest()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_matchups.md)
  for its manifest. The playoffs rows are summed from each playoff
  game’s `boxscorematchupsv3` matchups, since stats.wnba.com serves no
  playoff season table; there are no 2026 playoffs, and the 2026 regular
  season lacks 111 of its 330 games upstream.
- Two loaders for published releases that only sportsdataverse-py could
  read, named as there:
  [`load_wnba_stats_shot_quality()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_shot_quality.md)
  (wnba.com’s average shot quality per qualified shooter per season
  type, 2025 onward) and
  [`load_wnba_team_power_index()`](https://wehoop.sportsdataverse.org/reference/load_wnba_team_power_index.md)
  (ESPN’s Basketball Power Index, 2023 onward; one row per team per day
  from 2026, so keep the latest `as_of_date`; needs `arrow`).
- Four WNBA model releases published by sportsdataverse-py have loaders,
  named as there:
  [`load_wnba_current_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_current_impact.md)
  (each player’s current offensive, defensive and net impact per 100
  entering each weekly `as_of` date, 2007 onward; filter to one `as_of`
  for a point-in-time table),
  [`load_wnba_shot_value_players()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_players.md)
  /
  [`load_wnba_shot_value_teams()`](https://wehoop.sportsdataverse.org/reference/load_wnba_shot_value_teams.md)
  (field-goal points above the zone model’s expectation and
  shot-selection quality, from the `wnba_shot_value` release, 1997
  onward) and
  [`load_wnba_playtype_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_playtype_impact.md)
  (matchup defensive RAPM per defender, 2023 onward, when
  stats.wnba.com’s matchup data starts). They accept seasons from each
  release’s first season through the current one and return the ids as
  integer. When the current season has no file yet, the default season
  falls back to the newest published one with a message, while an
  explicit request for it warns and returns an empty table.
- [`load_wnba_stats_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md)
  no longer requests the unpublished 2019 season: `seasons = TRUE` (and
  [`update_wnba_stats_db()`](https://wehoop.sportsdataverse.org/reference/update_wnba_stats_db.md))
  leave it out, and an explicit 2019 warns and is skipped without a
  download.

#### **WNBA referee assignments (`wnba_referee_assignments()`)**

New live wrapper for official.nba.com’s `get-game-officials` feed.
Returns a list of two tibbles for a given date: `officials` (long, one
row per game x crew slot, with `crew_position` 1-4) and `replay_center`.
Team and official ids are integer (`game_id` is a 10-character string),
the schema is identical on a date with no games (zero-row tibbles), and
a field the feed omits comes back as `NA`. Failures are classed
conditions inheriting `wehoop_error`: `wehoop_no_data` (HTTP 404, or an
S3 `AccessDenied` 403 – no report for the date) and `wehoop_fetch_error`
(any other non-200, an empty or non-JSON body, a missing or malformed
`wnba` `Table`/`Table1` block – including a game row without a `game_id`
or a replay-center row without a name – or a transport failure). A date
the feed holds nothing on for the WNBA (2015 to 2017, or crews not
posted yet) returns zero rows. Mirrors the sportsdataverse-py
`nba_referee_assignments()` parity port. Port of the scraping logic in
[atlhawksfanatic/L2M](https://github.com/atlhawksfanatic/L2M) (MIT). It
raises the `httr2` and `testthat` floors (see Dependencies).
([\#84](https://github.com/sportsdataverse/wehoop/issues/84))

#### **Dependencies**

- Imports trimmed so `R CMD check` no longer notes too many non-default
  packages. glmnet and Matrix moved to Suggests:
  [`wnba_rapm()`](https://wehoop.sportsdataverse.org/reference/wnba_rapm.md)
  now needs them installed (it says so with an install prompt if they
  are missing). stringdist moved to Suggests: the live player-crosswalk
  builders
  [`wnba_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wnba_player_crosswalk.md)
  and
  [`wbb_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wbb_player_crosswalk.md)
  now need it; the cached `load_*_crosswalk()` loaders do not. magrittr,
  lubridate and xml2 are no longer dependencies (`%>%` still comes from
  dplyr; date parsing now uses base R with the same results).
  ([\#102](https://github.com/sportsdataverse/wehoop/issues/102))
- `withr` is a new Import (the international families scope their
  options with it).
  ([\#100](https://github.com/sportsdataverse/wehoop/issues/100))
- `jsonlite` now has a `(>= 1.6)` floor, the release that added
  `parse_json()`. The `httr2` floor rises to 1.2.0, to make several
  requests at once, and the `testthat` floor (Suggests) rises to 3.1.9:
  `local_mocked_bindings(.package = )` needs 3.1.7, and `expect_in()`,
  already used across the test suite, needs 3.1.9.
  ([\#84](https://github.com/sportsdataverse/wehoop/issues/84))
- `Rcpp` and `RcppParallel` are no longer Imports (wehoop has no
  compiled code), and `usethis` is no longer in Suggests: the
  `update_*_db()` messages use cli.
  ([\#109](https://github.com/sportsdataverse/wehoop/issues/109))
- `tibble` moved from Suggests to Imports: the ESPN wrappers call it
  unconditionally.
- cachem, crayon, ggrepel, gh, memoise, piggyback and tictoc are no
  longer in Suggests; nothing in the package, its tests or its vignettes
  used them.

#### **Documentation**

- [`load_wnba_stats_schedule()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md)
  names the right source on its help page: `leaguegamelog`, not
  `leaguegamefinder`.
- New article on the women’s college player rating
  ([`load_ncaa_wbb_blended_rating()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_blended_rating.md)):
  how it works, how it did on later games and what it can’t do. The WNBA
  player impact article covers the dated ratings of
  [`load_wnba_current_impact()`](https://wehoop.sportsdataverse.org/reference/load_wnba_current_impact.md).
- The win probability article describes the model in the current files:
  fitted on 2022, 2023 and 2025, on every published season. The pregame
  number blends in last season from 2010 on.
- The spread columns of
  [`load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
  and
  [`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
  hold ESPN’s betting line where it published one and `NA` elsewhere.
  The help pages and two articles still called them placeholders.
- `citation("wehoop")` now gives the release year and the CRAN DOI
  (`10.32614/CRAN.package.wehoop`).
- The help page of every release loader now has a Source section that
  links the sportsdataverse-data release tag each loader reads, 60 tags
  in all.
- The README has a data status table for the release-data producers
  ([\#88](https://github.com/sportsdataverse/wehoop/issues/88)), a
  companion-package section, and one line per function family. The
  README, vignettes and contributor guides give the current counts (180
  ESPN wrappers, 782 exports, 116 `load_*()` loaders).
- Every column listed on a help page now has a description; about 1,850
  had none. The rank columns of the WNBA Stats API tables say which end
  is rank 1, which differs between tables, and the help of six functions
  now gives the column names the API returns (such as
  `NBA_FANTASY_PTS`).
- [`load_ncaa_wbb_rapm_within_team()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md)
  documented `rapm_net` as `rapm_off + rapm_def`. The data has
  `rapm_net = rapm_off - rapm_def`, because `rapm_def` is on a
  points-allowed scale (lower is better). The docs now say so.
- [`load_ncaa_wbb_rapm()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md)
  documents `drapm` as positive-is-good, the opposite of the within-team
  file’s `rapm_def`, so the two sign conventions read side by side.
- The returns tables of the three model loaders now list every column of
  the published files:
  [`load_wnba_player_impact()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md)
  76 (was 28; adds the `_n`, `_rank` and `_pct` columns of each of the
  16 ratings),
  [`load_wbb_ratings()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md)
  16 (was 11; adds `adj_o_blend`, `adj_d_blend`, `adj_em_blend`,
  `rank_blend` and `prior_games`) and
  [`load_wbb_player_value()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md)
  9 (was 8; adds `qualified`). `o_adj_rapm` / `d_adj_rapm` were
  documented as adjusted for minutes/possession stability; they are RAPM
  with a ridge prior toward SPM (last season’s in the regular season,
  this season’s regular-season SPM in the playoffs).
  [`load_wbb_player_value()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md)
  documented `player_id` as a stats.ncaa.org id; it is the ESPN athlete
  id. The team-ratings and player-value articles no longer say 2015 is
  missing, that there is no preseason prior, or that older files lack
  `qualified`.
- The installed help is a third smaller (4.4 MB to 3.0 MB). The help
  pages of the 9 largest function families (ESPN WNBA and WBB, WNBA
  Player and Team, FIBA, TBF, SCB, NBL Rosetta, WJBL) link to one family
  index page
  ([`?family_espn_wnba`](https://wehoop.sportsdataverse.org/reference/family_espn_wnba.md),
  [`?family_tbf`](https://wehoop.sportsdataverse.org/reference/family_tbf.md),
  …) in “See also” instead of listing every other member. Each
  international family’s shared notes (source, terms, coverage, error
  classes) print once, on the family’s first topic, and the other topics
  link there. The per-competition alias pages and six topics whose
  returns table repeated a sibling’s link to that table instead of
  copying it, and the nine `tbf_leaders_*()` wrappers share one page
  ([`?tbf_leaders`](https://wehoop.sportsdataverse.org/reference/tbf_leaders.md)).
  No export changes.
- Help pages no longer name functions that do not exist:
  [`espn_wbb_game_play()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_play.md)
  and
  [`espn_wnba_game_play()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_play.md)
  point at
  [`espn_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md)
  /
  [`espn_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
  for play ids, and
  [`espn_wbb_season_ranking()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_ranking.md)
  /
  [`espn_wnba_season_ranking()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_ranking.md)
  link
  [`espn_wbb_week_ranking()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_week_ranking.md)
  /
  [`espn_wnba_week_ranking()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_week_ranking.md)
  for the ranked teams instead of an unfilled template name.

## **wehoop 3.0.0**

CRAN release: 2026-08-24

#### **WBB cross-source crosswalk (`wbb_*_crosswalk` / `load_wbb_*_crosswalk`)**

Three new live builders —
[`wbb_team_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wbb_team_crosswalk.md),
[`wbb_schedule_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wbb_schedule_crosswalk.md),
[`wbb_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wbb_player_crosswalk.md)
— and three cached loaders —
[`load_wbb_team_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_crosswalk.md),
[`load_wbb_schedule_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_crosswalk.md),
[`load_wbb_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_crosswalk.md)
— link ESPN, Fox Sports (Bifrost), and Bart Torvik
(barttorvik.com/ncaaw) WBB team/game/player identities into wide,
one-row-per-entity tibbles keyed on `espn_team_id`. Team and schedule
crosswalks use deterministic normalized-name joins with curated alias
tables for known ESPN/Fox/Torvik name divergences (e.g. “UConn” /
“Connecticut”, “Ole Miss” / “Mississippi”); player matching uses blocked
Jaro-Winkler fuzzy matching with jersey tiebreakers
(`min_confidence = 0.92`). Yahoo columns are NA placeholders reserved
for a future source.

Two new women’s Bart Torvik scrapers —
[`bart_wbb_ratings()`](https://wehoop.sportsdataverse.org/reference/bart_wbb_ratings.md)
(T-Rank team ratings) and
[`bart_wbb_game_schedule()`](https://wehoop.sportsdataverse.org/reference/bart_wbb_game_schedule.md)
(full season schedule + results) — pull CSV/JSON from
barttorvik.com/ncaaw. A new
[`fox_wbb_teams_all()`](https://wehoop.sportsdataverse.org/reference/fox_wbb_teams_all.md)
enumerator walks unseen Fox team ids to assemble the complete WBB team
directory (single
[`fox_wbb_teams()`](https://wehoop.sportsdataverse.org/reference/fox_basketball_standings.md)
calls only return one conference at a time). Parallels the WNBA
crosswalk surface added in the same release.

#### **WNBA cross-source crosswalk (`wnba_*_crosswalk` / `load_wnba_*_crosswalk`)**

Three new live builders —
[`wnba_team_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wnba_team_crosswalk.md),
[`wnba_schedule_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wnba_schedule_crosswalk.md),
[`wnba_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wnba_player_crosswalk.md)
— and three cached loaders —
[`load_wnba_team_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_crosswalk.md),
[`load_wnba_schedule_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_crosswalk.md),
[`load_wnba_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_crosswalk.md)
— link ESPN, WNBA Stats API, and Fox Sports team/game/player identities
into wide, one-row-per-entity tibbles.
[`wnba_team_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wnba_team_crosswalk.md)
and
[`wnba_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wnba_player_crosswalk.md)
are keyed on `espn_team_id`;
[`wnba_schedule_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wnba_schedule_crosswalk.md)
is keyed on `espn_game_id`. Team and schedule crosswalks use
deterministic normalized-name joins; player matching uses blocked
Jaro-Winkler fuzzy matching with jersey/DOB tiebreakers
(`min_confidence = 0.92`). Yahoo columns are NA placeholders reserved
for a future source. A new
[`fox_wnba_teams()`](https://wehoop.sportsdataverse.org/reference/fox_basketball_standings.md)
/
[`fox_wbb_teams()`](https://wehoop.sportsdataverse.org/reference/fox_basketball_standings.md)
wrapper provides the Fox Bifrost team directory used by the crosswalk
engine. Cached artifacts are backed by the `wnba_crosswalk` release tag
in `sportsdataverse-data`.

#### **Fox Sports basketball wrappers (`fox_wnba_*` / `fox_wbb_*`)**

Read-only Fox Sports “Bifrost” basketball wrappers over
`api.foxsports.com/bifrost/v1/{wnba,wcbk}/*`, complementing the
`espn_wnba_*` / `espn_wbb_*` families. Eight wrappers per league flatten
Fox’s layout-oriented JSON (sections → tables → rows → cells) into tidy
`wehoop_data` tibbles: `fox_<lg>_pbp` (period-based play-by-play),
`_boxscore`, `_odds`, `_team_roster`, `_team_stats`, `_team_gamelog`,
`_standings`, `_league_leaders`. A shared internal layer backs both
leagues. Verified live. Parallels the cfbfastR / hoopR / fastRhockey /
baseballr / sportsdataverse-py `fox_*` families.

#### **Her Hoop Stats (`hhs_*`) — subscription**

New `hhs_*()` family for [Her Hoop Stats](https://herhoopstats.com), a
subscription women’s-basketball statistics service. Like hoopR’s KenPom
`kp_*()` wrappers, these log in with the subscriber’s *own* credentials
(read from the `email`/`password` arguments, the
`wehoop.herhoopstats_email` / `wehoop.herhoopstats_password` options, or
the `HERHOOPSTATS_EMAIL` / `HERHOOPSTATS_PW` environment variables —
never bundled) and reuse the session cookie:

- **`hhs_teams(min_season, max_season, division)`** — NCAA women’s team
  single-season summary index (with a `team_link` per row).
- **`hhs_team_stats(team_link)`** — a team’s statistics page.
- **`hhs_team_roster(team_link)`** — a team’s player roster.

Examples are `\dontrun{}` and tests skip unless credentials are present,
so `R CMD check` never attempts a login. Because the service is
subscriber-only, the login flow and member-table selectors are provided
as a starting point and may need adjustment if the site changes.

#### **WNBA Basketball-Reference (`bref_wnba_*`)**

New `bref_wnba_*()` family scraping WNBA data from Basketball-Reference
— a deep historical source (back to 1997) wehoop did not previously
cover, complementing the WNBA Stats API and ESPN wrappers. No account or
API key is required:

- **`bref_wnba_player_stats(season, table)`** — league-wide player
  season stats (`table = "per_game"` / `"totals"` / `"advanced"`).
- **`bref_wnba_team_stats(season, table)`** — team season stats
  (`table = "per_game"` / `"totals"` / `"per_poss"` / `"advanced"`).
- **`bref_wnba_standings(season)`** — both conferences, labelled
  `Eastern` / `Western`.

All echo the requested `season` (and the stat `table`) as columns. The
two Sports-Reference scraping quirks are handled internally
(comment-hidden tables are un-commented; columns are read from each
cell’s `data-stat` attribute). Basketball-Reference rate-limits
aggressive scraping (~20 requests/minute); examples are `\donttest{}`
and tests are network-gated.

#### **ESPN endpoint naming convention (game\_*/player\_*)**

The new-in-3.0.0 ESPN endpoint wrappers are named with the shared
sportsdataverse taxonomy used by cfbfastR/hoopR:
`event_competitor* → game_team*`, `event_competition → game`,
`event_* → game_*`, and `athlete_* → player_*` (58 functions). These
wrappers are new this release and were never on CRAN (2.1.0), so the
convention is applied directly without deprecation shims. The
web-common-v3 `/athletes/{id}/stats` wrapper becomes `*_player_stats_v3`
(kept alongside the core-v2 `*_player_stats`, a different endpoint). The
long-standing
[`espn_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
/
[`espn_wnba_team_box()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
/ etc. are unaffected.

#### **New exported functions**

##### *NCAA WBB league-wide RAPM loader*

| Function | Description |
|----|----|
| [`load_ncaa_wbb_rapm()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md) | League-wide regularized adjusted plus-minus (single ridge over all Division I stints per season, Torvik-gated), one row per player-season. Backed by the `ncaa_wbb_rapm` release tag, seasons 2011-2026. Distinct from the within-team [`load_ncaa_wbb_rapm_within_team()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md). |

##### *New WNBA Stats API V3 endpoints*

| Function | Description |
|----|----|
| [`wnba_playbyplayv3()`](https://wehoop.sportsdataverse.org/reference/wnba_playbyplayv3.md) | V3 play-by-play endpoint wrapper. Used internally by [`wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_pbp.md) via a V3→V2 compatibility pipeline ([`.v3_to_v2_format_wnba()`](https://wehoop.sportsdataverse.org/reference/dot-v3_to_v2_format_wnba.md), [`.build_player_roster_wnba()`](https://wehoop.sportsdataverse.org/reference/dot-build_player_roster_wnba.md), [`.players_on_court_v3_wnba()`](https://wehoop.sportsdataverse.org/reference/dot-players_on_court_v3_wnba.md)) that retains V2-compatible columns while adding V3-only columns (`x_legacy`, `y_legacy`, `shot_distance`, `shot_result`, `is_field_goal`, `points_total`, `shot_value`). |
| [`wnba_boxscoresummaryv3()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoresummaryv3.md) | V3 boxscore summary endpoint wrapper. |
| [`wnba_boxscoreusagev3()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv3.md) | V3 boxscore usage endpoint wrapper. |

##### *58 new ESPN endpoint wrappers (across 7 domains)*

Built on shared internal helpers in `R/espn_basketball_*_helpers.R` so
each WBB/WNBA pair stays DRY (one bugfix to the helper propagates to
both). The pkgdown reference index was reorganized into 14 per-domain
ESPN subsections to scale the rendered nav.

*News & calendar*

| Function | Description |
|----|----|
| [`espn_wbb_news()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_news.md) / [`espn_wnba_news()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_news.md) | League-level news feed (site-v2 `/news`). |
| [`espn_wbb_team_news()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_team_news.md) / [`espn_wnba_team_news()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team_news.md) | Team-level news feed (site-v2 `/teams/{id}/news`). |
| [`espn_wbb_calendar()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_calendar.md) / [`espn_wnba_calendar()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_calendar.md) | Scoreboard calendar blocks (site-v2 `/scoreboard?dates={season}`). |

*Injuries*

| Function | Description |
|----|----|
| [`espn_wbb_injuries()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_injuries.md) / [`espn_wnba_injuries()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_injuries.md) | League-wide injury feed (site-v2 `/injuries`). The `season` parameter is attached as a constant output column for downstream joins (ESPN’s injury endpoint has no server-side season filter). |
| [`espn_wbb_team_injuries()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_team_injuries.md) / [`espn_wnba_team_injuries()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team_injuries.md) | Team-scoped injury feed (site-v2 `/teams/{id}/injuries`). |

WBB injury data is typically sparse on ESPN; both variants return an
empty tibble (rather than erroring) when no injuries are reported.

*Team detail*

| Function | Description |
|----|----|
| [`espn_wbb_team()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_team.md) / [`espn_wnba_team()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team.md) | Single-team info as a named list (`Info`, `Record`, `NextEvent`, `StandingSummary`, `Coaches`) via site-v2 `/teams/{id}`. |
| [`espn_wbb_team_roster()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_team.md) / [`espn_wnba_team_roster()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team.md) | Roster (one row per athlete with position, height, weight, headshot) via site-v2 `/teams/{id}/roster`. |
| [`espn_wbb_team_schedule()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_team_schedule.md) / [`espn_wnba_team_schedule()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team_schedule.md) | Schedule (one row per event with opponent, venue, broadcast, result) via site-v2 `/teams/{id}/schedule`. |
| [`espn_wbb_team_leaders()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_team.md) / [`espn_wnba_team_leaders()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team.md) | Statistical leaders (long format per category-rank-athlete) via site-v2 `/teams/{id}/leaders`. |

*Athlete coverage* (8 endpoints × 2 leagues = 16 functions)

| Function | Endpoint family | Description |
|----|----|----|
| `espn_wbb_athlete_info()` / `espn_wnba_athlete_info()` | site-v2 | Athlete bio/team/position/status/college/draft info. |
| `espn_wbb_athlete_overview()` / `espn_wnba_athlete_overview()` | web-common-v3 | Season overview and last-5-games. |
| `espn_wbb_athlete_stats()` / `espn_wnba_athlete_stats()` | web-common-v3 | Per-category stats as a named list. |
| `espn_wbb_athlete_gamelog()` / `espn_wnba_athlete_gamelog()` | web-common-v3 | Game-by-game log. |
| `espn_wbb_athlete_splits()` / `espn_wnba_athlete_splits()` | web-common-v3 | Long-format home/away/opponent splits. |
| `espn_wbb_athlete_eventlog()` / `espn_wnba_athlete_eventlog()` | core-v2 | Per-event log; `statistics.$ref` URLs returned as a `statistics_ref` character column (not auto-resolved). |
| `espn_wbb_athlete_awards()` / `espn_wnba_athlete_awards()` | core-v2 | Awards (sparse / often empty). Empty payload returns a canonical-shape empty tibble. |
| `espn_wbb_athlete_statisticslog()` / `espn_wnba_athlete_statisticslog()` | core-v2 | Statistics log. |

*WNBA-only ESPN endpoints*

| Function | Description |
|----|----|
| [`espn_wnba_draft()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_draft.md) | Paginates core-v2 `/seasons/{year}/draft` (up to 20 pages); flat tibble of picks (round, pick, overall, team, athlete, position, college). |
| [`espn_wnba_freeagents()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_freeagents.md) | Wraps core-v2 `/seasons/{year}/freeagents`; returns an empty tibble outside the free-agent window. |
| [`espn_wnba_transactions()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_transactions.md) | Wraps site-v2 `/transactions?season={year}&limit={limit}` with null-safe `to_team_id` for release transactions. |
| [`espn_wnba_conferences()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_conferences.md) | Mirrors [`espn_wbb_conferences()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_conferences.md) against the WNBA scoreboard-conferences endpoint; uses the same `dplyr::select(-dplyr::any_of("subGroups"))` drift guard. |

*Event detail* — all under core-v2 `/events/{id}/competitions/{id}/`

| Function | Description |
|----|----|
| `espn_wbb_event_odds()` / `espn_wnba_event_odds()` | Game-level odds (one row per provider; WBB typically empty). |
| `espn_wbb_event_probabilities()` / `espn_wnba_event_probabilities()` | Paginated play-level win probabilities (`/probabilities`); internal page loop capped at 50 pages, respects `limit` parameter. |
| `espn_wbb_event_officials()` / `espn_wnba_event_officials()` | Per-game officials. |
| `espn_wbb_event_broadcasts()` / `espn_wnba_event_broadcasts()` | Broadcast outlets. |

*League-wide catalog* (6 endpoints × 2 leagues = 12 functions)

| Function | Description |
|----|----|
| [`espn_wbb_leaders()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_leaders.md) / [`espn_wnba_leaders()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_leaders.md) | League leaders (web-common-v3 `statistics/byathlete`). |
| [`espn_wbb_venues()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_venues.md) / [`espn_wnba_venues()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_venues.md) | Venue catalog. |
| [`espn_wbb_coaches()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_coaches.md) / [`espn_wnba_coaches()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_coaches.md) | Coach roster. |
| [`espn_wbb_athletes_index()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_athletes_index.md) / [`espn_wnba_athletes_index()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_athletes_index.md) | Athlete index, paginated with progress messages (WBB default limit 25000, WNBA 5000). |
| [`espn_wbb_seasons()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_seasons.md) / [`espn_wnba_seasons()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_seasons.md) | Season list. |
| [`espn_wbb_season_info()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_info.md) / [`espn_wnba_season_info()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_info.md) | Single-season info; `$ref` components returned as character columns (not auto-resolved). |

##### *New data loaders (50+ functions)*

All loaders follow the existing
[`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
shape — `(seasons, ..., dbConnection = NULL, tablename = NULL)`,
[`progressively()`](https://wehoop.sportsdataverse.org/reference/progressively.md)
decorator, `data.table::rbindlist(use.names = TRUE, fill = TRUE)`,
optional DB write, and a final `wehoop_data` class set on the in-memory
result. Tests gated by `WEHOOP_LOAD_TESTS=1` via `skip_load_test()` in
`tests/testthat/helper-skip.R`. All datasets read from new
`sportsdataverse-data` release tags published by the `wehoop-wbb-data`,
`wehoop-wnba-data`, and `wehoop-wnba-stats-data` pipelines.

*Season-level rosters and player stats*

| Function | Release tag |
|----|----|
| [`load_wbb_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md) | `espn_womens_college_basketball_rosters` |
| [`load_wbb_player_stats()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md) | `espn_womens_college_basketball_player_season_stats` |
| [`load_wnba_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md) | `espn_wnba_rosters` |
| [`load_wnba_player_stats()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md) | `espn_wnba_player_season_stats` |
| [`load_wnba_stats_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md) | `wnba_stats_rosters` |
| [`load_wnba_stats_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md) | `wnba_stats_coaches` |
| [`load_wnba_stats_player_stats()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md) | `wnba_stats_player_season_stats` |
| [`load_wnba_stats_lineups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md) | `wnba_stats_lineups` |

New file `R/load_wnba_stats.R` houses the four `wnba_stats_*` loaders.
Adds
[`most_recent_wnba_stats_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wnba_stats_season.md)
helper in `R/utils.R` (thin wrapper around
[`most_recent_wnba_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wnba_season.md)
for naming symmetry with the `wnba_stats_*` family).

*Season-summary loaders*

| Function | Release tag |
|----|----|
| [`load_wbb_team_stats()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md) | `espn_womens_college_basketball_team_season_stats` |
| [`load_wbb_standings()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md) | `espn_womens_college_basketball_standings` |
| [`load_wnba_team_stats()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md) | `espn_wnba_team_season_stats` |
| [`load_wnba_standings()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md) | `espn_wnba_standings` |
| [`load_wnba_draft()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md) | `espn_wnba_draft` |
| [`load_wnba_stats_team_stats()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md) | `wnba_stats_team_season_stats` |
| [`load_wnba_stats_standings()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md) | `wnba_stats_standings` |
| [`load_wnba_stats_draft()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md) | `wnba_stats_draft` |

*Shot events, per-game rosters, game officials*

| Function | Release tag |
|----|----|
| [`load_wbb_shots()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md) | `espn_womens_college_basketball_shots` |
| [`load_wbb_game_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md) | `espn_womens_college_basketball_game_rosters` |
| [`load_wbb_officials()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md) | `espn_womens_college_basketball_officials` |
| [`load_wnba_shots()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md) | `espn_wnba_shots` |
| [`load_wnba_game_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md) | `espn_wnba_game_rosters` |
| [`load_wnba_officials()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md) | `espn_wnba_officials` |
| [`load_wnba_stats_shots()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md) | `wnba_stats_shots` |
| [`load_wnba_stats_game_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md) | `wnba_stats_game_rosters` |
| [`load_wnba_stats_officials()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md) | `wnba_stats_officials` |

*WNBA Stats API schedule + game logs + PBP*

| Function | Release tag |
|----|----|
| [`load_wnba_stats_schedule()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md) + `_manifest()` | `wnba_stats_schedules` |
| [`load_wnba_stats_player_game_logs()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md) + `_manifest()` | `wnba_stats_player_game_logs` (new tag) |
| [`load_wnba_stats_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md) + `_manifest()` | `wnba_stats_pbp` |

Populated by the rewritten
`wehoop-wnba-stats-data/R/wnba_stats_01_pbp.R` pipeline (V3 PBP with
on-court lineups supplied directly by
[`wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_pbp.md),
plus possession assignment, FT-to-foul attribution, garbage-time flag,
and a per-season + master schedule build). All three datasets are wired
into
[`update_wnba_stats_db()`](https://wehoop.sportsdataverse.org/reference/update_wnba_stats_db.md)
(`datasets = c("schedule", "player_game_logs", "pbp", ...)`).

*Manifest helpers + selective DB updates*

- Adds **25 `load_*_manifest()` helpers** (one per non-PBP/non-schedule
  dataset across the three release-tag families). Each manifest returns
  the per-season `season` / `row_count` / `generated_at_utc` /
  `source_endpoint` CSV attached to its release tag, so users can
  discover available seasons without triggering a heavy `load_*()` call.
- Adds a `datasets=` argument on
  [`update_wnba_db()`](https://wehoop.sportsdataverse.org/reference/update_wnba_db.md)
  /
  [`update_wbb_db()`](https://wehoop.sportsdataverse.org/reference/update_wbb_db.md)
  and a new
  [`update_wnba_stats_db()`](https://wehoop.sportsdataverse.org/reference/update_wnba_stats_db.md)
  for selective DB population. Example:
  `update_wbb_db(datasets = c("rosters", "player_stats"))`. When
  `datasets=NULL`, the historical play-by-play behavior is preserved.

##### *Vignettes & reference reorganization*

- Adds `vignettes/espn-endpoints.Rmd` covering all 80 ESPN basketball
  wrappers (existing 22 + 58 new).
- Reorganizes the pkgdown reference index into 14 per-domain ESPN
  subsections so the rendered nav scales for the new surface.

##### *Tier 1 core-v2 expansion (crawler-driven)*

20 new wrappers across 9 resource families, paired with the matching
hoopR additions. Surfaced by an internal `$ref`-following crawler that
mapped the entire reachable basketball API surface (21,962 fetches,
1,570 unique templates across all 4 basketball leagues). Each wrapper is
a thin shim over a shared `.espn_basketball_*()` helper.

| Function | Description |
|----|----|
| [`espn_wnba_team_season_profile()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team.md) / [`espn_wbb_team_season_profile()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_team.md) | Era-correct team identity in a specific season plus `$ref` URLs for deeper resources (record, statistics, leaders, athletes, coaches, etc.). Historical depth back to **1997** (WNBA) / **1982** (WBB). |
| [`espn_wnba_franchise()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_franchise.md) / [`espn_wbb_franchise()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_franchise.md) | Franchise-level metadata. IDs are stable across relocations and rebrands. |
| [`espn_wnba_franchises()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_franchises.md) / [`espn_wbb_franchises()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_franchises.md) | Index of franchise IDs in the league. |
| [`espn_wnba_season_awards()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_awards.md) / [`espn_wbb_season_awards()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_awards.md) | Index of award IDs given out in a season. |
| [`espn_wnba_award()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_award.md) / [`espn_wbb_award()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_award.md) | Award detail with winners (one row per winner; multi-recipient awards return one row each). |
| [`espn_wnba_futures()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_futures.md) | WNBA per-season futures betting board, long format (one row per market × team × sportsbook). ESPN does not expose a futures endpoint for WBB. |
| [`espn_wbb_tournaments()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_tournaments.md) | Index of WBB tournaments (NCAA Tournament, WNIT, conference tournaments). ESPN does not expose a tournaments endpoint for the WNBA. |
| [`espn_wbb_tournament()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_tournament.md) | Single tournament metadata + seasons-list `$ref`. |
| [`espn_wbb_tournament_seasons()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_tournament_seasons.md) | Seasons in which a given WBB tournament was held. |
| [`espn_wnba_team_record()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team_record.md) | WNBA team record breakdown for one (team × season × season-type). |
| [`espn_wbb_coach()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_coach.md) | Single WBB head coach biography, current team / college refs, and counts of career-record + per-season coaching entries. |
| [`espn_wnba_powerindex()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_powerindex.md) / [`espn_wbb_powerindex()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_powerindex.md) | Per-season Basketball Power Index and related metrics, long format (one row per team × stat). |

##### *Tier 2A core-v2 expansion — season metadata*

10 new wrappers across 5 resource families covering season-level
metadata: season types, the per-(season × season-type) leaderboards, and
(mostly college-only) season rankings. Backed by a shared
`R/espn_basketball_season_meta_helpers.R`. NBA + MBB siblings ship in
hoopR’s matching release.

| Function | Description |
|----|----|
| [`espn_wnba_season_types()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_types.md) / [`espn_wbb_season_types()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_types.md) | Index of season-type IDs that exist for one season (1 = preseason, 2 = regular, 3 = postseason, 4 = off-season). |
| [`espn_wnba_season_type()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_type.md) / [`espn_wbb_season_type()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_type.md) | Single season-type detail (start / end dates, has-groups / has-standings / has-legs flags, `$ref` URLs to deeper resources). |
| [`espn_wnba_season_leaders()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_leaders.md) / [`espn_wbb_season_leaders()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_leaders.md) | Per-(season × season-type) leaderboards in long format. 14–15 categories × 25 leaders ≈ 350 rows. |
| [`espn_wnba_season_rankings()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_rankings.md) / [`espn_wbb_season_rankings()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_rankings.md) | Index of season-level rankings (WNBA returns zero; WBB returns AP Top 25 + Coaches Poll). |
| [`espn_wnba_season_ranking()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_ranking.md) / [`espn_wbb_season_ranking()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_ranking.md) | Per-week snapshot index for one ranking source — each row resolves to a per-week ranked-teams endpoint. |

##### *Tier 2A core-v2 expansion — weeks + per-week rankings*

8 new wrappers across 4 resource families covering the week structure of
a season. Backed by a shared `R/espn_basketball_week_helpers.R`. NBA +
MBB siblings ship in hoopR’s matching release.

| Function | Description |
|----|----|
| [`espn_wnba_season_weeks()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_weeks.md) / [`espn_wbb_season_weeks()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_weeks.md) | Index of weeks within one (season × season-type). WNBA returns 0 rows (no week structure exposed); WBB returns ~20 weeks per regular season. |
| [`espn_wnba_season_week()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_week.md) / [`espn_wbb_season_week()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_week.md) | Single-week metadata (number, start / end dates, text label, `$ref` to the per-week rankings endpoint). |
| [`espn_wnba_week_rankings()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_week_rankings.md) / [`espn_wbb_week_rankings()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_week_rankings.md) | Index of ranking sources for one week (WNBA returns zero; WBB returns AP + Coaches). |
| [`espn_wnba_week_ranking()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_week_ranking.md) / [`espn_wbb_week_ranking()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_week_ranking.md) | The ranked teams (typically 25 rows for WBB) for one (season-type × week × source). Includes current / previous rank, points, first-place votes, trend, record summary, team `$ref`. |

##### *Tier 2A core-v2 expansion — groups (conferences and divisions)*

8 new wrappers across 4 resource families covering the per-season group
hierarchy. Backed by a shared `R/espn_basketball_group_helpers.R`. NBA +
MBB siblings ship in hoopR’s matching release.

| Function | Description |
|----|----|
| [`espn_wnba_season_groups()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_groups.md) / [`espn_wbb_season_groups()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_groups.md) | Index of group IDs (conferences / divisions) for one (season × season-type). |
| [`espn_wnba_season_group()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_group.md) / [`espn_wbb_season_group()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_group.md) | Single-group metadata + `$ref` URLs to parent, children, member teams, and standings. |
| [`espn_wnba_season_group_children()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_group.md) / [`espn_wbb_season_group_children()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_group.md) | Index of child groups (e.g. divisions inside a conference, or conferences inside the NCAA Division I umbrella group). |
| [`espn_wnba_season_group_teams()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_season_group.md) / [`espn_wbb_season_group_teams()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_season_group.md) | Index of team IDs that belong to the group for that (season × season-type). |

##### *Tier 2A core-v2 expansion — team deep + coach-in-season*

4 new wrappers paired with hoopR’s Tier 2A team-deep release. Backed by
`R/espn_basketball_team_deep_helpers.R`. (The odds-records and
depth-chart endpoints are NBA / MBB only at ESPN — those siblings live
in hoopR.)

| Function | Description |
|----|----|
| [`espn_wnba_team_season_roster()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team_season_roster.md) / [`espn_wbb_team_season_roster()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_team_season_roster.md) | Per-season roster (core-v2 `seasons/{y}/teams/{id}/athletes`). Era-correct alternative to the existing site-v2 `espn_*_team_roster()`. |
| [`espn_wnba_coach_season()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_coach_season.md) / [`espn_wbb_coach_season()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_coach_season.md) | Single-coach metadata for one (coach × season). Sparse coverage — many combinations 404. |

##### *Tier 2A core-v2 expansion — athlete career + draft pick*

5 new wrappers paired with hoopR’s matching release.

| Function | Description |
|----|----|
| `espn_wnba_athlete_seasons()` / `espn_wbb_athlete_seasons()` | List of seasons an athlete appeared in. |
| `espn_wnba_athlete_career_stats()` / `espn_wbb_athlete_career_stats()` | Long-format career stats. Default `stat_type = 0L` fetches the standard “All Splits” / regular-season view; pass a vector like `c(0L, 1L, 2L)` to bind multiple types via a `stat_type_id` column. Coverage of types 1 and 2 is sparse. |
| [`espn_wnba_draft_pick()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_draft_pick.md) | Single WNBA draft-pick detail. WBB has no draft endpoint, so this wrapper is WNBA-only on the wehoop side. |

##### *Tier 2B core-v2 expansion — athlete event log + draft completion*

5 new wrappers paired with hoopR’s matching release.

| Function | Description |
|----|----|
| `espn_wnba_athlete_eventlog_v2()` / `espn_wbb_athlete_eventlog_v2()` | Per-season event log from core-v2. One row per (event × team) with `played` flag + refs. Distinct from `espn_*_athlete_eventlog()` (web-common-v3 with stats per game). |
| [`espn_wnba_draft_rounds()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_draft_athletes.md) | Round-level summary for one WNBA draft year. |
| [`espn_wnba_draft_athletes()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_draft_athletes.md) | Index of every athlete in a given WNBA draft year. |
| [`espn_wnba_draft_status()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_draft_athletes.md) | Single-row snapshot of one draft year’s current state. |

##### *Tier 2B core-v2 expansion — event meta endpoints*

8 new wrappers per league (16 across both packages) wrapping
`events/{eid}/competitions/{cid}/...`. Paired with hoopR’s matching
release.

| Function | Description |
|----|----|
| `espn_wnba_event_situation()` / `espn_wbb_event_situation()` | Live game situation: timeouts, fouls, bonus state. |
| `espn_wnba_event_predictor()` / `espn_wbb_event_predictor()` | Pre-game predictor stats in long format (per team × stat). |
| `espn_wnba_event_powerindex()` / `espn_wbb_event_powerindex()` | Per-event power-index `$ref` index (sparse coverage). |
| `espn_wnba_event_propbets()` / `espn_wbb_event_propbets()` | Per-(event × provider) prop-bet markets in long format. |

##### *Tier 2B core-v2 expansion — event competitor sub-resources*

5 new resource families under
`events/{eid}/competitions/{cid}/competitors/{team_id}/`, each shimmed
for WNBA and WBB (10 new public functions). Paired with hoopR’s matching
release.

| Function | Description |
|----|----|
| `espn_wnba_event_competitor_linescores()` / `espn_wbb_event_competitor_linescores()` | Per-quarter scoring for one team in one event. One row per period (regulation + OT). |
| `espn_wnba_event_competitor_leaders()` / `espn_wbb_event_competitor_leaders()` | Per-team top performers in long format (one row per category × athlete rank). |
| `espn_wnba_event_competitor_roster()` / `espn_wbb_event_competitor_roster()` | Game-day roster index — athlete ids + core-v2 `$ref` URLs for deferred dereferencing. |
| `espn_wnba_event_competitor_statistics()` / `espn_wbb_event_competitor_statistics()` | Full team-game statistics in long format (one row per category × stat) with raw values and display strings. |
| `espn_wnba_event_competitor_records()` / `espn_wbb_event_competitor_records()` | Team records as of the event: overall / home / away / conference / division breakdowns. |

##### *Tier 2F core-v2 expansion — typed-detail companions*

5 new resource families completing index/detail pairs for existing
wrappers. WBB has no league-wide draft; WNBA has no coach/tournament
wrappers — those families ship in the leagues where the index exists.

| Function | Description |
|----|----|
| `espn_wnba_event_official_detail()` / `espn_wbb_event_official_detail()` | Per-official details for one event. URL segment is the **crew order** (1-indexed), not the ESPN stable official_id — wrapper takes `order =` to match `event_officials()$order`. |
| [`espn_wnba_team_record_detail()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team_record_detail.md) / [`espn_wbb_team_record_detail()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_team_record_detail.md) | Per-record stat array in long format (overall / home / away / conference / per-opponent). |
| [`espn_wbb_coach_record()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_coach_record.md) | Coach career record by type (Total / Pre Season / Regular Season / Post Season). |
| [`espn_wbb_tournament_season()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_tournament_season.md) | Single tournament-year detail. |
| [`espn_wnba_draft_athlete_detail()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_draft_athlete_detail.md) | Rich single-row drafted-player record: height/weight, position, pick, athlete `$ref`. |

`_pkgdown.yml` updated for both WBB + WNBA.

##### *Tier 2E.2 core-v2 expansion — team-season stats + quick lookups*

3 new resource families across WNBA + WBB (5 new exports — season_draft
is WNBA-only). Paired with hoopR’s matching release.

| Function | Description |
|----|----|
| [`espn_wnba_team_season_statistics()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team_season_statistics.md) / [`espn_wbb_team_season_statistics()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_team_season_statistics.md) | **Full team-season-type stat sheet in long format**, with `rank` + `rank_display_value` per stat. |
| `espn_wnba_event_competitor_score()` / `espn_wbb_event_competitor_score()` | Single-row final score for one team in one event: `value`, `display_value`, `winner` flag, source. |
| [`espn_wnba_season_draft()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_draft_athletes.md) | Draft-year top-level metadata: `year`, `number_of_rounds`, `display_name`, plus sub-refs. |

`_pkgdown.yml` updated to surface the new entries.

##### *Tier 2E.1 core-v2 expansion — event-scoped player + play deep dives*

4 new resource families covering per-game player stats, starter/DNP
metadata, single-play detail, and on-court personnel (8 new public
functions). Paired with hoopR’s matching release.

| Function | Description |
|----|----|
| `espn_wnba_event_player_box()` / `espn_wbb_event_player_box()` | **Per-game box score for one athlete** in long format (one row per category × stat). |
| `espn_wnba_event_competitor_roster_entry()` / `espn_wbb_event_competitor_roster_entry()` | Per-athlete game-day roster row: starter, DNP + reason, ejected, period, substitution slot. |
| `espn_wnba_event_play()` / `espn_wbb_event_play()` | Rich single-play detail (sequence, period, clock, text, scoring flags, shot coordinates). |
| `espn_wnba_event_play_personnel()` / `espn_wbb_event_play_personnel()` | Players on court at a specific play (long format). Sparse coverage. |

##### *Tier 2D core-v2 expansion — position dictionary*

2 new resource families for the league-specific position dictionary (4
new public functions). Position ids are **not** shared across the
basketball family — id `1` resolves to `Point Guard` in WNBA and
`Center` in WBB. These wrappers make the dictionary explicit so users
can disambiguate position `$ref` URLs in athlete records.

| Function | Description |
|----|----|
| [`espn_wnba_positions()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_positions.md) / [`espn_wbb_positions()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_positions.md) | League position dictionary index. One row per position with id + canonical `$ref`. |
| [`espn_wnba_position()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_position.md) / [`espn_wbb_position()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_position.md) | Single-position detail: id, name, displayName, abbreviation, leaf flag, parent `$ref`. |

Both `_pkgdown.yml` league-catalog subsections updated to surface the
new entries.

##### *pkgdown index*

The wehoop pkgdown reference index now lists every Tier 1 + Tier 2A
wrapper (the 3.0.0 pkgdown build was failing with “topics missing from
index” for the Tier 1 additions — fixed by adding a “Core-v2 expansion”
subsection per league).

#### **Late-cycle additions and fixes (August 2026)**

##### *NCAA women’s-basketball + model-dataset loaders*

Seventeen further bulk-data loaders, following the established loader
shape:

- A 13-function NCAA women’s-basketball family reading the
  stats.ncaa.org-derived datasets produced by the companion
  `sportsdataverse-py` engine (wehoop ships loaders only):
  [`load_ncaa_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md),
  [`load_ncaa_wbb_shots()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md)
  (2019+),
  [`load_ncaa_wbb_lineups()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md),
  [`load_ncaa_wbb_matchup_stints()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md),
  [`load_ncaa_wbb_possessions()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md),
  [`load_ncaa_wbb_rapm()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md)
  (league-wide regularized adjusted plus-minus, 2011+),
  [`load_ncaa_wbb_rapm_within_team()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md),
  [`load_ncaa_wbb_player_box()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md),
  [`load_ncaa_wbb_team_box()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md),
  [`load_ncaa_wbb_rosters()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md),
  [`load_ncaa_wbb_team_rosters()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md),
  [`load_ncaa_wbb_schedule()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md),
  and
  [`load_ncaa_wbb_team_ids()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md)
  (2010+ unless noted).
- [`load_wnba_stats_possessions()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md)
  (1997+), also registered in
  [`update_wnba_stats_db()`](https://wehoop.sportsdataverse.org/reference/update_wnba_stats_db.md).
- Three model datasets:
  [`load_wnba_player_impact()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md)
  (1997+),
  [`load_wbb_player_value()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md)
  (2014+), and
  [`load_wbb_ratings()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md)
  (2008+).

##### *Fixes*

- [`wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_pbp.md)
  (V3): when the flaky upstream `gamerotation` call fails or returns
  empty, on-court player columns are now inferred from substitution
  events (the pre-V3 method) instead of degrading to all-`NA`, with a
  warning naming the affected game id.
- [`espn_wbb_standings()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_standings.md)
  now requests ESPN’s conference-grouped standings — the flat league
  list silently omitted the six 2022-23 Division-I newcomer programs
  (356 of 362 teams). All 362 teams are returned and the result gains a
  `conference` column.
- [`espn_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
  /
  [`espn_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md)
  no longer error on games whose plays carry fewer (or more)
  participants than a previously hardcoded column count; participant
  columns are named dynamically and padded to the documented schema.
- `...` is now genuinely forwarded to
  [`DBI::dbWriteTable()`](https://dbi.r-dbi.org/reference/dbWriteTable.html)
  in every loader documenting it (35 call sites), and
  [`load_wbb_player_core()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md),
  [`load_wnba_team_box()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md),
  and
  [`load_wnba_player_core()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
  — which documented an optional database write without performing it —
  now perform it.
- The internal ESPN season group-children fetch paginates instead of
  truncating at 200 results.
- [`load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
  /
  [`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
  docs: `type_text` is ESPN-verbatim (“MadeFreeThrow” is the free-throw
  play *type* for made and missed attempts — filter makes with
  `scoring_play`), `score_value` carries the attempt’s value even on
  misses, and
  [`load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
  documents the producer-appended `pregame_home_prob` / `home_win_prob`
  columns.

##### *Published-data correction (loaders serve corrected assets)*

The pre-2006 WNBA (2002-2005) and pre-2016 NCAA WBB (2003-2015) ESPN
play-by-play release assets were rebuilt with the correct halves-era
clock model: those seasons were 2×20-minute halves, but the published
`half`, `start/end *_seconds_remaining`, overtime, and timeout-bucket
columns had been derived under a 4×10-minute quarters assumption.
[`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
and
[`load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
for the affected seasons now serve corrected values (row counts and all
other columns unchanged).

##### *Additional soft deprecations*

Probe sweeps against `stats.wnba.com` (August 2026) confirmed five more
endpoints permanently empty upstream; their wrappers now emit
[`lifecycle::deprecate_warn()`](https://lifecycle.r-lib.org/reference/deprecate_soft.html)
(`when = "3.0.0"`) while remaining callable:
[`wnba_videoevents()`](https://wehoop.sportsdataverse.org/reference/wnba_videoevents.md)
and the four `wnba_draftcombine*()` wrappers (the WNBA publishes no
draft-combine data).

#### **Behavior changes to existing functions**

##### *Restored functionality (un-deprecations)*

[`wnba_draftboard()`](https://wehoop.sportsdataverse.org/reference/wnba_draftboard.md)
is rewritten against the new upstream endpoint
`https://content-api-prod.nba.com/public/1/leagues/wnba/draft/{season}/board`
(the old `wnba.com/wp-json/api/v1/get_draft_board` endpoint stopped
serving data). It now returns a tidied named list of two tibbles —
`board` (draft metadata) and `picks` (one row per pick with team,
prospect, career stats, and headshot URL). See
[`?wnba_draftboard`](https://wehoop.sportsdataverse.org/reference/wnba_draftboard.md)
for the column schema.

The following wrappers were deprecated in 2.1.0 or earlier in 3.0.0 dev
when their underlying endpoints returned empty result sets. Re-probing
in mid-season 2026 (verified 2026-05-16 against `LeagueID=10`, current
2025-26 season) shows the endpoints have resumed publishing populated
data, so the
[`lifecycle::deprecate_stop()`](https://lifecycle.r-lib.org/reference/deprecate_soft.html)
shim has been removed and the original body restored on each:

| Restored function | Verified return |
|----|----|
| [`wnba_playerprofilev2()`](https://wehoop.sportsdataverse.org/reference/wnba_playerprofilev2.md) | `SeasonTotalsRegularSeason` (9 seasons), `SeasonTotalsPostSeason` (7), `SeasonTotalsAllStarSeason` (6), `SeasonTotalsPreseason` (7), matching `CareerTotals*` rollups, `SeasonRankings*`, `SeasonHighs` (17), `CareerHighs` (22), and `NextGame` for A’ja Wilson (`PLAYER_ID = 1628932`). Default `league_id` is now `'10'`. |
| [`wnba_teaminfocommon()`](https://wehoop.sportsdataverse.org/reference/wnba_teaminfocommon.md) | `TeamInfoCommon` (current-season W/L + conference/division + slug/code), `TeamSeasonRanks` (PTS/REB/AST + opponent PTS rank), and 76-season `AvailableSeasons` list for the Aces. Body un-commented; error handling migrated from raw [`cli::cli_alert_danger()`](https://cli.r-lib.org/reference/cli_alert.html) to [`.report_api_error()`](https://wehoop.sportsdataverse.org/reference/dot-report_api_error.md) / `.report_api_warning()`. |
| [`wnba_teamyearbyyearstats()`](https://wehoop.sportsdataverse.org/reference/wnba_teamyearbyyearstats.md) | `TeamStats` with 30 seasons × 34 columns of full franchise-level year-by-year ledger (GP, W, L, win%, conference rank, division rank, ratings) for the Aces. |
| [`wnba_leaguelineupviz()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguelineupviz.md) | `LeagueLineupViz` with 458–4,169 5-player lineup combinations × 25 columns (off/def/net rating, pace, TS%, eFG%) depending on filters, current 2025-26 WNBA season. |

##### *ESPN return-shape streamlining (rectangularization)*

Following an audit of all ESPN wrappers against the package’s “single
wide, self-describing tibble” preference:

| Function(s) | Change |
|----|----|
| `espn_wbb_athlete_stats()`, `espn_wnba_athlete_stats()` | **Return shape changed from a named list of per-category tibbles to a single wide `wehoop_data` tibble.** One row per athlete-season-team, with each ESPN stat category spread across prefixed columns (`avg_*` season averages, `tot_*` totals, `misc_*` miscellaneous). Stat columns are labeled from ESPN’s positional `names` array per category. The previous list (mostly empty `General`/`Offensive`/… slots plus nested `stats`/`season` list-columns) is gone; downstream code that indexed `$General` etc. should read the wide columns instead. |
| `espn_wbb_athlete_gamelog()`, `espn_wnba_athlete_gamelog()`, `espn_*_athlete_splits()`, `espn_*_athlete_eventlog()`, `espn_*_athlete_statisticslog()` | Now echo the `athlete_id` and `season` inputs back as the first two columns, so the returned tibble is self-describing without re-attaching context. Implemented via a new internal `.echo_identity()` helper that preserves the `wehoop_data` class. |

##### *Bug fixes*

| Function | Fix |
|----|----|
| [`wnba_schedule()`](https://wehoop.sportsdataverse.org/reference/wnba_schedule.md) | Migrated off the retired `stats.wnba.com/stats/scheduleleaguev2` endpoint (returns Connection Reset since March 2026; issue [\#53](https://github.com/sportsdataverse/wehoop/issues/53)) to the public CDN at `cdn.wnba.com/static/json/staticData/scheduleLeagueV2.json`. Same `leagueSchedule.gameDates[].games[]` payload, no authentication or special headers, stays current with the live season. For historical seasons (CDN only serves the current season) the function now emits a [`cli::cli_alert_info`](https://cli.r-lib.org/reference/cli_alert.html) pointing users at `load_wnba_schedule(seasons = ...)`. |
| [`wnba_leaguegamelog()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguegamelog.md) | Two fixes for issue [\#48](https://github.com/sportsdataverse/wehoop/issues/48): (1) default `league_id` was `'00'` (NBA), causing every parameterless call to return ~2,500 rows of NBA data; default is now `'10'` (WNBA), matching the rest of the package. (2) The outgoing query-string parameter order was reordered to put `LeagueID` first — the WNBA Stats API as of 2026 returns a Cloudflare HTML page for the alphabetical ordering but a populated `LeagueGameLog` for `LeagueID`-first. Verified 2026-05-16: alphabetical-first returns HTML, `LeagueID`-first returns 572 WNBA rows. |
| [`.players_on_court()`](https://wehoop.sportsdataverse.org/reference/dot-players_on_court.md) | Corrected quarter-length math to use 10-minute WNBA quarters (600 seconds/quarter, 2400 seconds of regulation) rather than the NBA 12-minute quarter constants. |
| [`espn_wbb_conferences()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_conferences.md) | ESPN dropped the `subGroups` column from its scoreboard-conferences response; the function now uses `dplyr::select(-dplyr::any_of("subGroups"))` so further column drops no longer break the call. Also initializes `conferences <- NULL` before `tryCatch` so a transient error surfaces a `cli_alert_danger` instead of `object 'conferences' not found`. |
| [`ncaa_wbb_NET_rankings()`](https://wehoop.sportsdataverse.org/reference/ncaa_wbb_NET_rankings.md) | NCAA.com renamed table headers — after [`janitor::clean_names()`](https://sfirke.github.io/janitor/reference/clean_names.html) these land as `conf`/`prev`/`quad_1..4`, breaking the documented schema. The function now renames `conf → conference` and `prev → previous` via `dplyr::rename(dplyr::any_of(...))` so existing consumers keep working while the new `quad_*` columns ride along untouched. |
| [`ncaa_wbb_teams()`](https://wehoop.sportsdataverse.org/reference/ncaa_wbb_teams.md) | No longer returns `NA` ids. `stats.ncaa.org` migrated team links from the legacy `/team/{team_id}/{season_id}` pair to a single modern `/teams/{season_team_id}` resource, so the previous `str_extract("(\\d+)/(\\d+)")` matched nothing. The function now extracts ids from whichever url shape is present (legacy rows populate `team_id`/`season_id`; modern rows populate the new `season_team_id` column), so the id columns are never all-`NA` when the site flips formats. |
| [`wnba_data_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_data_pbp.md) | Added `plays_df <- data.frame()` init so HTTP/2 stream errors from `data.wnba.com` return an empty data frame with a `cli_alert_danger` rather than `object 'plays_df' not found`. |

**Return-value initialization sweep.** Swept ~124 WNBA and ESPN wrappers
that `return(df_list)` (or returned other vars assigned only inside
`tryCatch(expr = ...)`) without initializing the return value first.
When the API errored, callers saw `object 'df_list' not found` instead
of the intended
[`cli::cli_alert_danger`](https://cli.r-lib.org/reference/cli_alert.html) +
empty-list fallback. Each wrapper now initializes its return variable
before `tryCatch`, so errors degrade gracefully to an empty list / NULL.
Affected files: `R/wnba_stats_boxscore.R`, `R/wnba_stats_boxscore_v3.R`,
`R/wnba_stats_cume.R`, `R/wnba_stats_draft.R`,
`R/wnba_stats_franchise.R`, `R/wnba_stats_leaders.R`,
`R/wnba_stats_league.R`, `R/wnba_stats_league_dash.R`,
`R/wnba_stats_lineups.R`, `R/wnba_stats_pbp.R`, `R/wnba_stats_player.R`,
`R/wnba_stats_player_dash.R`, `R/wnba_stats_roster.R`,
`R/wnba_stats_scoreboard.R`, `R/wnba_stats_shotchart.R`,
`R/wnba_stats_team.R`, `R/wnba_stats_team_dash.R`,
`R/wnba_stats_video.R`, `R/espn_wbb_data.R`, `R/espn_wnba_data.R`,
`R/wnba_data_pbp.R`.

##### *Data-loader URL migration*

| Function | Change |
|----|----|
| [`update_wnba_db()`](https://wehoop.sportsdataverse.org/reference/update_wnba_db.md) | Now uses the `sportsdataverse-data` releases URL instead of the legacy `wehoop-data` repository URL. |
| [`update_wbb_db()`](https://wehoop.sportsdataverse.org/reference/update_wbb_db.md) | Same migration. |

#### **Deprecations (lifecycle, slated for 3.1.0 removal)**

Adds `lifecycle` to `Imports` and migrates every existing
[`cli::cli_alert_danger()`](https://cli.r-lib.org/reference/cli_alert.html)
deprecation stub to
[`lifecycle::deprecate_stop()`](https://lifecycle.r-lib.org/reference/deprecate_soft.html),
matching the style used in `hoopR`. Calling any of these functions now
errors with a structured `lifecycleDeprecatedError` that names a
replacement (or, where none exists, an explanation). Their tests skip
with a `"Deprecated: <fn>() now errors by design; use <replacement>."`
message before the function call.

*Newly deprecated in 3.0.0* — endpoints returned `<!DOCTYPE html>` (HTTP
404 / maintenance page) at test time:

| Deprecated function | Replacement | Reason |
|----|----|----|
| [`wnba_boxscoreplayertrackv2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoreplayertrackv2.md) | [`wnba_boxscoreplayertrackv3()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv3.md) | V2 returns 404 HTML |
| [`wnba_data_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_data_pbp.md) | [`wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_pbp.md) | `data.wnba.com` mobile_teams feed unstable; HTTP/2 stream errors routine |
| [`wnba_playercareerbycollege()`](https://wehoop.sportsdataverse.org/reference/wnba_playercareerbycollege.md) | [`wnba_playercareerbycollegerollup()`](https://wehoop.sportsdataverse.org/reference/wnba_playercareerbycollegerollup.md) / [`wnba_leaguedashplayerbiostats()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayerbiostats.md) | details endpoint returns empty |
| [`wnba_teamgamestreakfinder()`](https://wehoop.sportsdataverse.org/reference/wnba_teamgamestreakfinder.md) | [`wnba_teamgamelogs()`](https://wehoop.sportsdataverse.org/reference/wnba_teamgamelogs.md) | endpoint returns 404 HTML |
| [`wnba_teamhistoricalleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_teamhistoricalleaders.md) | [`wnba_franchiseleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_franchiseleaders.md) | endpoint returns 404 HTML |

*Already deprecated, re-stated under the lifecycle pattern:*

| Deprecated function | Replacement | Deprecated in |
|----|----|----|
| [`wnba_boxscorehustlev2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscorehustlev2.md) | (endpoint dead, no replacement) | 3.0.0 |
| [`wnba_hustlestatsboxscore()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoreplayertrackv2.md) | (endpoint dead, no replacement) | 3.0.0 |
| [`wnba_leaguehustlestatsplayer()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguehustlestatsplayer.md) | (endpoint dead, no replacement) | 3.0.0 |
| [`wnba_leaguehustlestatsplayerleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguehustlestatsplayer.md) | (endpoint dead, no replacement) | 3.0.0 |
| [`wnba_leaguehustlestatsteam()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguehustlestatsplayer.md) | (endpoint dead, no replacement) | 3.0.0 |
| [`wnba_leaguehustlestatsteamleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguehustlestatsplayer.md) | (endpoint dead, no replacement) | 3.0.0 |
| [`wnba_homepageleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_homepageleaders.md) | [`wnba_homepagewidget()`](https://wehoop.sportsdataverse.org/reference/wnba_homepagewidget.md) | 2.1.0 |
| [`wnba_homepagev2()`](https://wehoop.sportsdataverse.org/reference/wnba_homepagev2.md) | [`wnba_homepagewidget()`](https://wehoop.sportsdataverse.org/reference/wnba_homepagewidget.md) | 2.1.0 |
| [`wnba_leaderstiles()`](https://wehoop.sportsdataverse.org/reference/wnba_leaderstiles.md) | [`wnba_homepagewidget()`](https://wehoop.sportsdataverse.org/reference/wnba_homepagewidget.md) | 2.1.0 |
| [`wnba_scoreboard()`](https://wehoop.sportsdataverse.org/reference/wnba_scoreboard.md) | [`wnba_scoreboardv3()`](https://wehoop.sportsdataverse.org/reference/wnba_scoreboardv3.md) | 2.1.0 |
| [`wnba_videodetails()`](https://wehoop.sportsdataverse.org/reference/wnba_videodetailsasset.md) | [`wnba_videoevents()`](https://wehoop.sportsdataverse.org/reference/wnba_videoevents.md) | 3.0.0 |
| [`wnba_videodetailsasset()`](https://wehoop.sportsdataverse.org/reference/wnba_videodetailsasset.md) | [`wnba_videoevents()`](https://wehoop.sportsdataverse.org/reference/wnba_videoevents.md) | 3.0.0 |

*Soft warning
([`lifecycle::deprecate_warn`](https://lifecycle.r-lib.org/reference/deprecate_soft.html))*
— function still runs but recommends a replacement; will escalate to
`deprecate_stop` if the upstream endpoint isn’t restored:

- [`wnba_boxscoresummaryv3()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoresummaryv3.md)
  →
  [`wnba_boxscoresummaryv2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoreplayertrackv2.md).
  The V3 endpoint still answers 200 OK with the full schema, but the
  core result sets (`game_summary`, `line_score`, `inactive_players`,
  `other_stats`, `available_video`, `game_info`, `arena_info`) come back
  zero-row in 2025; only `officials` and `last_five_meetings` populate.
  The V2 variant still returns full data.

#### **Documentation improvements**

##### *@return column descriptions on every exported function*

Every `@return` markdown table across the 42 R source files is upgraded
from two columns (`col_name | types`) to three columns
(`col_name | types | description`). 580+ tables touched and 4,341 total
table rows; every result set on every function now ships a per-column
description in `?<function>` help, the pkgdown reference, and the
rendered man pages. Existing prose `\describe{}` blocks (notably on
[`load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md),
[`load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md),
and `parameter_descriptions`) are unchanged.

**Coverage** — frequency-weighted, what `?fn` readers actually see —
**74.7% of the 4,341 [@return](https://github.com/return) table rows now
carry a hand-quality description** (curated + ESPN-API + mined). The
remaining 25.3% are heuristic-fallback rows; the heuristic generator’s
snake_case expansion + suffix rules cover most of those acceptably
(e.g. `defended_at_rim_field_goals_attempted` → “Number of defended at
rim field goals attempted.”), and the long tail is dominated by
single-occurrence columns from low-traffic endpoints.

**Description sources** (precedence order, first match wins):

1.  `tools/docs/column_descriptions_curated.csv` — 619 hand-authored
    entries focused on the highest-traffic columns and basketball / ESPN
    domain conventions (team identity, advanced shooting metrics, hustle
    stats, V2 vs V3 column pairs, ESPN athlete / event / news fields).
2.  `tools/docs/column_descriptions_api.csv` — 181 ESPN-authored
    descriptions mined live from 14 endpoints per league across both
    `wnba` and `womens-college-basketball`, covering 9 endpoint
    families: core-v2 athlete statistics (per-season, post-season,
    career), core-v2 team statistics, core-v2 statisticslog, core-v2
    leaders, web-v3 athlete stats / splits / gamelog / overview, and
    web-v3 statistics/byathlete leaderboards. Three response shapes are
    recognized: nested categories with stats objects, parallel arrays
    under categories, and top-level parallel-array shapes (splits /
    gamelog). This covers the ESPN stat-section column families
    (`general_*`, `offensive_*`, `defensive_*`, `rebounding_*`,
    `shooting_*`, `misc_*`) with full prose definitions straight from
    ESPN — e.g. `defensive_blocks` → “Short for blocked shot, number of
    times when a defensive player legally deflects a field goal attempt
    from an offensive player.” Re-mine at any time with
    `Rscript tools/docs/mine_api_descriptions.R`.
3.  Mined `\item{...}{...}` lines from existing `\describe{}` blocks.
4.  Heuristic patterns driven by column-name suffixes (`*_id`, `*_pct`,
    `*_made`, `*_attempted`, `*_per_36`, etc.) with basketball-friendly
    noun substitution (`fg → field goals`, `tov → turnovers`,
    `oreb → offensive rebounds`).

**New tooling under `tools/docs/`** (`.Rbuildignore`’d, sibling of the
existing `tools/probes/` diagnostic toolkit):

| File | Purpose |
|----|----|
| `build_column_descriptions.R` | One-shot builder that combines the curated CSV + ESPN-API CSV + mined describe-block entries + heuristic fallbacks into `column_descriptions.csv`. |
| `column_descriptions_curated.csv` | Hand-edit surface; new entries here override API / mined / heuristic outputs on the next build. |
| `column_descriptions_api.csv` | ESPN-API-mined descriptions, regenerated by `mine_api_descriptions.R`. |
| `column_descriptions.csv` | Generated dictionary (1,381 rows; 619 curated, 161 ESPN-API, 8 mined, 3 parameter-overlap, 590 heuristic). |
| `mine_api_descriptions.R` | Driver that probes the ESPN endpoints which self-document their stat columns. |
| `audit_column_descriptions.R` | Diagnostic that reports coverage stats and the highest-leverage heuristic columns still to curate. |
| `markdown_man_table_helper.R` | Programmatic helpers (`load_column_descriptions()`, `make_return_table_md()`, `roxygenize_return()`, `augment_return_tables_in_file()`, `augment_all_r_files()`, plus the public `mine_espn_api_descriptions(url)` API miner). Legacy paste-snippet hand-tools preserved inside `if (FALSE) {}` so the file is [`source()`](https://rdrr.io/r/base/source.html)-able. |
| `espn_endpoints_catalog.md` | Basketball-scoped ESPN endpoint reference used to scope the miner. |

The sweep is idempotent: re-running `augment_all_r_files()` after
updating the dictionary refreshes existing 3-column tables in place
rather than appending a fourth column.

#### **Internals**

##### *HTTP layer*

- **Jittered exponential backoff in
  [`.retry_request()`](https://wehoop.sportsdataverse.org/reference/dot-retry_request.md).**
  Replaced the default fixed 2-second retry cadence with
  `runif(1, 0.5, 1.5) * 2^i` so retries from concurrent users hitting
  the same rate-limited endpoint don’t synchronize into a
  thundering-herd burst that Cloudflare scores as an attack. Same 3 max
  tries; same backoff envelope (~0.5–6s); just spread.

- **Restored proxy support.** When wehoop migrated from `httr` to
  `httr2` in the V3 work, the legacy
  [`httr::use_proxy()`](https://httr.r-lib.org/reference/use_proxy.html)
  plumbing was dropped and
  [`request_with_proxy()`](https://wehoop.sportsdataverse.org/reference/request_with_proxy.md)
  quietly stopped honoring proxies (its `...` was preserved purely for
  source compatibility). Both
  [`request_with_proxy()`](https://wehoop.sportsdataverse.org/reference/request_with_proxy.md)
  and the lower-level
  [`.retry_request()`](https://wehoop.sportsdataverse.org/reference/dot-retry_request.md)
  now accept a `proxy =` argument:

  - `proxy = NULL` (default) — libcurl reads `http_proxy` /
    `https_proxy` / `no_proxy` env vars automatically.
  - `proxy = "http://host:port"` — string form, forwarded to
    `httr2::req_proxy(url = ...)`.
  - `proxy = list(url=, port=, username=, password=, auth=)` — named
    list spread into
    [`httr2::req_proxy()`](https://httr2.r-lib.org/reference/req_proxy.html)
    for authenticated proxies.

  Resolution order in
  [`.retry_request()`](https://wehoop.sportsdataverse.org/reference/dot-retry_request.md):
  explicit `proxy =` arg → `getOption("wehoop.proxy")` → libcurl env
  vars. The `...` thread works for WNBA Stats wrappers (which forward
  into
  [`request_with_proxy()`](https://wehoop.sportsdataverse.org/reference/request_with_proxy.md));
  ESPN / NCAA wrappers call
  [`.retry_request()`](https://wehoop.sportsdataverse.org/reference/dot-retry_request.md)
  directly without `...`, so use `options(wehoop.proxy = ...)` at the
  top of the session to cover those without per-function plumbing.
  Validated end-to-end:
  [`ncaa_wbb_teams()`](https://wehoop.sportsdataverse.org/reference/ncaa_wbb_teams.md)
  and
  [`espn_wnba_game_all()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
  both routed through an authenticated test proxy via the option
  fallback.

##### *Test infrastructure*

- **Empty / NULL responses now FAIL the test instead of silently
  skipping.** The earlier
  `skip("No rows returned from endpoint at test time")` guard was hiding
  regressions: when an upstream endpoint starts returning HTML (404 /
  maintenance) or breaks in some other silent way, the test should flag
  it. Converted all 117 such guards across `tests/testthat/test-*.R`
  from `skip(...)` to `fail(...) + return(invisible(NULL))` so the test
  surfaces a FAIL count for follow-up. Deprecation skips and the
  env-gated `skip_*_test()` / `skip_on_cran()` / `skip_on_ci()` helpers
  are unchanged.
- Pinned 16 `wnba_team*` test files from
  [`most_recent_wnba_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wnba_season.md)
  to `most_recent_wnba_season() - 1` so the team-stats endpoints have a
  known-completed season to query and don’t degenerate to “no rows” in
  the WNBA off-season window.
  [`wnba_teams()`](https://wehoop.sportsdataverse.org/reference/wnba_teams.md)
  and standings tests still track the live season because that’s what
  they’re meant to verify.
- Bumped `.ncaa_headers()` user-agent to Chrome 130 and added the
  `Sec-Fetch-*` / `sec-ch-ua-*` headers a real browser sends.
- [`ncaa_wbb_teams()`](https://wehoop.sportsdataverse.org/reference/ncaa_wbb_teams.md)
  keeps its legacy `stats.ncaa.org/team/inst_team_list` scrape
  (per-season per-division team list with `season_id` populated), and
  now threads the `proxy =` argument from `...` through to
  [`.retry_request()`](https://wehoop.sportsdataverse.org/reference/dot-retry_request.md)
  at the top level. `stats.ncaa.org` is fronted by Akamai and returns
  HTTP 403
  (`Reference `[`#18`](https://github.com/sportsdataverse/wehoop/issues/18)`.<...>`)
  to many residential and cloud IP ranges; pass a proxy that egresses
  from a non-blocked address — either per-call
  (`ncaa_wbb_teams(year, division, proxy = list(url=, port=, username=, password=))`)
  or session-wide (`options(wehoop.proxy = list(...))`). See the
  `Network access` section of
  [`?ncaa_wbb_teams`](https://wehoop.sportsdataverse.org/reference/ncaa_wbb_teams.md)
  for the full resolution order.

##### *Test suite hardening (column-drift resilience)*

- Flipped **394** column assertions from strict
  `expect_equal(sort(colnames(x)), sort(cols))` to subset checks
  `expect_in(sort(cols), sort(colnames(x)))` across **115** test files —
  per the CLAUDE.md guidance, WNBA / ESPN APIs add columns without
  removing old ones, and the strict checks were brittle.
- Injected `skip("No rows returned from endpoint at test time")` guards
  into **114** test files so tests which access `x[[1]]` degrade
  gracefully to a skip (rather than a subscript-out-of-bounds error)
  when the upstream endpoint errors or returns empty. *(Later converted
  to `fail()` — see “Test infrastructure” above.)*
- Cleaned stale column names out of expected `cols` lists where ESPN
  renamed/removed columns (`jersey`, `active`, `team_x_ref_2`,
  `team_is_all_star`, `Team_ID` → `TEAM_ID`).
- Added per-element null/empty-column check helpers to
  `test-wnba_teamvsplayer.R` and `test-wnba_playerdashboardbyclutch.R`
  so tests tolerate the WNBA Stats API returning fewer result-set
  elements than the test expects.
- Added `tools/` directory (excluded from the package build via
  `.Rbuildignore`) containing the one-off R scripts used to apply the
  above sweeps: `patch_df_list_init.R`, `patch_return_var_init.R`,
  `flip_expect_equal_cols.R`, `inject_skip_guard.R`.

#### **Release / CRAN preparation**

- Add `cph` (copyright holder) role to `Saiem Gilani` in `Authors@R`
  (CRAN strict requirement).
- Bump `LICENSE` and `LICENSE.md` copyright year from 2020 to 2026.
- Add full roxygen blocks (description, `@return`, `@examples`) to
  [`most_recent_wbb_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wbb_season.md)
  and
  [`most_recent_wnba_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wnba_season.md),
  which had been title/`@export`-only.
- Add `@examples \donttest{}` blocks to all 58 new ESPN endpoint
  wrappers. Live-API examples are wrapped in `\donttest{}` so they do
  not run during routine `R CMD check` but are still exercised under
  `--run-donttest`. The redundant `@details` code-block samples were
  removed from these 58 functions; the legacy `@details`-with-code-block
  convention is retained for the WNBA Stats API (`wnba_*`) and NCAA
  (`ncaa_wbb_*`) wrappers per the project’s documentation conventions in
  `CLAUDE.md`.
- Modernize `inst/CITATION`: replace deprecated
  [`citEntry()`](https://rdrr.io/r/utils/citEntry.html) /
  [`personList()`](https://rdrr.io/r/utils/personList.html) with
  [`bibentry()`](https://rdrr.io/r/utils/bibentry.html) /
  `c(person(), ...)` (R 4.x deprecation cleanup).
- Add `parameter_descriptions` (dataset) and `year_to_season` (utility)
  to `_pkgdown.yml` reference index so
  [`pkgdown::check_pkgdown()`](https://pkgdown.r-lib.org/reference/check_pkgdown.html)
  passes (resolves the gh-pages deploy failure).

## **wehoop 2.1.0**

CRAN release: 2024-07-21

- [`wnba_homepagewidget()`](https://wehoop.sportsdataverse.org/reference/wnba_homepagewidget.md)
  function added to replace the following homepage functions being
  deprecated.
- [`wnba_homepageleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_homepageleaders.md)
  function deprecated due to WNBA Stats API deprecation.
- [`wnba_homepagev2()`](https://wehoop.sportsdataverse.org/reference/wnba_homepagev2.md)
  function deprecated due to WNBA Stats API deprecation.
- [`wnba_leaderstiles()`](https://wehoop.sportsdataverse.org/reference/wnba_leaderstiles.md)
  function deprecated due to WNBA Stats API deprecation.
- [`wnba_scoreboard()`](https://wehoop.sportsdataverse.org/reference/wnba_scoreboard.md)
  function deprecated due to WNBA Stats API deprecation (use
  [`wnba_scoreboardv3()`](https://wehoop.sportsdataverse.org/reference/wnba_scoreboardv3.md)).
- [`wnba_teaminfocommon()`](https://wehoop.sportsdataverse.org/reference/wnba_teaminfocommon.md)
  function deprecated due to WNBA Stats API deprecation (use
  [`wnba_teamdetails()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdetails.md)).

## **wehoop 2.0.0**

CRAN release: 2023-11-25

- `load_wnba_*()` functions now use `sportsdataverse-data` releases url
  instead of `wehoop-data` repository URL
- `load_wbb_*()` functions now use `sportsdataverse-data` releases url
  instead of `wehoop-data` repository URL
- [`wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_pbp.md)
  function and new
  [`wnba_pbps()`](https://wehoop.sportsdataverse.org/reference/wnba_pbps.md)
  function added with `on_court` (default `TRUE`) parameter to return on
  court players for each play event

## **wehoop 1.9.0**

#### **WNBA Stats API Live Endpoints**

- [`wnba_live_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_live_pbp.md)
  function added.
- [`wnba_live_boxscore()`](https://wehoop.sportsdataverse.org/reference/wnba_live_boxscore.md)
  function added.
- [`wnba_todays_scoreboard()`](https://wehoop.sportsdataverse.org/reference/wnba_todays_scoreboard.md)
  function added.

#### **WNBA Boxscore V3 (and V3-styled) Endpoints Added**

- [`wnba_scoreboardv3()`](https://wehoop.sportsdataverse.org/reference/wnba_scoreboardv3.md)
  function added.
- [`wnba_boxscoretraditionalv3()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv3.md)
  function added.
- [`wnba_boxscoreadvancedv3()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv3.md)
  function added.
- [`wnba_boxscoremiscv3()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv3.md)
  function added.
- [`wnba_boxscorescoringv3()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv3.md)
  function added.
- [`wnba_boxscoreusagev3()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv3.md)
  function added.
- [`wnba_boxscorefourfactorsv3()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv3.md)
  function added.
- [`wnba_boxscoreplayertrackv3()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv3.md)
  function added.
- [`wnba_boxscorehustlev2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscorehustlev2.md)
  function added.

#### **Other WNBA Stats API functions added**

- [`wnba_shotchartlineupdetail()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartlineupdetail.md)
  function added.
- [`wnba_franchiseleaderswrank()`](https://wehoop.sportsdataverse.org/reference/wnba_franchiseleaderswrank.md)
  function added.
- [`wnba_leaderstiles()`](https://wehoop.sportsdataverse.org/reference/wnba_leaderstiles.md)
  function added.
- [`wnba_leagueleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_leagueleaders.md)
  function added.
- [`wnba_videodetailsasset()`](https://wehoop.sportsdataverse.org/reference/wnba_videodetailsasset.md)
  function added.
- [`wnba_infographicfanduelplayer()`](https://wehoop.sportsdataverse.org/reference/wnba_infographicfanduelplayer.md)
  function added.

#### **Other Functions Added**

- [`ncaa_wbb_teams()`](https://wehoop.sportsdataverse.org/reference/ncaa_wbb_teams.md)
  function added.

#### **Proxy Capability Added and Other Notes**

- Add rlang dots option for passing
  [`httr::use_proxy()`](https://httr.r-lib.org/reference/use_proxy.html)
  option to `wnba_*()` functions
- Returns documentation added for all working WNBA Stats API endpoints
  and ESPN functions
- Tests added for all working WNBA Stats API endpoints and ESPN
  functions, over 750 tests when run locally

## **wehoop 1.8.0**

- Add proxy rlang dots option for passing httr::use_proxy() option to
  wnba_stats\_\*() functions
- Improved output for
  [`espn_wbb_team_box()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md),
  [`espn_wbb_player_box()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md),
  [`espn_wnba_team_box()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md),
  [`espn_wnba_player_box()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)

## **wehoop 1.7.0**

- [`espn_wbb_game_rosters()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md)
  function added.
- [`espn_wnba_game_rosters()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
  function added.
- [`wnba_teams()`](https://wehoop.sportsdataverse.org/reference/wnba_teams.md)
  function added. Useful for cross-walking between ESPN and WNBA Stats
  API

## **wehoop 1.6.0**

- Updates tidyr and dplyr statements to use quotations on columns
  instead of data masking per tidyselect deprecation notice.

## **wehoop 1.5.0**

CRAN release: 2022-06-17

### ~106 WNBA Stats API functions added

| name | file |
|:---|:---|
| [`wnba_alltimeleadersgrids()`](https://wehoop.sportsdataverse.org/reference/wnba_alltimeleadersgrids.md) | R/wnba_stats_leaders.R |
| [`wnba_assistleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_assistleaders.md) | R/wnba_stats_leaders.R |
| [`wnba_assisttracker()`](https://wehoop.sportsdataverse.org/reference/wnba_assisttracker.md) | R/wnba_stats_leaders.R |
| [`wnba_boxscoreadvancedv2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv2.md) | R/wnba_stats_boxscore.R |
| [`wnba_boxscorefourfactorsv2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv2.md) | R/wnba_stats_boxscore.R |
| [`wnba_boxscoremiscv2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv2.md) | R/wnba_stats_boxscore.R |
| [`wnba_boxscoreplayertrackv2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoreplayertrackv2.md) | R/wnba_stats_boxscore.R |
| [`wnba_boxscorescoringv2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv2.md) | R/wnba_stats_boxscore.R |
| [`wnba_boxscoresummaryv2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoreplayertrackv2.md) | R/wnba_stats_boxscore.R |
| [`wnba_boxscoretraditionalv2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv2.md) | R/wnba_stats_boxscore.R |
| [`wnba_boxscoreusagev2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoretraditionalv2.md) | R/wnba_stats_boxscore.R |
| [`wnba_commonallplayers()`](https://wehoop.sportsdataverse.org/reference/wnba_commonallplayers.md) | R/wnba_stats_roster.R |
| [`wnba_commonplayerinfo()`](https://wehoop.sportsdataverse.org/reference/wnba_commonplayerinfo.md) | R/wnba_stats_roster.R |
| [`wnba_commonplayoffseries()`](https://wehoop.sportsdataverse.org/reference/wnba_commonplayoffseries.md) | R/wnba_stats_roster.R |
| [`wnba_commonteamroster()`](https://wehoop.sportsdataverse.org/reference/wnba_commonteamroster.md) | R/wnba_stats_roster.R |
| [`wnba_cumestatsplayer()`](https://wehoop.sportsdataverse.org/reference/wnba_cumestatsplayer.md) | R/wnba_stats_cume.R |
| [`wnba_cumestatsplayergames()`](https://wehoop.sportsdataverse.org/reference/wnba_cumestatsplayergames.md) | R/wnba_stats_cume.R |
| [`wnba_cumestatsteam()`](https://wehoop.sportsdataverse.org/reference/wnba_cumestatsteam.md) | R/wnba_stats_cume.R |
| [`wnba_cumestatsteamgames()`](https://wehoop.sportsdataverse.org/reference/wnba_cumestatsteamgames.md) | R/wnba_stats_cume.R |
| [`wnba_data_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_data_pbp.md) | R/wnba_data_pbp.R |
| [`wnba_draftboard()`](https://wehoop.sportsdataverse.org/reference/wnba_draftboard.md) | R/wnba_stats_draft.R |
| [`wnba_draftcombinedrillresults()`](https://wehoop.sportsdataverse.org/reference/wnba_draftcombinestats.md) | R/wnba_stats_draft.R |
| [`wnba_draftcombinenonstationaryshooting()`](https://wehoop.sportsdataverse.org/reference/wnba_draftcombinestats.md) | R/wnba_stats_draft.R |
| [`wnba_draftcombineplayeranthro()`](https://wehoop.sportsdataverse.org/reference/wnba_draftcombinestats.md) | R/wnba_stats_draft.R |
| [`wnba_draftcombinespotshooting()`](https://wehoop.sportsdataverse.org/reference/wnba_draftcombinestats.md) | R/wnba_stats_draft.R |
| [`wnba_draftcombinestats()`](https://wehoop.sportsdataverse.org/reference/wnba_draftcombinestats.md) | R/wnba_stats_draft.R |
| [`wnba_drafthistory()`](https://wehoop.sportsdataverse.org/reference/wnba_drafthistory.md) | R/wnba_stats_draft.R |
| [`wnba_fantasywidget()`](https://wehoop.sportsdataverse.org/reference/wnba_fantasywidget.md) | R/wnba_stats_lineups.R |
| [`wnba_franchisehistory()`](https://wehoop.sportsdataverse.org/reference/wnba_franchisehistory.md) | R/wnba_stats_franchise.R |
| [`wnba_franchiseleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_franchiseleaders.md) | R/wnba_stats_franchise.R |
| [`wnba_franchiseplayers()`](https://wehoop.sportsdataverse.org/reference/wnba_franchiseplayers.md) | R/wnba_stats_franchise.R |
| [`wnba_gamerotation()`](https://wehoop.sportsdataverse.org/reference/wnba_gamerotation.md) | R/wnba_stats_boxscore.R |
| [`wnba_homepageleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_homepageleaders.md) | R/wnba_stats_leaders.R |
| [`wnba_homepagev2()`](https://wehoop.sportsdataverse.org/reference/wnba_homepagev2.md) | R/wnba_stats_leaders.R |
| [`wnba_hustlestatsboxscore()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoreplayertrackv2.md) | R/wnba_stats_boxscore.R |
| [`wnba_leaguedashlineups()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashlineups.md) | R/wnba_stats_lineups.R |
| [`wnba_leaguedashplayerbiostats()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayerbiostats.md) | R/wnba_stats_league_dash.R |
| [`wnba_leaguedashplayerclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayerclutch.md) | R/wnba_stats_league_dash.R |
| [`wnba_leaguedashplayershotlocations()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayershotlocations.md) | R/wnba_stats_league_dash.R |
| [`wnba_leaguedashplayerstats()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayerstats.md) | R/wnba_stats_league_dash.R |
| [`wnba_leaguedashteamclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashteamclutch.md) | R/wnba_stats_league_dash.R |
| [`wnba_leaguedashteamshotlocations()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashteamshotlocations.md) | R/wnba_stats_league_dash.R |
| [`wnba_leaguedashteamstats()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashteamstats.md) | R/wnba_stats_league_dash.R |
| [`wnba_leaguegamefinder()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguegamefinder.md) | R/wnba_stats_league.R |
| [`wnba_leaguegamelog()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguegamelog.md) | R/wnba_stats_league.R |
| [`wnba_leaguehustlestatsplayer()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguehustlestatsplayer.md) | R/wnba_stats_hustle.R |
| [`wnba_leaguehustlestatsplayerleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguehustlestatsplayer.md) | R/wnba_stats_hustle.R |
| [`wnba_leaguehustlestatsteam()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguehustlestatsplayer.md) | R/wnba_stats_hustle.R |
| [`wnba_leaguehustlestatsteamleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguehustlestatsplayer.md) | R/wnba_stats_hustle.R |
| [`wnba_leaguelineupviz()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguelineupviz.md) | R/wnba_stats_lineups.R |
| [`wnba_leagueplayerondetails()`](https://wehoop.sportsdataverse.org/reference/wnba_leagueplayerondetails.md) | R/wnba_stats_lineups.R |
| [`wnba_leagueseasonmatchups()`](https://wehoop.sportsdataverse.org/reference/wnba_leagueseasonmatchups.md) | R/wnba_stats_lineups.R |
| [`wnba_leaguestandingsv3()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguestandingsv3.md) | R/wnba_stats_league.R |
| [`wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/wnba_pbp.md) | R/wnba_stats_pbp.R |
| [`wnba_playerawards()`](https://wehoop.sportsdataverse.org/reference/wnba_playerawards.md) | R/wnba_stats_player.R |
| [`wnba_playercareerbycollege()`](https://wehoop.sportsdataverse.org/reference/wnba_playercareerbycollege.md) | R/wnba_stats_player.R |
| [`wnba_playercareerbycollegerollup()`](https://wehoop.sportsdataverse.org/reference/wnba_playercareerbycollegerollup.md) | R/wnba_stats_player.R |
| [`wnba_playercareerstats()`](https://wehoop.sportsdataverse.org/reference/wnba_playercareerstats.md) | R/wnba_stats_player.R |
| [`wnba_playercompare()`](https://wehoop.sportsdataverse.org/reference/wnba_playercompare.md) | R/wnba_stats_player.R |
| [`wnba_playerdashboardbyclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_playerdashboardbyclutch.md) | R/wnba_stats_player_dash.R |
| [`wnba_playerdashboardbygamesplits()`](https://wehoop.sportsdataverse.org/reference/wnba_playerdashboardbyclutch.md) | R/wnba_stats_player_dash.R |
| [`wnba_playerdashboardbygeneralsplits()`](https://wehoop.sportsdataverse.org/reference/wnba_playerdashboardbyclutch.md) | R/wnba_stats_player_dash.R |
| [`wnba_playerdashboardbylastngames()`](https://wehoop.sportsdataverse.org/reference/wnba_playerdashboardbyclutch.md) | R/wnba_stats_player_dash.R |
| [`wnba_playerdashboardbyopponent()`](https://wehoop.sportsdataverse.org/reference/wnba_playerdashboardbyclutch.md) | R/wnba_stats_player_dash.R |
| [`wnba_playerdashboardbyshootingsplits()`](https://wehoop.sportsdataverse.org/reference/wnba_playerdashboardbyclutch.md) | R/wnba_stats_player_dash.R |
| [`wnba_playerdashboardbyteamperformance()`](https://wehoop.sportsdataverse.org/reference/wnba_playerdashboardbyclutch.md) | R/wnba_stats_player_dash.R |
| [`wnba_playerdashboardbyyearoveryear()`](https://wehoop.sportsdataverse.org/reference/wnba_playerdashboardbyclutch.md) | R/wnba_stats_player_dash.R |
| [`wnba_playerestimatedmetrics()`](https://wehoop.sportsdataverse.org/reference/wnba_playerestimatedmetrics.md) | R/wnba_stats_player.R |
| [`wnba_playerfantasyprofile()`](https://wehoop.sportsdataverse.org/reference/wnba_playerfantasyprofile.md) | R/wnba_stats_player.R |
| [`wnba_playerfantasyprofilebargraph()`](https://wehoop.sportsdataverse.org/reference/wnba_playerfantasyprofilebargraph.md) | R/wnba_stats_player.R |
| [`wnba_playergamelog()`](https://wehoop.sportsdataverse.org/reference/wnba_playergamelog.md) | R/wnba_stats_player.R |
| [`wnba_playergamelogs()`](https://wehoop.sportsdataverse.org/reference/wnba_playergamelogs.md) | R/wnba_stats_player.R |
| [`wnba_playergamestreakfinder()`](https://wehoop.sportsdataverse.org/reference/wnba_playergamestreakfinder.md) | R/wnba_stats_player.R |
| [`wnba_playerheadshot()`](https://wehoop.sportsdataverse.org/reference/wnba_playerheadshot.md) | R/wnba_stats_player.R |
| [`wnba_playerindex()`](https://wehoop.sportsdataverse.org/reference/wnba_playerindex.md) | R/wnba_stats_player.R |
| [`wnba_playernextngames()`](https://wehoop.sportsdataverse.org/reference/wnba_playernextngames.md) | R/wnba_stats_player.R |
| [`wnba_playerprofilev2()`](https://wehoop.sportsdataverse.org/reference/wnba_playerprofilev2.md) | R/wnba_stats_player.R |
| [`wnba_playervsplayer()`](https://wehoop.sportsdataverse.org/reference/wnba_playervsplayer.md) | R/wnba_stats_player.R |
| [`wnba_scoreboard()`](https://wehoop.sportsdataverse.org/reference/wnba_scoreboard.md) | R/wnba_stats_scoreboard.R |
| [`wnba_scoreboardv2()`](https://wehoop.sportsdataverse.org/reference/wnba_scoreboardv2.md) | R/wnba_stats_scoreboard.R |
| [`wnba_shotchartdetail()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartdetail.md) | R/wnba_stats_shotchart.R |
| [`wnba_shotchartleaguewide()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartleaguewide.md) | R/wnba_stats_shotchart.R |
| [`wnba_teamdashboardbyclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdashboardbyclutch.md) | R/wnba_stats_team_dash.R |
| [`wnba_teamdashboardbygamesplits()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdashboardbyclutch.md) | R/wnba_stats_team_dash.R |
| [`wnba_teamdashboardbygeneralsplits()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdashboardbyclutch.md) | R/wnba_stats_team_dash.R |
| [`wnba_teamdashboardbylastngames()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdashboardbyclutch.md) | R/wnba_stats_team_dash.R |
| [`wnba_teamdashboardbyopponent()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdashboardbyclutch.md) | R/wnba_stats_team_dash.R |
| [`wnba_teamdashboardbyshootingsplits()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdashboardbyclutch.md) | R/wnba_stats_team_dash.R |
| [`wnba_teamdashboardbyteamperformance()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdashboardbyclutch.md) | R/wnba_stats_team_dash.R |
| [`wnba_teamdashboardbyyearoveryear()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdashboardbyclutch.md) | R/wnba_stats_team_dash.R |
| [`wnba_teamdashlineups()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdashlineups.md) | R/wnba_stats_team_dash.R |
| [`wnba_teamdetails()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdetails.md) | R/wnba_stats_team.R |
| [`wnba_teamestimatedmetrics()`](https://wehoop.sportsdataverse.org/reference/wnba_teamestimatedmetrics.md) | R/wnba_stats_team.R |
| [`wnba_teamgamelog()`](https://wehoop.sportsdataverse.org/reference/wnba_teamgamelog.md) | R/wnba_stats_team.R |
| [`wnba_teamgamelogs()`](https://wehoop.sportsdataverse.org/reference/wnba_teamgamelogs.md) | R/wnba_stats_team.R |
| [`wnba_teamgamestreakfinder()`](https://wehoop.sportsdataverse.org/reference/wnba_teamgamestreakfinder.md) | R/wnba_stats_team.R |
| [`wnba_teamhistoricalleaders()`](https://wehoop.sportsdataverse.org/reference/wnba_teamhistoricalleaders.md) | R/wnba_stats_team.R |
| [`wnba_teaminfocommon()`](https://wehoop.sportsdataverse.org/reference/wnba_teaminfocommon.md) | R/wnba_stats_team.R |
| [`wnba_teamplayerdashboard()`](https://wehoop.sportsdataverse.org/reference/wnba_teamplayerdashboard.md) | R/wnba_stats_team.R |
| [`wnba_teamplayeronoffdetails()`](https://wehoop.sportsdataverse.org/reference/wnba_teamplayerdashboard.md) | R/wnba_stats_team.R |
| [`wnba_teamplayeronoffsummary()`](https://wehoop.sportsdataverse.org/reference/wnba_teamplayerdashboard.md) | R/wnba_stats_team.R |
| [`wnba_teamvsplayer()`](https://wehoop.sportsdataverse.org/reference/wnba_teamvsplayer.md) | R/wnba_stats_team.R |
| [`wnba_teamyearbyyearstats()`](https://wehoop.sportsdataverse.org/reference/wnba_teamyearbyyearstats.md) | R/wnba_stats_team.R |
| [`wnba_videodetails()`](https://wehoop.sportsdataverse.org/reference/wnba_videodetailsasset.md) | R/wnba_stats_video.R |
| [`wnba_videoevents()`](https://wehoop.sportsdataverse.org/reference/wnba_videoevents.md) | R/wnba_stats_video.R |
| [`wnba_videostatus()`](https://wehoop.sportsdataverse.org/reference/wnba_videostatus.md) | R/wnba_stats_video.R |

### Adds 4 ESPN WBB and WNBA functions

- [`wehoop::espn_wbb_player_stats()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_player_stats.md)
  function added.

- [`wehoop::espn_wbb_team_stats()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_team_stats.md)
  function added.

- [`wehoop::espn_wnba_player_stats()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_player_stats.md)
  function added.

- [`wehoop::espn_wnba_team_stats()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_team_stats.md)
  function added.

- Removes `furrr` and `future` dependencies and replaces with
  `purrr (>= 0.3.0)`

## **wehoop 1.2.1**

CRAN release: 2021-11-09

- Minor release to stay ahead of `tidyr` release revdepchecks

## **wehoop 1.2.0**

CRAN release: 2021-11-03

- Add returns for all the functions
- Update a handful of field names from the scoreboard functions and to
  also include neutral_site and conference_competition columns for the
  women’s college basketball scoreboard function.

## **wehoop 1.1.1**

- Change functions from
  [`furrr::future_map_dfr()`](https://furrr.futureverse.org/reference/future_map.html)
  functions to
  [`data.table::rbindlist()`](https://rdrr.io/pkg/data.table/man/rbindlist.html)
  functions for loaders.

## **wehoop 1.1.0**

#### **Add schedule loaders**

- [`wehoop::load_wbb_schedule()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
  function added
- [`wehoop::load_wnba_schedule()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
  function added

## **wehoop 1.0.0**

#### **Add team box score loaders**

- [`wehoop::load_wbb_team_box()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
  function added
- [`wehoop::load_wnba_team_box()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
  function added

#### **Add player box score loaders**

- [`wehoop::load_wbb_player_box()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
  function added
- [`wehoop::load_wnba_player_box()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
  function added

#### **Standings functions**

- [`wehoop::espn_wnba_standings()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_standings.html)
- [`wehoop::espn_wbb_standings()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_standings.html)

#### **Getting Started vignette**

- [Getting started with wehoop
  data](https://wehoop.sportsdataverse.org/articles/getting-started-wehoop.html)

## **wehoop 0.9.2**

#### **Quick fix for update db functions**

#### **Dependency pruning**

This update is a non-user facing change to package dependencies to
shrink the list of dependencies.

## **wehoop 0.9.1**

#### **Clean names and team returns**

- All functions have now been given the
  [`janitor::clean_names()`](https://sfirke.github.io/janitor/reference/clean_names.html)
  treatment
- [`wehoop::espn_wbb_teams()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_teams.html)
  has updated the returns to be more identity information related only
- [`wehoop::espn_wnba_teams()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_teams.html)
  to be more identity information related only
- All tests were updated

## **wehoop 0.9.0**

#### **Loading capabilities added to the package**

- [`wehoop::load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
  and
  [`wehoop::update_wbb_db()`](https://wehoop.sportsdataverse.org/reference/update_wbb_db.html)
  functions added
- [`wehoop::load_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wnba_draft.md)
  and
  [`wehoop::update_wnba_db()`](https://wehoop.sportsdataverse.org/reference/update_wnba_db.html)
  functions added

## **wehoop 0.3.0**

#### **Dependencies**

- `R` version 3.5.0 or greater dependency added
- `purrr` version 0.3.0 or greater dependency added
- `rvest` version 1.0.0 or greater dependency added
- `progressr` version 0.6.0 or greater dependency added
- `usethis` version 1.6.0 or greater dependency added
- `xgboost` version 1.1.0 or greater dependency added
- `tidyr` version 1.0.0 or greater dependency added
- `stringr` version 1.3.0 or greater dependency added
- `tibble` version 3.0.0 or greater dependency added
- `furrr` dependency added
- `future` dependency added

#### **Test coverage**

- Added tests for all ESPN functions

##### **Function Naming Convention Change**

- Similarly, data and metrics sourced from ESPN will begin with `espn_`
  as opposed to `wbb_` or `wnba_`.
- Data sourced directly from the NCAA website will start the function
  with `ncaa_`

## **wehoop 0.2.0**

- Added support for ESPN’s play-by-play endpoints with the addition of
  the following functions:
- [`wehoop::espn_wnba_game_all()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md) -
  a convenience wrapper function around the following three functions
  (returns the results as a list of three data frames)
- [`wehoop::espn_wnba_team_box()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
- [`wehoop::espn_wnba_player_box()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
- [`wehoop::espn_wnba_pbp()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_game_all.md)
- [`wehoop::espn_wnba_teams()`](https://wehoop.sportsdataverse.org/reference/espn_wnba_teams.md)
- [`wehoop::espn_wbb_scoreboard()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_scoreboard.md)

## **wehoop 0.1.0**

- Added support for ESPN’s play-by-play endpoints with the addition of
  the following functions:
- [`wehoop::espn_wbb_game_all()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md) -
  a convenience wrapper function around the following three functions
  (returns the results as a list of three data frames)
- [`wehoop::espn_wbb_team_box()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md)
- [`wehoop::espn_wbb_player_box()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md)
- [`wehoop::espn_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_game_all.md)
- [`wehoop::espn_wbb_teams()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_teams.md)
- [`wehoop::espn_wbb_conferences()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_conferences.md)
- [`wehoop::espn_wbb_scoreboard()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_scoreboard.md)
- [`wehoop::ncaa_wbb_NET_rankings()`](https://wehoop.sportsdataverse.org/reference/ncaa_wbb_NET_rankings.md)
- [`wehoop::espn_wbb_rankings()`](https://wehoop.sportsdataverse.org/reference/espn_wbb_rankings.md)
