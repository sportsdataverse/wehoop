## Release summary

This is a minor release (3.1.0), an update to 3.0.0 (CRAN, 2026-08-24). The
full list of changes is in NEWS.md. The main additions:

* International women's basketball: 8 new league families (FIBA, Genius
  Sports, Sportradar Atrium, NBL / WNBL, the German DBBL, the Spanish FEB,
  the Turkish Basketball Federation and Japan's W League) plus
  per-competition shortcuts. Each family waits at least 1 s between
  requests to a host and, when one fails or finds nothing, raises classed conditions (`wehoop_no_data`,
  `wehoop_asset_fetch`, `wehoop_bad_request`).
* WNBA referee assignments from official.nba.com
  (`wnba_referee_assignments()`), new conference and division membership
  loaders (`load_wbb_groups()`, `load_wnba_groups()` and friends), WNBA
  Stats release loaders (game lineups, player and team box scores, metric
  curves, rolling windows and matchups) and Fox Sports,
  Basketball-Reference and crosswalk improvements.
* `load_ncaa_wbb_linescore()`, `load_ncaa_wbb_team_stats()` and `load_ncaa_wbb_officials()`:
  points by period, team statistics and officials of women's college basketball games.
* `load_ncaa_wbb_blended_rating()`: women's college basketball players rated by season, from
  the box score and on-court results together, 2013 onward.
* `load_wbb_adjusted_breakdowns()`, `load_wbb_head_coaches()` and `load_wbb_assistant_coaches()`:
  women's college basketball team rates adjusted for the opponents played, head coaches from
  2011 and assistant coaches from 2024 (teams with a Wikipedia season article). The package downloads the coach tables, which are under
  CC BY-SA 4.0; it does not contain them.
* Seven loaders for tables built from the ESPN and WNBA Stats releases: officials by season,
  team and player splits by game, and WNBA shots with the ten players on the court.
* Six loaders for more WNBA releases: on-off results, stints and units of one to five
  teammates by game, wnba.com's gravity scores, and ESPN's injury list and head coaches, saved daily.
* Nine loaders for other published tables: percentiles (`load_wbb_percentiles()`,
  `load_wnba_percentiles()`), college rolling windows and shot curves, WNBA current
  impact, shot value (players and teams), play type impact and adjusted team strength.
* `wnba_game_story()` and `wbb_game_story()`: how the winner won a game, as
  six tibbles from the play-by-play and box scores (no network calls).
* Second-chance stats (`wnba_second_chance_plays()`,
  `wnba_team_second_chance_box()`, `wnba_player_second_chance_box()`, their
  season sums and the `wbb_` twins): the plays after an offensive rebound
  and their field goals, free throws, points and assists, from the
  play-by-play (no network calls).
* A stats.wnba.com result set with headers and no rows keeps its columns,
  and the `SeasonHighs`/`CareerHighs` value column is always `STAT_VALUE`.
* `wnba_shotqualityleaders()` and `wnba_gravityleaders()`: the WNBA.com
  "Inside the Game" shot quality and gravity leaders from stats.wnba.com
  (2025 onward).
* `wnba_shot_zones()` uses a corner-three rule that fits the WNBA line, so it
  relabels some threes and close twos.
* `espn_*_injuries()`, `espn_*_team_schedule()`, `espn_*_game_odds()`,
  `espn_*_venues()`, `espn_*_coaches()`, `espn_*_athletes_index()`,
  `espn_*_seasons()` and other ESPN functions fill columns that were `NA`,
  and the ESPN player game log, splits and overview return the statistics,
  which came back empty.
* `wnba_pbp()` returns the right players on court when a play and a
  substitution share a clock time, and with `version = "v2"` computes
  `minute_game` and `time_remaining` correctly.
* Fixes for ESPN play-by-play running scores, past-season ESPN rosters,
  `wnba_todays_scoreboard()` and the cdn.nba.com / cdn.wnba.com headers,
  `wbb_team_crosswalk()`, `bart_wbb_ratings()` and `espn_*_game_rosters()` (a
  field ESPN leaves out no longer empties the roster or drops the player).
