<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**  *generated with [DocToc](https://github.com/thlorenz/doctoc)*

- [wehoop Copilot Instructions](#wehoop-copilot-instructions)
- [Project Context](#project-context)
- [Repository Workflow](#repository-workflow)
- [Code Style](#code-style)
- [HTTP Layer](#http-layer)
- [Messaging Layer](#messaging-layer)
- [Function Naming](#function-naming)
- [Roxygen Documentation](#roxygen-documentation)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

# wehoop Copilot Instructions

## Project Context

wehoop is an R package (v3.1.0) that wraps the WNBA Stats API, ESPN API (WNBA & WBB), NCAA women's basketball endpoints, Fox Sports, Basketball-Reference, Her Hoop Stats, Bart Torvik, official.nba.com and eight international data providers. It exports 798 functions (including 180 ESPN wrappers, 289 international wrappers and 132 `load_*()` release-dataset loaders) and uses roxygen2 for documentation, testthat for testing, and pkgdown for the documentation site.

When there is any conflict between this file and repository contributor docs, follow `CONTRIBUTING.md` and the current test implementations under `tests/testthat/` as the source of truth.

## Repository Workflow

- Use feature branches for changes.
- `main` is the default branch and release branch.
- For any change to exported functions, update tests and documentation in the same PR.

## Code Style

- Follow tidyverse style: snake_case for variables/functions, 2-space indentation.
- All WNBA Stats API functions use `request_with_proxy()` for HTTP calls with required WNBA headers.
- Use `%||%` (rlang) for null-safe defaults when parsing API responses.
- All returned data frames must pass through `janitor::clean_names()` then `make_wehoop_data()`.
- Use `pad_id()` for game IDs before passing to the API.
- Internal/non-exported helpers are prefixed with `.` (e.g., `.players_on_court_v3_wnba()`).
- Keep imports minimal and explicit; remove unused imports.

## HTTP Layer

WNBA Stats HTTP requests use `request_with_proxy()` in `utils_wnba_stats.R` which handles required WNBA headers:
- `Origin: https://stats.wnba.com`
- `Referer: https://www.wnba.com/`

`.retry_request()` resolves a proxy in this order: explicit `proxy =` arg → `getOption("wehoop.proxy")` → libcurl env vars (`http_proxy` / `https_proxy` / `no_proxy`).

Proxy value accepts a URL string `"http://host:port"` or a named list `list(url=, port=, username=, password=, auth=)` spread into `httr2::req_proxy()`.

Per-call override (`wnba_foo(proxy = ...)`) threads through the WNBA Stats wrappers (which forward `...` to `request_with_proxy`) and `ncaa_wbb_teams()` (which passes `proxy` from `...` to `.retry_request()`). ESPN / Fox / Torvik wrappers and `ncaa_wbb_NET_rankings()` call `.retry_request()` directly without `...`, so use `options(wehoop.proxy = ...)` once at session top (`ncaa_wbb_teams()` is the exception: it takes `proxy` through `...`) — that's the recommended pattern for any session that runs through a proxy.

Shared internal helpers in `utils.R`:
- `.wehoop_stop_for_http_status(resp)` for HTTP response validation. `.retry_request()` turns off httr2's status errors, so any helper that parses a body calls it first (`request_with_proxy()`, the CDN wrappers, the Torvik and Basketball-Reference helpers do; ESPN and Fox go through `check_status()`, which delegates to it). A non-2xx answer raises `wehoop_http_error` (also `wehoop_fetch_error`) naming the status, endpoint and JSON `message`; never parse a body before that check.
- `.wehoop_fallback(expr, what = "<call>", log = fallbacks, fallback = NULL)` for a part of a result that may fail while the function goes on (a sub-frame, a per-date or per-team lookup), with `fallbacks <- new.env()` and `.wehoop_report_fallbacks("<fn>", fallbacks)` once after the loop: one warning-level alert with the count and causes, never one per row.
- `make_wehoop_data()` for standardizing data frame output
- `pad_id()` for zero-padding game IDs

ESPN and the other non-WNBA-Stats live endpoints call `.retry_request()` (httr2 with a timeout and retries).

## Messaging Layer

User-facing messages use `cli`:
- `cli::cli_alert_danger()` for errors
- `cli::cli_alert_warning()` for a degraded-but-continuing result (never from a `tryCatch(warning =)` handler)
- `cli::cli_alert_success()` for completion messages

## Function Naming

| Data Source      | Prefix                      | Example                                             |
| ---------------- | --------------------------- | --------------------------------------------------- |
| WNBA Stats API   | `wnba_`                     | `wnba_leagueleaders()`, `wnba_boxscoretraditionalv3()` |
| ESPN WNBA        | `espn_wnba_`                | `espn_wnba_pbp()`, `espn_wnba_teams()`              |
| ESPN WBB         | `espn_wbb_`                 | `espn_wbb_pbp()`, `espn_wbb_teams()`                |
| NCAA WBB         | `ncaa_wbb_`                 | `ncaa_wbb_teams()`                                   |
| Data loaders     | `load_wnba_` / `load_wbb_`  | `load_wnba_pbp()`, `load_wbb_team_box()`            |
| Fox Sports       | `fox_wnba_` / `fox_wbb_`   | `fox_wnba_pbp()`, `fox_wbb_teams()`                 |
| Basketball-Reference | `bref_wnba_`            | `bref_wnba_player_stats()`                          |
| Her Hoop Stats   | `hhs_`                      | `hhs_teams()` (subscription)                        |
| Bart Torvik      | `bart_wbb_`                 | `bart_wbb_ratings()`                                |
| NCAA WBB loaders | `load_ncaa_wbb_`            | `load_ncaa_wbb_pbp()`, `load_ncaa_wbb_rapm()`       |
| International    | `fiba_`, `genius_`, `atrium_`, `nbl_`, `scb_`, `feb_`, `tbf_`, `wjbl_` (+ per-competition aliases) | `fiba_gdap_schedule()`, `genius_pbp()`, `wjbl_pbp()` |

**`load_ncaa_wbb_*()` family (3.0.0)**: 13 loaders (`pbp`, `shots`, `lineups`,
`matchup_stints`, `possessions`, `rapm_within_team`, `rapm` (league-wide),
`player_box`, `team_box`, `rosters`, `team_rosters`, `schedule`, `team_ids`)
reading datasets produced by the sportsdataverse-py NCAA engine over
stats.ncaa.org — wehoop ships loaders only. Coverage 2010-2026 (`shots`
2019-2026, `rapm` 2011-2026). **Model-dataset loaders (3.0.0)**:
`load_wnba_player_impact()`, `load_wbb_player_value()`, `load_wbb_ratings()`,
`load_wnba_stats_possessions()`; 3.1.0 adds `load_wbb_team_adjustment_ledger()`
and `load_wbb_adjusted_breakdowns()`. `load_wbb_head_coaches()` and
`load_wbb_assistant_coaches()` (3.1.0) read one CC BY-SA 4.0 file each, no `seasons`.

## Roxygen Documentation

Every exported function needs:

- `@name` and `@rdname` tags with `NULL` object
- `@title` with bold markdown description
- `@author` tag
- `@param` for every parameter with descriptive text
- `@return` with markdown tables documenting column names and types for each data frame returned
- `@importFrom` for specific function imports
- `@export`
- `@family` for grouping in pkgdown (e.g., "WNBA PBP Functions", "ESPN WBB Functions")
- A runnable example, formatted per source family:
  - **ESPN wrappers** (`espn_wbb_*`, `espn_wnba_*`): use a standard `@examples` block wrapped in `\donttest{}` (live-API examples). Do NOT add `@details` code blocks.
    ```r
    #' @examples
    #' \donttest{
    #'   espn_wbb_team_roster(team_id = "2509", season = 2025)
    #' }
    ```
  - **WNBA Stats API and NCAA wrappers** (`wnba_*`, `ncaa_wbb_*`): preserve the legacy `@details`-with-fenced-code-block convention from wehoop 2.x for backward compatibility.
    ```r
    #' @details
    #' ```r
    #'  wnba_functionname(game_id = "1022200034")
    #' ```
    ```

## Testing

- Use `skip_on_cran()` and `skip_on_ci()` guards for all live API tests.
- Add a source-specific env-var skip helper immediately after `skip_on_ci()`:
  - `skip_wnba_stats_test()` for `test-wnba_*.R`
  - `skip_espn_test()` for `test-espn_wbb_*.R` and `test-espn_wnba_*.R`
  - `skip_ncaa_wbb_test()` for `test-ncaa_wbb_*.R`
  These helpers live in `tests/testthat/helper-skip.R` and gate on env vars (`WNBA_STATS_TESTS=1`, `ESPN_TESTS=1`, `NCAA_WBB_TESTS=1`).
- **Column assertions must always use the subset direction** — expected ⊆ actual:
  `expect_in(sort(expected_cols), sort(colnames(x)))`. WNBA and ESPN APIs add columns without removing old ones, so strict `expect_equal(sort(colnames(x)), sort(cols))` will flag on any new column. The subset direction is the only pattern that survives upstream drift.
- **Always add a skip-if-empty guard immediately after the API call**, before any assertion that touches `x[[1]]`:
  ```r
  x <- wnba_func(...)
  if (length(x) == 0 || is.null(x[[1]]) || !is.data.frame(x[[1]]) ||
      nrow(x[[1]]) == 0) {
    skip("No rows returned from endpoint at test time")
  }
  ```
  This handles transient 500s, HTTP/2 stream errors, and empty responses without polluting the failure report.
- For tests that assert against multiple result sets (`x[[1]]..x[[N]]`) where the API sometimes returns fewer elements, wrap each assertion in a per-index null/empty-column helper:
  ```r
  check_cols <- function(i, cols) {
    if (length(x) < i || is.null(x[[i]]) || !is.data.frame(x[[i]]) ||
        ncol(x[[i]]) == 0) return(invisible(NULL))
    expect_in(sort(cols), sort(colnames(x[[i]])))
    expect_s3_class(x[[i]], "data.frame")
  }
  ```
  See `test-wnba_teamvsplayer.R` and `test-wnba_playerdashboardbyclutch.R`.
- For dynamic columns, `expect_true(all(core_cols %in% colnames(x)))` is equivalent to the subset-direction `expect_in()`.
- Add `Sys.sleep(3)` at the end of WNBA Stats API tests for rate limiting.
- Test game ID: `"1022200034"` for known completed WNBA games.

### Environment Variables

| Variable             | Description                  | Helper                    |
| -------------------- | ---------------------------- | ------------------------- |
| `WNBA_STATS_TESTS=1` | Enable WNBA Stats API tests  | `skip_wnba_stats_test()`  |
| `ESPN_TESTS=1`       | Enable ESPN API tests        | `skip_espn_test()`        |
| `NCAA_WBB_TESTS=1`   | Enable NCAA WBB tests        | `skip_ncaa_wbb_test()`    |
| `FOX_TESTS=1`        | Enable Fox Sports tests      | `skip_fox_test()`         |
| `OFFICIAL_NBA_TESTS=1` | Enable official.nba.com tests | `skip_official_nba_test()` |
| `WEHOOP_LOAD_TESTS=1` | Enable `load_*()` release-asset tests | `skip_load_test()` |
| `WEHOOP_INTL_LIVE_TESTS=1` | Enable international-family live tests | `skip_intl_live()` |
| `GENIUS_PROXY`       | Proxy the Genius live tests need | `skip_intl_live("GENIUS_PROXY")` |

On CI, most live API tests are additionally guarded with `skip_on_ci()`. Setting env vars alone will not run those tests unless that guard is intentionally relaxed.

## Conventional Commits

Use the format: `type: description`

Types: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`, `style`, `perf`, `ci`

- Optional scope is encouraged for clarity (e.g., `docs(instructions): ...`, `feat(pbp): ...`).
- Use `type!:` or a `BREAKING CHANGE:` footer for breaking changes.
- Keep commits logically grouped so each commit is easy to review and revert.

**Important**: Never include AI agents or assistants (e.g., Claude, Copilot) as co-authors on commits. Omit all `Co-Authored-By` trailers referencing AI tools.

## Documentation Maintenance

Two regeneration steps are part of the commit workflow whenever the relevant sources change. Both are mechanical — never edit the generated regions by hand.

- **Markdown TOCs.** `NEWS.md`, `CLAUDE.md`, `CONTRIBUTING.md`, `.github/copilot-instructions.md`, and `.github/pull_request_template.md` carry a doctoc-generated TOC inside marker comments. (`cran-comments.md` is intentionally excluded — it is a short CRAN-submission file.) After editing any of them, run:

  ```sh
  Rscript tools/run_doctoc.R --maxlevel 2 \
    NEWS.md CLAUDE.md CONTRIBUTING.md \
    .github/copilot-instructions.md .github/pull_request_template.md
  ```

  `tools/run_doctoc.R` is a no-deps R replacement for the npm `doctoc` CLI; it is idempotent and runs without Node.js. Use `--maxlevel 2` (level-3 sub-entries crowd the nav).

- **README.md.** Rendered from `README.Rmd` (with `output: github_document: { toc: true, toc_depth: 2 }`). After editing the Rmd, run `devtools::build_readme()` and commit `README.Rmd` + `README.md` together. Never hand-edit `README.md`.

- **DESCRIPTION.** After editing `DESCRIPTION` (deps, versions, `Authors@R`, etc.), run `usethis::use_tidy_description()` to normalize field order, alphabetize `Imports`/`Suggests`, and reflow long lines. Run it even for one-line edits.

- **Release notes triad — `NEWS.md` / `cran-comments.md` / `_pkgdown.yml`.** Whenever you add a `NEWS.md` bullet, check the other two:
  - `NEWS.md` — all new bullets go under the most recent **unreleased** version heading (currently `# **wehoop 3.1.0**`; 3.0.0 shipped to CRAN on 2026-08-24, 3.1.0 is not yet submitted). Do NOT create a new version section ahead of release; extend the existing subsections (`### Bug fixes`, `### Deprecations`, `### Test infrastructure`, ...). After the release ships the rule rolls forward to the next dev version.
  - `cran-comments.md` — every user-visible / behavioral change in `NEWS.md` should be reflected in `cran-comments.md` before submission. Internal-only changes (refactors, test infra, dev tooling) can be omitted.
  - `_pkgdown.yml` — new exports go in the right `reference:` section. `starts_with()` selectors auto-pick up `wnba_*` / `espn_*` / `ncaa_*` prefixes; explicitly-listed functions need a manual entry. `lifecycle::deprecate_stop()` + `@keywords internal` excludes a function from the rendered index by default.

## Cross-Source Crosswalk Surface

The package has a cross-source identity crosswalk layer for both WNBA and WBB,
producing wide tibbles keyed on `espn_team_id`.

**Public surface:** `wnba_team_crosswalk()` / `wbb_team_crosswalk()`,
`wnba_schedule_crosswalk()` / `wbb_schedule_crosswalk()`,
`wnba_player_crosswalk()` / `wbb_player_crosswalk()`, plus cached
`load_wnba_*_crosswalk()` / `load_wbb_*_crosswalk()` loaders.
Supporting scrapers: `bart_wbb_ratings()`, `bart_wbb_game_schedule()`,
`fox_wbb_teams_all()`.

**Engine (`R/crosswalk_basketball.R`) — internal `.bb_*` helpers:**

- `.bb_normalize_college_team(x)` — contracting key normalizer: `&` → "and",
  "State" → "St", "Saint"/"St." → "st"; stable across spelling variants.
- `.bb_to_eastern(x)` — UTC datetime/Date → Eastern-Time `Date` (no
  `lubridate`; offset derived from the date itself).
- `.bb_fuzzy_match(left, right, min_confidence = 0.92)` — blocked
  Jaro-Winkler player matching with exact-name first pass and jersey
  tiebreaker; operates within `espn_team_id` blocks.

**Key conventions:**

- `wbb_schedule_crosswalk()` passes `fox = <empty frame>` to
  `wbb_team_crosswalk()` to skip the expensive `fox_wbb_teams_all()`
  enumeration (~40–60 calls). `wbb_player_crosswalk()` uses `fox = NULL`
  (default) so Fox data is fetched for player matching.
- Torvik games where either team cannot resolve to an ESPN id surface as
  `bart_only` rows (ESPN columns NA) — they are never silently dropped.
- WBB alias tables (`.wbb_bart_alias`, `.wbb_fox_display_alias`) bridge
  name divergences before normalization.
- Live crosswalk tests carry `skip_on_cran()` + `skip_on_ci()` + a
  source-specific env-var skip + a `skip_if(nrow(...) == 0, ...)` empty
  guard immediately after each fetch.

## V3 API Notes

- V3 endpoints return nested JSON -- use `purrr::pluck()` for extraction.
- V3 PBP clock format is `"PT10M30.00S"` not `"MM:SS"`. Parsed with base R `regexec()`/`regmatches()`.
- V3 PBP substitutions: `personId` = outgoing player, incoming parsed from "SUB: IncomingPlayer FOR OutgoingPlayer" in description.
- V3-to-V2 conversion pipeline (`wnba_pbp()` V3 path): `wnba_playbyplayv3()` -> `.build_player_roster_wnba()` -> `.v3_to_v2_format_wnba()` -> `.players_on_court_v3_wnba()`.
- `.players_on_court_v3_wnba()` uses `wnba_gamerotation()` stint data with interval mapping (not substitution-event parsing like V2). As of 3.0.0, if `wnba_gamerotation()` fails or returns empty it falls back to the pre-v3 substitution-inference path (`.players_on_court()`) instead of returning all-NA lineup columns.
- V3 boxscore endpoints namespace: `boxscoretraditionalv3`, `boxscoreadvancedv3`, `boxscoreusagev3`, `boxscoresummaryv3`, etc.

## WNBA-Specific Details

- **Quarter length**: 10 minutes (not 12 like NBA)
- **Regulation time**: 40 minutes total (not 48)
- **Overtime**: 5 minutes (same as NBA)
- **Game ID format**: Start with "10" (e.g., `"1022200034"`)
- **LeagueID**: "10" for WNBA endpoints
- **Base URL**: `https://stats.wnba.com/stats/{endpoint}`
- **Time calculations**: Use 600 seconds per quarter (not 720), 2400 seconds for regulation (not 2880)

## Common Pitfalls

- **Return-value initialization is mandatory**: every wrapper that `return(X)` where `X` is assigned only inside `tryCatch(expr = {...})` must initialize `X` *before* the `tryCatch`. Otherwise, when the API errors, `return(X)` throws `object 'X' not found` instead of the intended empty-list fallback. Applies to `df_list`, `plays_df`, `pbp`, `teams`, `standings`, `conferences`, `resp`, `games`, `data`, etc. — any return variable.
- **No `warning =` handler on a wrapper's `tryCatch`**: it stops `expr` at the first warning and returns the empty fallback. Wrap the body as `expr = .wehoop_with_warnings("<function name>", { ... })` (`R/utils.R`), which re-raises each warning as a classed `wehoop_warning` naming the function and lets the body finish. Every `error =` handler must name the cause: `.report_api_error(e, ...)` or `{conditionMessage(e)}`.
- When dropping a known-transient column inside a function, use `dplyr::select(-dplyr::any_of("colname"))` instead of `dplyr::select(-"colname")`. The bare form errors the moment upstream drops the column.
- When renaming columns after `janitor::clean_names()`, use `dplyr::rename(dplyr::any_of(c(new = "old")))` so the function survives upstream rename/drops without breaking.
- ESPN API columns change over time — **column assertions in tests must use the subset direction** (`expect_in(expected, actual)`).
- V3 endpoints return different structures per endpoint — verify response structure.
- `pad_id()` must be called on game IDs before passing to the API.
- Local editor/worktree artifacts (e.g., `.vscode`, `.claude`, `tools/`, temp logs) can cause `R CMD check` notes — add them to `.Rbuildignore`.
- Never edit `NAMESPACE` or `man/` files by hand; regenerate with `devtools::document()`.
- WNBA time calculations use 10-minute quarters (600 seconds/quarter, 2400 seconds regulation) — **not** the NBA 12-minute / 720-second / 2880-second constants. The old `.players_on_court()` helper in `wnba_stats_pbp.R` had this bug and was corrected in 3.0.0.
- **`load_wbb_pbp()` / `load_wnba_pbp()` free-throw semantics**: ESPN's `type_text` is `"MadeFreeThrow"` for both made and missed free throws, and `score_value` carries the attempt's point value (1) even on a miss — filter on `scoring_play`, not `type_text`/`score_value`. `load_wbb_pbp()` also documents the producer-appended `pregame_home_prob` / `home_win_prob` columns.
- **Pre-halves-era pbp clock columns**: pre-2006 WNBA and pre-2016 NCAA WBB seasons actually played halves, not quarters; the published pbp datasets have been republished with correct halves-era clock columns as of 3.0.0.
- **`espn_wbb_standings()` is conference-grouped** (`level=3`) as of 3.0.0, not the flat `level=1` list, which silently omitted newer D-I teams. The result adds a `conference` column.
- All DB-capable `load_*()` loaders (`dbConnection`/`tablename` args) now forward `...` into `DBI::dbWriteTable(...)` and actually issue the write — as of 3.0.0 this is consistent across every documented DB-write loader.
- `wnba_videoevents()` and the four `wnba_draftcombine*()` wrappers are soft-deprecated (`lifecycle::deprecate_warn()`) in 3.0.0 (dead upstream endpoints, but they still return whatever comes back). `wnba_scoreboard`, `wnba_playercareerbycollege`, `wnba_teamhistoricalleaders`, `wnba_teamgamestreakfinder`, and `wnba_boxscoreplayertrackv2` are already hard-deprecated (`lifecycle::deprecate_stop()`).

## Cheat sheet

There is a printable one-page reference for this package at
<https://sportsdataverse.org/cheatsheets/wehoop.pdf>, one of [a set covering every SportsDataverse package](https://sportsdataverse.org/cheatsheets).
Keep it in mind when adding or renaming an exported function: the sheet is a
hand-built canvas, so a surface change means the sheet needs a revision too.