* `wbb_team_crosswalk()` lists the teams that were Division I in the
  requested season instead of today's teams, and
  `espn_wbb_season_group_teams()` / `espn_wnba_season_group_teams()` read
  every page instead of stopping at 200 teams.
* `espn_*_team_leaders()`, `espn_*_team_injuries()`, `espn_wnba_conferences()`
  and `espn_wnba_transactions()` return the data asked for (by default the
  current calendar year of transactions), `espn_wbb_franchises()` returns
  every franchise instead of the first 200, and `espn_wnba_scoreboard()`
  gives no error message for a date with no games.
* Three stats.ncaa.org to ESPN crosswalk loaders
  (`load_wbb_ncaa_espn_team_crosswalk()`, `load_wbb_ncaa_espn_schools()`,
  `load_wbb_ncaa_espn_school_seasons()`), and the `load_ncaa_wbb_*()`
  loaders now return their numeric stats.ncaa.org and ESPN join ids as
  integer.
* `load_wbb_team_adjustment_ledger()` (needs arrow) breaks the women's
  college team ratings down by game.
* `load_wnba_stats_shot_quality()` and `load_wnba_team_power_index()` (needs
  arrow) load two more published WNBA releases.
* The release loaders accept exactly the seasons the data releases
  publish, fall back to the newest published season when the current one
  is not out yet, retry slow downloads, and return ESPN and WNBA Stats join
  ids as integer (including `entity_id` / `team_id` in
  `load_wnba_stats_metric_curves()` and `load_wnba_stats_rolling_windows()`;
  an id that is not a whole number becomes NA with a warning).
  `update_wbb_db()` / `update_wnba_db()` build every published season, add the
  seasons an existing table lacks, and leave the table as it was when the
  schedules cannot be read. After the data releases' 2026-11
  backfill, the WBB and WNBA loaders no longer skip seasons that used to be
  missing, every published season of these loaders is available as `.rds`,
  so they do not need arrow for an older season (the team adjustment
  ledger and the team power index are parquet only), and `load_wbb_player_stats()` starts in
  2010 (the withdrawn 2006-2009 files held multi-season totals),
  `load_wbb_standings()` in 2001, `load_wbb_player_crosswalk()` in 2007
  (the WBB schedule and player crosswalks also gain integer stats.ncaa.org
  ids), `load_wnba_rosters()` in 2002 (2002-2023 built from box scores), and
  `load_wnba_team_stats()` and `load_wnba_player_stats()` in 1997.
  `load_wnba_stats_coaches()` skips the unpublished 2019 season (also
  for `seasons = TRUE` and `update_wnba_stats_db()`), warning without a
  download when 2019 is asked for.
* Dependencies: jsonlite now requires (>= 1.6) for parse_json(), httr2
  (>= 1.2.0) for req_perform_parallel(max_active = ) and its mocks, withr is a new import and
  tibble moved from Suggests to Imports. Rcpp and RcppParallel (unused; the
  package has no compiled code) are no longer imported, glmnet, Matrix and
  stringdist moved to Suggests, and usethis, cachem, crayon, ggrepel, gh,
  memoise, piggyback and tictoc (all unused) are no longer suggested.
  magrittr and lubridate are no longer imported, xml2 is no longer
  suggested, bit64 joined Suggests (the game-story and second-chance
  functions use it, via `rlang::check_installed()`, to read 64-bit integer
  columns), and testthat now requires (>= 3.1.9).
* Warnings and errors (behavior change). A warning while a wrapper parses
  its data no longer cuts the result short: it is raised as an R warning
  of class `wehoop_warning` that names the function, and the function
  returns its data. Since these are warnings rather than messages,
  `suppressMessages()` no longer hides them. An HTTP error answer is no
  longer parsed as data: it raises a classed `wehoop_http_error`. Parts of
  a result that fail to build are reported once instead of dropped
  silently, and `espn_wbb_scoreboard()` sends one request per date instead
  of four (it used to return every game four times).

## Test environments

The first two checks below ran on 01b3e9db7 and f66cc7fb7 (2026-12-26). Repeat all of them,
the PDF manual included, on the commit to be submitted and update this section.

* R-hub v2, R-devel (2026-12-25 r91158), `--as-cran --no-manual`, 2026-12-26
  (https://github.com/sportsdataverse/wehoop/actions/runs/51968318888):
  `Status: OK` on linux and windows, tests 0 failures, 0 warnings, 894 skips,
  10,338 passes on each; installed size 7.4 Mb, reported as INFO.
* Ubuntu 24.04, R 4.5.3, `R CMD check --as-cran --run-donttest --timings
  --no-manual` on the tarball built from `git archive` (2,229,600 bytes),
  NOT_CRAN unset, no API keys, 2026-12-26: 0 errors, 0 warnings, 2 NOTEs: links
  (below), and one test fixture whose path was over 100 bytes. Tests: 0
  failures, 0 warnings, 894 skips, 10,338 passes. It ran on f66cc7fb7; 01b3e9db7
  shortens that file name, and R-hub's portable file name check is OK there.
* GitHub Actions R-CMD-check: macos-latest and ubuntu-latest (R release,
  `--as-cran --no-manual`) run on every pull request.
* Local Windows 10 x64, R 4.6.0 (ucrt), with the PDF and HTML manuals, on
  caafd24dc (2026-12-11): `Status: 1 NOTE` (example timing). 26 commits older.
* Earlier in this cycle, the tarball of 661c66fc6 checked offline under
  R 4.6.0 (`R CMD check --run-donttest --no-tests --no-manual` with every
  proxy variable pointed at a closed local port) gave `Status: OK`: with no
  network, every `\donttest{}` example runs to the end, the failed
  requests showing up as warnings or as errors caught by the examples'
  `try()`. Not re-run since; the game-story and second-chance examples
  added since run only in interactive sessions, and the Inside the Game
  functions have no examples.
* win-builder: not used (unreachable from this machine since 2026-11-24).

## R CMD check results

0 errors | 0 warnings | 0 notes on R-hub (linux and windows, R-devel;
R-hub does not run `\donttest{}` examples). The Ubuntu check gave one
NOTE that still applies there:

* **Possibly invalid URLs.** GitHub and orcid.org links answered 403 to that
  machine's proxy, and herhoopstats.com and stats.wnba.com were switched off on
  it on purpose; they open in a browser, and R-hub reports none of them.
* **Example timing.** No example used 5 s of CPU. Two went over 5 s elapsed,
  waiting on the network: `nbl_rosetta_player_stats` (0.08 s CPU, 9.85 s
  elapsed) and `nbl_rosetta_teams` (0.12 / 5.67). On 2026-12-11 seven others
  did, up to 12.41 s, and in a check earlier that day none did.

* **Installed package size (INFO).** Ubuntu, R 4.5.3 (R-hub linux: 7.4 Mb):

      checking installed package size ... INFO
        installed size is  5.9Mb
        sub-directories of 1Mb or more:
          help   3.2Mb
          R      2.2Mb

  This is down from 6.7 MB earlier in this release cycle. The large
  families link to one family index page in "See also" instead of n²
  cross-links, each family's shared notes are printed once, alias pages
  link to the return table of the function they wrap instead of repeating
  it, and the nine Turkish federation leaders wrappers share one help page.
  What remains is mostly the documented return-column tables: wehoop
  exports 810 functions (up from 452 in 3.0.0; 289 of them belong to the new
  international league families), documented on 597 help pages
  (`man/*.Rd` files), 440 of which carry a table of the columns the
  function returns. The package has no compiled
  code and ships no large data (`data/` holds one 2.6 KB file).

The URL check (CRAN incoming feasibility) passed. The help pages name
Basketball-Reference without linking to it: the site answers automated
requests with HTTP 503. They give stats.wnba.com deep pages as plain text
for the same reason: that host stalls requests from data-center machines.
The DESCRIPTION link to <https://stats.wnba.com/> is unchanged since 3.0.0.

## Reverse dependencies

There are no reverse dependencies on CRAN
(`tools::package_dependencies("wehoop", reverse = TRUE, which = "all", db = available.packages(repos = "https://cloud.r-project.org"))`
is empty, 2026-12-26).

## Notes for the CRAN team

### Deprecations

The 32 `tbf_*()` functions (Turkish Basketball Federation) are new in 3.1.0
and already call `lifecycle::deprecate_warn()`: the federation's API started
to answer every request with HTTP 403 while this version was in development.
They will be removed in a later release. Their examples run inside `try()`
in `\donttest{}`.

The 3.0.0 cran-comments said the following defunct wrappers (they call
`lifecycle::deprecate_stop()` because their WNBA Stats endpoints no longer
return data) would be removed in 3.1.0. They stay exported in 3.1.0 to give
users more notice; their error messages and help pages now say they will
be removed in a future release, no earlier than 3.2.0:

* `wnba_boxscorehustlev2()`
* `wnba_hustlestatsboxscore()`
* `wnba_leaguehustlestatsplayer()`
* `wnba_leaguehustlestatsplayerleaders()`
* `wnba_leaguehustlestatsteam()`
* `wnba_leaguehustlestatsteamleaders()`
* `wnba_videodetails()`
* `wnba_videodetailsasset()`

### Examples

* Some examples run only in interactive sessions (`@examplesIf
  interactive()`), because each takes several seconds or many requests.
  The help pages that document several loaders run two of them; the rest
  are interactive-only:
  * The other loaders on the `load_wnba_stats_coaches`, `load_wnba_draft`
    and `load_wbb_game_rosters` pages, one release-file download each.
  * `load_wnba_game_units()`, a release file of about 8 MB.
  * `wjbl_pbp()` (the route takes 5 to 10 s to answer),
    `atrium_player_stats()` (the server can take 5 s to build a season's
    tables), `espn_wbb_teams()` (one request per conference, about 30),
    `espn_wbb_venues()` (one per venue, about 1,000) and `espn_wbb_leaders()`
    (one per player, about 200).
    A quick call to a related function (`wjbl_game()`, `atrium_players()`,
    `espn_wbb_conferences()`) runs on those pages instead.
  * On the `espn_wbb_game_all` and `espn_wnba_game_all` pages: the team
    and player box examples (`espn_wbb_game_all()` and
    `espn_wnba_game_all()` return those tables too) and the game roster
    example (one request per team).
  * `wnba_schedule_crosswalk()`, `wbb_schedule_crosswalk()` and
    `wbb_player_crosswalk()`: each builds a whole season's crosswalk from
    several sources, one request per game date or team.
  * The season loaders whose file is several MB and grows through the
    season: `load_ncaa_wbb_{pbp,shots,lineups,matchup_stints,possessions,player_box}()`,
    `load_wbb_{pbp,shots,game_rosters,player_box}()`, `load_wnba_pbp()`,
    `load_wnba_stats_pbp()` and `load_wnba_stats_game_lineups()`.
  * `wnba_player_crosswalk()`, `wnba_shot_zones()` and the three
    `bref_wnba_*()` functions: stats.wnba.com and basketball-reference.com
    stall or refuse requests from data-center machines.
  * The game-story and second-chance functions (`wnba_game_story()`,
    `wbb_game_story()` and the ten `*_second_chance_*()` functions): they
    make no network calls themselves, but their examples first load a
    season of play-by-play and box scores with the release loaders
    (`load_wnba_pbp()`, `load_wnba_team_box()`, `load_wnba_player_box()` and
    their `wbb` twins). Their
    tests run on committed fixtures.
  * `wnba_shotqualityleaders()` and `wnba_gravityleaders()` (stats.wnba.com,
    as above) show their usage in `@details`.
* The Her Hoop Stats examples are in `\dontrun{}`: the functions need a
  paid subscription.
* The other networked examples are in `\donttest{}` and read public data.
  Many WNBA Stats wrappers show their usage as a code block in `@details`
  instead of `@examples`.

### Tests

Every test that needs the network is skipped on CRAN (`skip_on_cran()` plus
an opt-in environment variable per source). The tests that run on CRAN read
committed fixtures and mock the HTTP layer.

### Writing files

`update_wbb_db()`, `update_wnba_db()` and `update_wnba_stats_db()` used to
default `dbdir` to the working directory. They now default to
`tools::R_user_dir("wehoop", "data")`; no example or test calls them.
