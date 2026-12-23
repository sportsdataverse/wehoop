#' **Second-chance plays: the plays after an offensive rebound**
#'
#' @description
#' Flags every play of one or many games with its possession, the possession's
#' offense and its chance number, and marks the second-chance window: the plays
#' of a possession after its first offensive rebound. `wnba_second_chance_plays()`
#' reads WNBA games and `wbb_second_chance_plays()` women's college games; both
#' count alike. They work on a game in progress, and they return the same
#' columns, with the same values, as sportsdataverse-py's `second_chance_plays()`
#' (a parity test replays its output on real games).
#'
#' @section Definitions:
#' * **Possession**: a field-goal attempt, a free throw (by its play type; not a
#'   technical), a turnover or a rebound names the offense, and a possession
#'   runs until such a play is the other team's or the period ends. Fouls,
#'   substitutions, timeouts and steals belong to the possession in progress;
#'   a play before its period's first play that names an offense belongs to
#'   none.
#' * **Offensive rebound**: a rebound by the team on offense, team rebounds
#'   included, but not the dead-ball one between two free throws of a trip, one
#'   after a technical free throw or one with no time left. ESPN's college feed
#'   marks no free throw technical, so a college technical counts as a normal
#'   free throw.
#' * **Second-chance window**: every play of a possession strictly after its
#'   first offensive rebound, to the end of the possession (the rebound row
#'   itself is not in it). A defensive foul or substitution in it is marked but
#'   counts nothing.
#' * **Counted**: the window's plays by the offense. Field-goal attempts (a
#'   missed end-of-period heave is no attempt, as the box leaves it out) and the
#'   made ones, threes (`points_attempted` 3 where the plays carry it, else the
#'   text and `x_legacy` / `y_legacy`), free throws by their play type (some
#'   college feeds mark no free throw a shooting play; the offense's technical
#'   free throws included), and assists: made field goals whose text credits an
#'   assist and that name the passer (`athlete_id_2`). The shooter
#'   (`athlete_id_1`) gets the field goals and free throws, the passer the
#'   assist.
#' * **Points**: a player's `sc_pts` is `2 * sc_fgm + sc_fg3m + sc_ftm`. A
#'   team's `sc_pts` reads the running score: the rise of the offense's highest
#'   score so far on each window play, so a stale row that dips the score and
#'   the row that restores it add nothing. `sc_pts_unattributed` is the gap, 0
#'   unless the feed's score and its plays disagree.
#'
#' Each game's plays are read in `order_index` order (the corrected play order
#' the releases carry) where every play of the game has a distinct one, else in
#' `game_play_number` order (each by its value, so a character number sorts 2
#' before 10). A play without a `game_id`
#' belongs to no game and is left out of the counts, with a warning
#' (sportsdataverse-py drops such plays, with a warning).
#'
#' @param pbp The plays of one or many games, as returned by [load_wnba_pbp()]
#'   or [load_wbb_pbp()] (a `data.frame`, tibble or `data.table`). Needs
#'   `game_id`, `game_play_number`, `period_number`, a period clock
#'   (`start_quarter_seconds_remaining` or `start_period_seconds_remaining`),
#'   `team_id`, `type_text`, `text`, `shooting_play`, `scoring_play`,
#'   `home_score`, `away_score`, `home_team_id` and `away_team_id`;
#'   `points_attempted`, `x_legacy`, `y_legacy`, `athlete_id_1` and
#'   `athlete_id_2` are read where present.
#'
#' @return `pbp` as a tibble, in its row order, with these columns added (any
#'   of them already in `pbp` is computed afresh). They are `NA` on a play before
#'   its period's first play that names an offense, on every play of a game
#'   without one and on a play without a `game_id`; there `sc_play_pts` is 0.
#'
#'    |col_name                    |type    |description |
#'    |:---------------------------|:-------|:-----------|
#'    |possession_number           |integer |The play's possession, 1-based within the game. |
#'    |offense_team_id             |integer |The possession's offense (ESPN team id). |
#'    |chance_number               |integer |1 + the possession's offensive rebounds before this play. |
#'    |is_second_chance_possession |logical |The possession has an offensive rebound. |
#'    |is_second_chance_play       |logical |The play is after the possession's first offensive rebound (`chance_number >= 2`). |
#'    |sc_play_pts                 |integer |The offense's points on a counted second-chance make (2, 3 or 1), else 0. |
#'
#' @seealso [wnba_team_second_chance_box()] and [wnba_player_second_chance_box()]
#'   for the counts per team and player, [wnba_team_second_chance_season()] and
#'   [wnba_player_second_chance_season()] for season totals.
#' @export
#' @examplesIf interactive()
#' # Downloads a season of play-by-play.
#' pbp <- load_wnba_pbp(2024)
#' flags <- wnba_second_chance_plays(pbp[pbp$game_id == 401620350, ])
#' head(flags[flags$is_second_chance_play %in% TRUE, c("text", "sc_play_pts")])
wnba_second_chance_plays <- function(pbp) {
  .bb_sc_plays(pbp)
}

#' @rdname wnba_second_chance_plays
#' @export
#' @examplesIf interactive()
#' pbp <- load_wbb_pbp(2025)
#' wbb_second_chance_plays(pbp[pbp$game_id == 401724564, ])
wbb_second_chance_plays <- function(pbp) {
  .bb_sc_plays(pbp)
}

#' **Second-chance stats per team and game**
#'
#' @description
#' Second-chance possessions, field goals, free throws, points and assists per
#' team and game, for one or many games (a game in progress too), with the
#' opponent's beside them. `sc_pts` is the game story's second-chance points.
#' Join it to [load_wnba_team_box()] or [load_wbb_team_box()] on `game_id` and
#' `team_id`. The rows match sportsdataverse-py's `team_second_chance_box()`
#' column for column.
#'
#' @inheritSection wnba_second_chance_plays Definitions
#' @param pbp The plays of one or many games; see [wnba_second_chance_plays()]
#'   (`athlete_id_2`, read where present, keeps an assist whose passer is
#'   unnamed out of `sc_ast`).
#'
#' @return A tibble, two rows (home first) per game with a play that names an
#'   offense, in `game_id` order; zero rows with these columns otherwise.
#'   Counts are integers, rates `NA` without a denominator.
#'
#'    |col_name            |type    |description |
#'    |:-------------------|:-------|:-----------|
#'    |game_id             |integer |ESPN game id. |
#'    |team_id             |integer |ESPN team id. |
#'    |opp_team_id         |integer |The opponent's ESPN team id. |
#'    |sc_poss             |integer |Possessions with an offensive rebound. |
#'    |sc_fga              |integer |Second-chance field-goal attempts (a missed end-of-period heave left out). |
#'    |sc_fgm              |integer |Second-chance field goals made. |
#'    |sc_fg3a             |integer |Second-chance three-point attempts. |
#'    |sc_fg3m             |integer |Second-chance threes made. |
#'    |sc_fta              |integer |Second-chance free-throw attempts (technical free throws included). |
#'    |sc_ftm              |integer |Second-chance free throws made. |
#'    |sc_fg_pts           |integer |`2 * sc_fgm + sc_fg3m`. |
#'    |sc_ft_pts           |integer |`sc_ftm`. |
#'    |sc_pts              |integer |Second-chance points from the running score (the game story's second-chance points). |
#'    |sc_ast              |integer |Assisted second-chance field goals. |
#'    |sc_pts_unattributed |integer |`sc_pts - sc_fg_pts - sc_ft_pts`: 0 unless the feed's score and its plays disagree. |
#'    |sc_fg_pct           |double  |`sc_fgm / sc_fga`. |
#'    |sc_fg3_pct          |double  |`sc_fg3m / sc_fg3a`. |
#'    |sc_ft_pct           |double  |`sc_ftm / sc_fta`. |
#'    |sc_ppp              |double  |`sc_pts / sc_poss`. |
#'    |opp_sc_poss         |integer |The opponent's `sc_poss`. |
#'    |opp_sc_fga          |integer |The opponent's `sc_fga`. |
#'    |opp_sc_fgm          |integer |The opponent's `sc_fgm`. |
#'    |opp_sc_fg3a         |integer |The opponent's `sc_fg3a`. |
#'    |opp_sc_fg3m         |integer |The opponent's `sc_fg3m`. |
#'    |opp_sc_fta          |integer |The opponent's `sc_fta`. |
#'    |opp_sc_ftm          |integer |The opponent's `sc_ftm`. |
#'    |opp_sc_fg_pts       |integer |The opponent's `sc_fg_pts`. |
#'    |opp_sc_ft_pts       |integer |The opponent's `sc_ft_pts`. |
#'    |opp_sc_pts          |integer |The opponent's `sc_pts`: second-chance points allowed. |
#'    |opp_sc_ast          |integer |The opponent's `sc_ast`. |
#'    |opp_sc_fg_pct       |double  |The opponent's `sc_fg_pct`. |
#'    |opp_sc_ppp          |double  |The opponent's `sc_ppp`. |
#'
#' @seealso [wnba_second_chance_plays()] for the play flags,
#'   [wnba_team_second_chance_season()] for season totals.
#' @export
#' @examplesIf interactive()
#' # Downloads a season of play-by-play and team box scores.
#' sc <- wnba_team_second_chance_box(load_wnba_pbp(2024))
#' tb <- load_wnba_team_box(2024)
#' merge(tb[, c("game_id", "team_id", "team_score")], sc, by = c("game_id", "team_id"))
wnba_team_second_chance_box <- function(pbp) {
  .bb_sc_team_box(pbp)
}

#' @rdname wnba_team_second_chance_box
#' @export
#' @examplesIf interactive()
#' # second-chance points allowed
#' sc <- wbb_team_second_chance_box(load_wbb_pbp(2025))
#' head(sc[, c("game_id", "team_id", "sc_pts", "opp_sc_pts")])
wbb_team_second_chance_box <- function(pbp) {
  .bb_sc_team_box(pbp)
}

#' **Second-chance stats per player and game**
#'
#' @description
#' Second-chance field goals, free throws and points per shooter, and assists
#' per passer, per game. The players' counts add up to
#' [wnba_team_second_chance_box()]'s wherever the plays name a shooter and a
#' passer of the offense. Join it to [load_wnba_player_box()] or
#' [load_wbb_player_box()] on `game_id`, `athlete_id` and `team_id`. The rows
#' match sportsdataverse-py's `player_second_chance_box()` column for column.
#'
#' @inheritSection wnba_second_chance_plays Definitions
#' @param pbp The plays of one or many games, with `athlete_id_1` (the shooter)
#'   and `athlete_id_2` (the passer); see [wnba_second_chance_plays()].
#' @param player_box `NULL` (the default), or the games' player box scores as
#'   returned by [load_wnba_player_box()] or [load_wbb_player_box()] (needs
#'   `game_id`, `team_id` and `athlete_id`). With rows, every boxed player of a
#'   counted game gets a row (zeros without a second-chance play) and a play
#'   crediting a player to the other team is left out (a box with zero rows
#'   gives zero rows); without one, every player on a counted play gets a row.
#'
#' @return A tibble, one row per game, player and team, sorted by `game_id`,
#'   `team_id` and `athlete_id`; zero rows with these columns when there is none.
#'
#'    |col_name   |type    |description |
#'    |:----------|:-------|:-----------|
#'    |game_id    |integer |ESPN game id. |
#'    |athlete_id |integer |ESPN athlete id. |
#'    |team_id    |integer |ESPN team id of the player's team. |
#'    |sc_fga     |integer |Second-chance field-goal attempts the player took. |
#'    |sc_fgm     |integer |Second-chance field goals the player made. |
#'    |sc_fg3a    |integer |Second-chance three-point attempts the player took. |
#'    |sc_fg3m    |integer |Second-chance threes the player made. |
#'    |sc_fta     |integer |Second-chance free-throw attempts the player took. |
#'    |sc_ftm     |integer |Second-chance free throws the player made. |
#'    |sc_fg_pts  |integer |`2 * sc_fgm + sc_fg3m`. |
#'    |sc_ft_pts  |integer |`sc_ftm`. |
#'    |sc_pts     |integer |`sc_fg_pts + sc_ft_pts`. |
#'    |sc_ast     |integer |Assists on second-chance field goals, credited to the passer. |
#'    |sc_fg_pct  |double  |`sc_fgm / sc_fga` (`NA` without an attempt). |
#'
#' @seealso [wnba_player_second_chance_season()] for season totals.
#' @export
#' @examplesIf interactive()
#' # Downloads a season of play-by-play and player box scores.
#' gid <- 401620350
#' pbp <- load_wnba_pbp(2024)
#' pb <- load_wnba_player_box(2024)
#' sc <- wnba_player_second_chance_box(pbp[pbp$game_id == gid, ], pb[pb$game_id == gid, ])
#' sc[order(-sc$sc_pts), ]
wnba_player_second_chance_box <- function(pbp, player_box = NULL) {
  .bb_sc_player_box(pbp, player_box)
}

#' @rdname wnba_player_second_chance_box
#' @export
#' @examplesIf interactive()
#' gid <- 401724564
#' pbp <- load_wbb_pbp(2025)
#' wbb_player_second_chance_box(pbp[pbp$game_id == gid, ])
wbb_player_second_chance_box <- function(pbp, player_box = NULL) {
  .bb_sc_player_box(pbp, player_box)
}

#' **Second-chance season totals per team**
#'
#' @description
#' Sums [wnba_team_second_chance_box()]'s rows per team, season and season
#' type; the rates are recomputed from the sums, never averaged. The rows match
#' sportsdataverse-py's `team_second_chance_season()` column for column.
#'
#' @param team_box The rows of [wnba_team_second_chance_box()] or
#'   [wbb_team_second_chance_box()] with `season` and `season_type` (ESPN's: 2
#'   regular season, 3 postseason; any other kept as its own rows; a fraction
#'   stops) joined on, and `points` (the team's points, e.g. the team box's `team_score`) when
#'   `sc_pts_share` is wanted. A count that is `NA` adds nothing to its sum.
#'
#' @return A tibble, one row per `season`, `season_type` and `team_id`, in that
#'   order; zero rows with these columns when there is none.
#'
#'    |col_name            |type    |description |
#'    |:-------------------|:-------|:-----------|
#'    |season              |integer |Season. |
#'    |season_type         |integer |ESPN season type (2 regular season, 3 postseason). |
#'    |team_id             |integer |ESPN team id. |
#'    |games               |integer |Games counted. |
#'    |sc_poss             |integer |The season's sum of the team box's `sc_poss`. |
#'    |sc_fga              |integer |The season's sum of `sc_fga`. |
#'    |sc_fgm              |integer |The season's sum of `sc_fgm`. |
#'    |sc_fg3a             |integer |The season's sum of `sc_fg3a`. |
#'    |sc_fg3m             |integer |The season's sum of `sc_fg3m`. |
#'    |sc_fta              |integer |The season's sum of `sc_fta`. |
#'    |sc_ftm              |integer |The season's sum of `sc_ftm`. |
#'    |sc_fg_pts           |integer |The season's sum of `sc_fg_pts`. |
#'    |sc_ft_pts           |integer |The season's sum of `sc_ft_pts`. |
#'    |sc_pts              |integer |The season's sum of `sc_pts`. |
#'    |sc_ast              |integer |The season's sum of `sc_ast`. |
#'    |sc_pts_unattributed |integer |The season's sum of `sc_pts_unattributed`. |
#'    |sc_fg_pct           |double  |`sc_fgm / sc_fga` over the season. |
#'    |sc_fg3_pct          |double  |`sc_fg3m / sc_fg3a` over the season. |
#'    |sc_ft_pct           |double  |`sc_ftm / sc_fta` over the season. |
#'    |sc_ppp              |double  |`sc_pts / sc_poss` over the season. |
#'    |opp_sc_poss         |integer |The season's sum of `opp_sc_poss`. |
#'    |opp_sc_fga          |integer |The season's sum of `opp_sc_fga`. |
#'    |opp_sc_fgm          |integer |The season's sum of `opp_sc_fgm`. |
#'    |opp_sc_fg3a         |integer |The season's sum of `opp_sc_fg3a`. |
#'    |opp_sc_fg3m         |integer |The season's sum of `opp_sc_fg3m`. |
#'    |opp_sc_fta          |integer |The season's sum of `opp_sc_fta`. |
#'    |opp_sc_ftm          |integer |The season's sum of `opp_sc_ftm`. |
#'    |opp_sc_fg_pts       |integer |The season's sum of `opp_sc_fg_pts`. |
#'    |opp_sc_ft_pts       |integer |The season's sum of `opp_sc_ft_pts`. |
#'    |opp_sc_pts          |integer |The season's sum of `opp_sc_pts`. |
#'    |opp_sc_ast          |integer |The season's sum of `opp_sc_ast`. |
#'    |opp_sc_fg_pct       |double  |`opp_sc_fgm / opp_sc_fga` over the season. |
#'    |opp_sc_ppp          |double  |`opp_sc_pts / opp_sc_poss` over the season. |
#'    |sc_pts_per_game     |double  |`sc_pts / games`. |
#'    |sc_pts_share        |double  |`sc_pts / points` (`NA` without a `points` column or when a game lacks it). |
#'
#' @seealso [wnba_player_second_chance_season()] for the players.
#' @export
#' @examplesIf interactive()
#' # Downloads a season of play-by-play and team box scores.
#' tb <- load_wnba_team_box(2024)
#' tb$points <- tb$team_score
#' games <- merge(
#'   wnba_team_second_chance_box(load_wnba_pbp(2024)),
#'   tb[, c("game_id", "team_id", "season", "season_type", "points")],
#'   by = c("game_id", "team_id")
#' )
#' season <- wnba_team_second_chance_season(games)
#' season[order(-season$sc_pts), c("team_id", "sc_pts", "sc_ppp", "sc_pts_share")]
wnba_team_second_chance_season <- function(team_box) {
  .bb_sc_team_season(team_box)
}

#' @rdname wnba_team_second_chance_season
#' @export
wbb_team_second_chance_season <- function(team_box) {
  .bb_sc_team_season(team_box)
}

#' **Second-chance season totals per player**
#'
#' @description
#' Sums [wnba_player_second_chance_box()]'s rows per player, team, season and
#' season type (a player traded within the season gets a row per team). The
#' rows match sportsdataverse-py's `player_second_chance_season()` column for
#' column.
#'
#' @param player_box The rows of [wnba_player_second_chance_box()] or
#'   [wbb_player_second_chance_box()] with `season` and `season_type` joined on
#'   (whole numbers; a fraction stops). A count that is `NA` adds nothing to its sum.
#'
#' @return A tibble, one row per `season`, `season_type`, `athlete_id` and
#'   `team_id`, in that order; zero rows with these columns when there is none.
#'
#'    |col_name        |type    |description |
#'    |:---------------|:-------|:-----------|
#'    |season          |integer |Season. |
#'    |season_type     |integer |ESPN season type (2 regular season, 3 postseason). |
#'    |athlete_id      |integer |ESPN athlete id. |
#'    |team_id         |integer |ESPN team id. |
#'    |games           |integer |Games with a box row. |
#'    |sc_fga          |integer |The season's sum of `sc_fga`. |
#'    |sc_fgm          |integer |The season's sum of `sc_fgm`. |
#'    |sc_fg3a         |integer |The season's sum of `sc_fg3a`. |
#'    |sc_fg3m         |integer |The season's sum of `sc_fg3m`. |
#'    |sc_fta          |integer |The season's sum of `sc_fta`. |
#'    |sc_ftm          |integer |The season's sum of `sc_ftm`. |
#'    |sc_fg_pts       |integer |The season's sum of `sc_fg_pts`. |
#'    |sc_ft_pts       |integer |The season's sum of `sc_ft_pts`. |
#'    |sc_pts          |integer |The season's sum of `sc_pts`. |
#'    |sc_ast          |integer |The season's sum of `sc_ast`. |
#'    |sc_fg_pct       |double  |`sc_fgm / sc_fga` over the season. |
#'    |sc_pts_per_game |double  |`sc_pts / games`. |
#'
#' @seealso [wnba_team_second_chance_season()] for the teams.
#' @export
#' @examplesIf interactive()
#' # Downloads a season of play-by-play and player box scores.
#' pb <- load_wnba_player_box(2024)
#' games <- merge(
#'   wnba_player_second_chance_box(load_wnba_pbp(2024), pb),
#'   unique(pb[, c("game_id", "athlete_id", "team_id", "season", "season_type")]),
#'   by = c("game_id", "athlete_id", "team_id")
#' )
#' season <- wnba_player_second_chance_season(games)
#' head(season[order(-season$sc_pts), ])
wnba_player_second_chance_season <- function(player_box) {
  .bb_sc_player_season(player_box)
}

#' @rdname wnba_player_second_chance_season
#' @export
wbb_player_second_chance_season <- function(player_box) {
  .bb_sc_player_season(player_box)
}

# ---- the count: league-agnostic, the same for WNBA and WBB (hoopR keeps a copy for NBA and MBB) ----

.SC_CLOCKS <- c("start_quarter_seconds_remaining", "start_period_seconds_remaining")
.SC_REQUIRED <- c(
  "away_score", "away_team_id", "game_id", "game_play_number", "home_score",
  "home_team_id", "period_number", "scoring_play", "shooting_play", "team_id",
  "text", "type_text"
)
.SC_COUNTS <- c(
  "sc_fga", "sc_fgm", "sc_fg3a", "sc_fg3m", "sc_fta", "sc_ftm",
  "sc_fg_pts", "sc_ft_pts", "sc_pts", "sc_ast"
)
.SC_PLAY_TYPES <- c(
  possession_number = "integer", offense_team_id = "integer", chance_number = "integer",
  is_second_chance_possession = "logical", is_second_chance_play = "logical",
  sc_play_pts = "integer"
)
.SC_TEAM_COUNTS <- c("sc_poss", .SC_COUNTS, "sc_pts_unattributed")
.SC_OPP_COUNTS <- paste0("opp_", c("sc_poss", .SC_COUNTS))
.SC_TEAM_TYPES <- c(
  stats::setNames(rep("integer", length(.SC_TEAM_COUNTS)), .SC_TEAM_COUNTS),
  sc_fg_pct = "double", sc_fg3_pct = "double", sc_ft_pct = "double", sc_ppp = "double",
  stats::setNames(rep("integer", length(.SC_OPP_COUNTS)), .SC_OPP_COUNTS),
  opp_sc_fg_pct = "double", opp_sc_ppp = "double"
)
.SC_PLAYER_TYPES <- c(stats::setNames(rep("integer", length(.SC_COUNTS)), .SC_COUNTS), sc_fg_pct = "double")
.SC_SCHEMAS <- list(
  team_box = c(game_id = "integer", team_id = "integer", opp_team_id = "integer", .SC_TEAM_TYPES),
  player_box = c(game_id = "integer", athlete_id = "integer", team_id = "integer", .SC_PLAYER_TYPES),
  team_season = c(
    season = "integer", season_type = "integer", team_id = "integer", games = "integer",
    .SC_TEAM_TYPES, sc_pts_per_game = "double", sc_pts_share = "double"
  ),
  player_season = c(
    season = "integer", season_type = "integer", athlete_id = "integer", team_id = "integer",
    games = "integer", .SC_PLAYER_TYPES, sc_pts_per_game = "double"
  )
)

#' Abort when `pbp` lacks a column the count reads (`extra`: more required columns)
#' @keywords internal
#' @noRd
.bb_sc_require <- function(pbp, extra = character()) {
  missing <- sort(setdiff(.SC_REQUIRED, names(pbp)), method = "radix")
  if (!any(.SC_CLOCKS %in% names(pbp))) missing <- c(missing, paste(.SC_CLOCKS, collapse = " or "))
  missing <- c(missing, setdiff(extra, names(pbp)))
  if (length(missing)) {
    cli::cli_abort("{.arg pbp} is missing {length(missing)} column{?s} the second-chance count reads: {.field {missing}}.")
  }
  invisible(pbp)
}

#' A column as double (an `integer64` exactly; a character by its value)
#' @keywords internal
#' @noRd
.bb_sc_dbl <- function(x) {
  if (is.factor(x)) x <- as.character(x)
  if (inherits(x, "integer64")) {
    rlang::check_installed("bit64")
    return(bit64::as.double.integer64(x))
  }
  as.double(x)
}

#' An id column as R integer (a factor by its labels, not its codes)
#' @keywords internal
#' @noRd
.bb_sc_int <- function(x) {
  if (is.factor(x)) x <- as.character(x)
  .gs_int(x)
}

#' A season key column as R integer, stopping on a fraction (sdv-py's `_season_keys` raises rather than
#' truncating 2.5 into season type 2)
#' @keywords internal
#' @noRd
.bb_sc_key_int <- function(x, name) {
  if (is.factor(x)) x <- as.character(x)
  num <- suppressWarnings(.bb_sc_dbl(x))
  # missing, or a blank string: NA; a string that is no number, NaN, infinity or a fraction stops
  given <- !is.na(x)
  if (is.double(x)) given <- given | is.nan(x)
  if (is.character(x)) given <- given & nzchar(trimws(x))
  bad <- given & (is.na(num) | is.infinite(num) | num != trunc(num))
  if (any(bad)) {
    example <- as.character(x[bad][1])
    cli::cli_abort("{.field {name}} must be a whole number; got {.val {example}}.")
  }
  num[!given] <- NA_real_
  as.integer(num)
}

#' `game_play_number` as double, warning when a value is not a number (it
#' sorts first in its game)
#' @keywords internal
#' @noRd
.bb_sc_play_order <- function(x) {
  out <- suppressWarnings(.bb_sc_dbl(x))
  bad <- sum(is.na(out) & !is.na(x))
  if (bad > 0L) {
    cli::cli_warn("{bad} {.field game_play_number} value{?s} {?is/are} not a number and sort{?s/} first in {?its/their} game.")
  }
  out
}

#' A logical column with `NA` as `FALSE`
#' @keywords internal
#' @noRd
.bb_sc_lgl <- function(x) {
  x <- as.logical(x)
  !is.na(x) & x
}

#' Case-insensitive regex match, `NA` text already blank
#' @keywords internal
#' @noRd
.bb_sc_has <- function(x, pattern) grepl(pattern, x, ignore.case = TRUE, perl = TRUE)

#' `.bb_sc_has()` on the elements `at` only (`FALSE` elsewhere)
#' @keywords internal
#' @noRd
.bb_sc_has_at <- function(x, pattern, at) {
  out <- logical(length(x))
  out[at] <- .bb_sc_has(x[at], pattern)
  out
}

#' `.bb_sc_has()` read once per distinct value (play types repeat)
#' @keywords internal
#' @noRd
.bb_sc_has_u <- function(x, pattern) {
  u <- unique(x)
  .bb_sc_has(u, pattern)[match(x, u)]
}

#' The next element within the group (NA at each group's end)
#' @keywords internal
#' @noRd
.bb_sc_lead <- function(x, g) rev(.gs_lag(rev(x), rev(g)))

#' The next non-NA value at or after each element, within the group
#' @keywords internal
#' @noRd
.bb_sc_bfill <- function(x, g) rev(.gs_ffill(rev(x), rev(g)))

#' `num / den` as double, `NA` when the denominator is 0 or `NA`
#' @keywords internal
#' @noRd
.bb_sc_ratio <- function(num, den) {
  out <- as.double(num) / as.double(den)
  out[is.na(den) | den <= 0] <- NA_real_
  out
}

#' Sum of `x` per group `k` (keys as in `keys`), `NA`s adding nothing
#' @keywords internal
#' @noRd
.bb_sc_sum <- function(x, k, keys) {
  s <- rowsum(as.double(x), k, reorder = FALSE, na.rm = TRUE)
  out <- s[match(keys, rownames(s)), 1]
  out[is.na(out)] <- 0
  as.integer(out)
}

#' The tagged plays: every game with a play that names an offense, each read
#' in play order. A list of equal-length vectors (one element per
#' kept play), `row` the play's row in `pbp`; `NULL` when no game has one.
#' @keywords internal
#' @noRd
.bb_sc_tag <- function(pbp) {
  if (!nrow(pbp)) return(NULL)
  gid <- suppressWarnings(.bb_sc_int(pbp$game_id))
  # a play without a game_id belongs to no game (sdv-py drops it with a warning; wehoop leaves it out of the
  # counts, as the game story does)
  rows <- which(!is.na(gid))
  if (length(rows) < nrow(pbp)) {
    cli::cli_warn("second-chance count: left out {nrow(pbp) - length(rows)} play{?s} without a numeric {.field game_id}.")
  }
  n <- length(rows)
  if (!n) return(NULL)
  pbp <- pbp[rows, , drop = FALSE]
  gid <- gid[rows]
  # play order by value (a character number would sort "10" before "2"); NA first, as polars sorts
  o <- order(
    gid, .bb_index_key(pbp[["order_index"]], gid), .bb_sc_play_order(pbp$game_play_number), seq_len(n),
    na.last = FALSE
  )
  col <- function(c) pbp[[c]][o]
  gid <- gid[o]
  g <- match(gid, unique(gid))
  first <- !duplicated(g)

  clocks <- intersect(.SC_CLOCKS, names(pbp))
  clk <- .bb_sc_dbl(col(clocks[[1]]))
  for (c in clocks[-1]) clk <- ifelse(is.na(clk), .bb_sc_dbl(col(c)), clk)
  per <- .bb_sc_dbl(col("period_number"))
  team <- .bb_sc_int(col("team_id"))
  score <- function(c) {
    s <- .gs_ffill(trunc(.bb_sc_dbl(col(c))), g)
    s[is.na(s)] <- 0
    s
  }
  hs <- score("home_score")
  as_ <- score("away_score")
  tt <- as.character(col("type_text"))
  tt[is.na(tt)] <- ""
  txt <- as.character(col("text"))
  txt[is.na(txt)] <- ""

  # event flags, as sportsdataverse-py's nba_game_splits._flags
  shoot <- .bb_sc_lgl(col("shooting_play"))
  ft_type <- .bb_sc_has_u(tt, "free ?throw")
  # a free throw by its play type: some college feeds leave shooting_play false on every free throw
  is_ft <- ft_type
  fga <- shoot & !is_ft
  made <- .bb_sc_lgl(col("scoring_play"))
  # a whole word, Unicode word characters as polars reads \b: a shooter named Heaven takes real attempts
  heave <- "(*UCP)\\bheave\\b"
  heave_miss <- fga & (.bb_sc_has_u(tt, heave) | .bb_sc_has_at(txt, heave, fga)) & !made
  # only a field-goal attempt can be a three, so the text is read on those
  three_text <- .bb_sc_has_at(txt, "three point", fga)
  if ("points_attempted" %in% names(pbp)) {
    pa <- .bb_sc_dbl(col("points_attempted"))
    three <- (!is.na(pa) & pa == 3) | three_text
  } else {
    # older captures: 24 feet or more in the text, or past every league's arc on the legacy coordinates
    xy <- function(c) if (c %in% names(pbp)) .bb_sc_dbl(col(c)) else rep(NA_real_, n)
    x <- xy("x_legacy")
    y <- xy("y_legacy")
    beyond <- abs(x) >= 220 | sqrt(x^2 + y^2) >= 237.5
    beyond <- !is.na(beyond) & beyond
    feet <- logical(n)
    feet[fga] <- grepl("(*UCP)\\b(2[4-9]|[3-9]\\d)-foot", txt[fga], perl = TRUE)
    three <- three_text | ((feet | beyond) & !.bb_sc_has_at(txt, "two point", fga))
  }
  three <- fga & three
  tech <- is_ft & (.bb_sc_has_u(tt, "technical") | .bb_sc_has_at(txt, "technical", is_ft))
  tov <- .bb_sc_has_u(tt, "turnover") | tt == "Traveling"
  reb <- .bb_sc_has_u(tt, "rebound")

  # possessions and offensive rebounds, as nba_game_splits._split_events
  home <- .bb_sc_int(col("home_team_id")[first])
  away <- .bb_sc_int(col("away_team_id")[first])
  if (anyNA(home) || anyNA(away)) {
    bad <- gid[first][is.na(home) | is.na(away)]
    cli::cli_abort("{.field home_team_id} or {.field away_team_id} is missing on the first play of game{?s} {bad}.")
  }
  off <- (fga | (is_ft & !tech) | tov | reb) & !is.na(team) & (team == home[g] | team == away[g])
  kind <- ifelse(fga, "fga", ifelse(tech, "tech", ifelse(is_ft, "ft", NA_character_)))
  prev_shot <- .gs_lag(.gs_ffill(kind, g), g)
  next_shot <- .bb_sc_lead(.bb_sc_bfill(kind, g), g)
  next_clk <- .bb_sc_lead(.bb_sc_bfill(ifelse(is.na(kind), NA_real_, clk), g), g)

  ev <- which(off)
  eg <- g[ev]
  et <- team[ev]
  ep <- per[ev]
  lt <- .gs_lag(et, eg)
  lp <- .gs_lag(ep, eg)
  new <- is.na(lt) | et != lt | is.na(ep) | is.na(lp) | ep != lp
  pv <- prev_shot[ev]
  ck <- clk[ev]
  dead_ball <- !is.na(pv) & pv == "ft" & next_shot[ev] %in% c("ft", "tech") &
    !is.na(next_clk[ev]) & !is.na(ck) & next_clk[ev] == ck
  oreb_ev <- reb[ev] & !new & !is.na(ck) & ck > 0 & (is.na(pv) | pv != "tech") & !dead_ball
  poss <- rep(NA_integer_, length(g))
  poss[ev] <- stats::ave(as.integer(new), eg, FUN = cumsum)
  # a play belongs to the last possession of its own period: one before its period's first play that
  # names an offense belongs to none
  # (the last such play's period as it is, NA included, as sdv-py's join_asof)
  last_ev <- rep(NA_integer_, length(g))
  last_ev[ev] <- ev
  last_ev <- .gs_ffill(last_ev, g)
  poss <- poss[last_ev]
  poss_per <- per[last_ev]
  # (a play that names the offense is its own possession's, whatever its period)
  poss[!off & (is.na(poss_per) | is.na(per) | poss_per != per)] <- NA_integer_
  is_new <- logical(length(g))
  is_new[ev] <- new
  oreb <- logical(length(g))
  oreb[ev] <- oreb_ev

  # each side's running score with the stretches the feed wrote with the sides swapped put back
  kept <- .bb_sc_unswapped(
    hs, as_, made, team, .bb_sc_int(col("home_team_id")), .bb_sc_int(col("away_team_id")), g
  )
  hs <- kept$hs
  as_ <- kept$as

  # only games with a play that names an offense
  keep <- g %in% eg
  idx <- which(keep)
  g <- g[idx]
  poss <- poss[idx]
  team <- team[idx]
  is_new <- is_new[idx]
  oreb <- oreb[idx]
  hs <- hs[idx]
  as_ <- as_[idx]
  m <- length(idx)
  if (!m) return(NULL)

  # second-chance tags, as nba_second_chance._window
  offense <- ifelse(is_new, team, NA_integer_)
  offense <- .gs_ffill(offense, g)
  offense[is.na(poss)] <- NA_integer_
  run <- cumsum(c(TRUE, g[-1L] != g[-m] | xor(is.na(poss[-1L]), is.na(poss[-m])) |
    (!is.na(poss[-1L]) & !is.na(poss[-m]) & poss[-1L] != poss[-m])))
  oi <- as.integer(oreb)
  cs <- cumsum(oi)
  start <- !duplicated(run)
  before <- (cs - oi)[start][run]
  chance <- 1L + cs - before - oi
  chance[is.na(poss)] <- NA_integer_
  scp <- (rowsum(oi, run, reorder = FALSE)[, 1] > 0)[run]
  scp[is.na(poss)] <- NA
  # the rise of the offense's kept score, as sdv-py's _dh / _da (nba_game_splits._unswapped, _score_rise)
  own_rise <- ifelse(!is.na(offense) & offense == home[g], .bb_sc_score_rise(hs, g), .bb_sc_score_rise(as_, g))
  win <- chance >= 2L
  shot <- (fga & !heave_miss)[idx]
  made <- made[idx]
  three <- three[idx]
  ftc <- ft_type[idx]
  cnt <- !is.na(win) & win & !is.na(team) & !is.na(offense) & team == offense
  pts <- ifelse(cnt & made & shot, 2L + as.integer(three), ifelse(cnt & made & ftc, 1L, 0L))
  assisted <- .bb_sc_has_at(txt[idx], "assist", fga[idx] & made)
  a1 <- if ("athlete_id_1" %in% names(pbp)) .bb_sc_int(col("athlete_id_1")[idx]) else rep(NA_integer_, m)
  a2 <- if ("athlete_id_2" %in% names(pbp)) .bb_sc_int(col("athlete_id_2")[idx]) else rep(NA_integer_, m)
  if ("athlete_id_2" %in% names(pbp)) assisted <- assisted & !is.na(a2)
  list(
    row = rows[o[idx]], game_id = gid[idx], g = g, home = home[g], away = away[g],
    poss = poss, offense = offense, chance = as.integer(chance), scp = scp, win = win,
    is_new = is_new, team = team, cnt = cnt, shot = shot, made = made, three = three,
    ftc = ftc, assisted = assisted, own_rise = own_rise, pts = as.integer(pts),
    athlete_id_1 = a1, athlete_id_2 = a2
  )
}

#' Each side's running score with every stretch the feed wrote with the sides swapped put back, per game
#' (sdv-py's `nba_game_splits._unswapped`): a row whose two scores are the previous row's exchanged, 4 or
#' more apart, is a switch; the last stretch is right, and a stretch with an odd number of switches after it
#' is swapped back only when more of its scoring plays raise the other team's column than the scorer's
#' @keywords internal
#' @noRd
.bb_sc_unswapped <- function(hs, as_, made, team, home, away, g) {
  if (!length(g)) return(list(hs = hs, as = as_))
  ph <- .gs_lag(hs, g)
  pa <- .gs_lag(as_, g)
  sw <- as.integer(!is.na(ph) & hs == pa & as_ == ph & abs(hs - as_) >= 4)
  # the switches after each row, within its game (constant on a stretch)
  after <- rev(.bb_sc_group_cumsum(rev(sw), rev(g))) - sw
  up_h <- !is.na(ph) & hs > ph
  up_a <- !is.na(pa) & as_ > pa
  same <- function(a, b) !is.na(a) & !is.na(b) & a == b
  by_home <- made & same(team, home)
  by_away <- made & same(team, away)
  wrong <- (by_home & up_a & !up_h) | (by_away & up_h & !up_a)
  right <- (by_home & up_h & !up_a) | (by_away & up_a & !up_h)
  # a stretch is one block of rows (after never rises within a game)
  n <- length(g)
  k <- cumsum(c(TRUE, g[-1L] != g[-n] | after[-1L] != after[-n]))
  flip <- after %% 2L == 1L &
    rowsum(as.integer(wrong), k, reorder = FALSE)[k, 1L] > rowsum(as.integer(right), k, reorder = FALSE)[k, 1L]
  list(hs = ifelse(flip, as_, hs), as = ifelse(flip, hs, as_))
}

#' A side's points on each play, per game (sdv-py's `nba_game_splits._score_rise`): the rise of the score
#' it keeps (its highest so far, capped at the highest on a later row, then never falling), so a stale dip
#' it recovers from adds nothing and a score it never gets back to is taken off where it was scored
#' @keywords internal
#' @noRd
.bb_sc_score_rise <- function(s, g) {
  if (!length(s)) return(s)
  later <- .bb_sc_lead(rev(.bb_sc_group_cummax(rev(s), rev(g))), g)
  later <- ifelse(is.na(later), s, later)
  level <- pmin(.bb_sc_group_cummax(s, g), later)
  level <- -rev(.bb_sc_group_cummax(rev(-level), rev(g)))
  prev <- .gs_lag(level, g)
  level - ifelse(is.na(prev), 0, prev)
}

#' A running sum within each game (`g`, contiguous)
#' @keywords internal
#' @noRd
.bb_sc_group_cumsum <- function(x, g) {
  n <- length(x)
  if (!n) return(integer())
  cs <- cumsum(x)
  start <- c(TRUE, g[-1L] != g[-n])
  cs - (cs - x)[start][cumsum(start)]
}

#' A running maximum within each game (`g`, contiguous): each game is lifted above
#' every earlier one, one running max is taken and the lift taken off
#' @keywords internal
#' @noRd
.bb_sc_group_cummax <- function(x, g) {
  n <- length(x)
  if (!n) return(x)
  run <- cumsum(c(TRUE, g[-1L] != g[-n]))
  lift <- (max(x) - min(x) + 1) * (run - 1)
  cummax(x + lift) - lift
}

#' Select a frame's schema columns in order, cast, as a tibble
#' @keywords internal
#' @noRd
.bb_sc_frame <- function(df, schema) {
  cast <- list(integer = as.integer, double = as.double, logical = as.logical)
  cols <- lapply(names(schema), function(c) cast[[schema[[c]]]](df[[c]]))
  names(cols) <- names(schema)
  tibble::as_tibble(cols)
}

#' The plays with their second-chance tags (`wnba_second_chance_plays()`)
#' @keywords internal
#' @noRd
.bb_sc_plays <- function(pbp) {
  pbp <- as.data.frame(pbp)
  .bb_sc_require(pbp)
  t <- .bb_sc_tag(pbp)
  out <- pbp[, setdiff(names(pbp), names(.SC_PLAY_TYPES)), drop = FALSE]
  n <- nrow(out)
  add <- list(
    possession_number = rep(NA_integer_, n), offense_team_id = rep(NA_integer_, n),
    chance_number = rep(NA_integer_, n), is_second_chance_possession = rep(NA, n),
    is_second_chance_play = rep(NA, n), sc_play_pts = integer(n)
  )
  if (!is.null(t)) {
    add$possession_number[t$row] <- t$poss
    add$offense_team_id[t$row] <- t$offense
    add$chance_number[t$row] <- t$chance
    add$is_second_chance_possession[t$row] <- t$scp
    add$is_second_chance_play[t$row] <- t$win
    add$sc_play_pts[t$row] <- t$pts
  }
  for (c in names(add)) out[[c]] <- add[[c]]
  rownames(out) <- NULL
  tibble::as_tibble(out)
}

#' Both sides' team rows of every tagged game (`wnba_team_second_chance_box()`)
#' @keywords internal
#' @noRd
.bb_sc_team_box <- function(pbp) {
  pbp <- as.data.frame(pbp)
  .bb_sc_require(pbp)
  t <- .bb_sc_tag(pbp)
  schema <- .SC_SCHEMAS$team_box
  if (is.null(t)) return(.bb_sc_frame(list(), schema))
  first <- !duplicated(t$g)
  game <- t$game_id[first]
  home <- t$home[first]
  away <- t$away[first]
  own <- data.frame(
    game_id = rep(game, each = 2L),
    team_id = as.vector(rbind(home, away)),
    opp_team_id = as.vector(rbind(away, home))
  )
  key <- function(gi, team) paste(gi, team)
  keys <- key(rep(unique(t$g), each = 2L), own$team_id)
  # a possession's first play is its start, carrying the possession's offense and flag
  k_new <- key(t$g[t$is_new], t$offense[t$is_new])
  own$sc_poss <- .bb_sc_sum(t$scp[t$is_new], k_new, keys)
  cnt <- t$cnt
  k_cnt <- key(t$g[cnt], t$offense[cnt])
  shot <- t$shot[cnt]
  made <- t$made[cnt]
  three <- t$three[cnt]
  ftc <- t$ftc[cnt]
  own$sc_fga <- .bb_sc_sum(shot, k_cnt, keys)
  own$sc_fgm <- .bb_sc_sum(shot & made, k_cnt, keys)
  own$sc_fg3a <- .bb_sc_sum(shot & three, k_cnt, keys)
  own$sc_fg3m <- .bb_sc_sum(shot & three & made, k_cnt, keys)
  own$sc_fta <- .bb_sc_sum(ftc, k_cnt, keys)
  own$sc_ftm <- .bb_sc_sum(ftc & made, k_cnt, keys)
  own$sc_fg_pts <- 2L * own$sc_fgm + own$sc_fg3m
  own$sc_ft_pts <- own$sc_ftm
  win <- !is.na(t$win) & t$win
  own$sc_pts <- .bb_sc_sum(t$own_rise[win], key(t$g[win], t$offense[win]), keys)
  own$sc_ast <- .bb_sc_sum(t$assisted[cnt], k_cnt, keys)
  own$sc_pts_unattributed <- own$sc_pts - own$sc_fg_pts - own$sc_ft_pts
  own$sc_fg_pct <- .bb_sc_ratio(own$sc_fgm, own$sc_fga)
  own$sc_ppp <- .bb_sc_ratio(own$sc_pts, own$sc_poss)
  own$sc_fg3_pct <- .bb_sc_ratio(own$sc_fg3m, own$sc_fg3a)
  own$sc_ft_pct <- .bb_sc_ratio(own$sc_ftm, own$sc_fta)
  opp <- match(key(rep(unique(t$g), each = 2L), own$opp_team_id), keys)
  for (c in c("sc_poss", .SC_COUNTS)) own[[paste0("opp_", c)]] <- own[[c]][opp]
  own$opp_sc_fg_pct <- .bb_sc_ratio(own$opp_sc_fgm, own$opp_sc_fga)
  own$opp_sc_ppp <- .bb_sc_ratio(own$opp_sc_pts, own$opp_sc_poss)
  .bb_sc_frame(own, schema)
}

#' Each player's row of every tagged game (`wnba_player_second_chance_box()`)
#' @keywords internal
#' @noRd
.bb_sc_player_box <- function(pbp, player_box = NULL) {
  pbp <- as.data.frame(pbp)
  .bb_sc_require(pbp, c("athlete_id_1", "athlete_id_2"))
  ids <- c("game_id", "team_id", "athlete_id")
  if (!is.null(player_box)) {
    player_box <- as.data.frame(player_box)
    absent <- setdiff(ids, names(player_box))
    if (length(absent)) {
      cli::cli_abort("{.arg player_box} is missing {length(absent)} column{?s}: {.field {absent}}.")
    }
  }
  t <- .bb_sc_tag(pbp)
  schema <- .SC_SCHEMAS$player_box
  counted <- data.frame(game_id = integer(), team_id = integer(), athlete_id = integer())
  if (!is.null(t)) {
    cnt <- t$cnt
    sh <- cnt & !is.na(t$athlete_id_1)
    as_ <- cnt & t$assisted
    counted <- unique(data.frame(
      game_id = c(t$game_id[sh], t$game_id[as_]),
      team_id = c(t$offense[sh], t$offense[as_]),
      athlete_id = c(t$athlete_id_1[sh], t$athlete_id_2[as_])
    ))
  }
  # a supplied box with no rows is an empty roster, not a missing box
  if (!is.null(player_box)) {
    boxed <- unique(data.frame(
      game_id = .bb_sc_int(player_box$game_id),
      team_id = .bb_sc_int(player_box$team_id),
      athlete_id = .bb_sc_int(player_box$athlete_id)
    ))
    games <- if (is.null(t)) integer() else unique(t$game_id)
    counted <- boxed[!is.na(boxed$game_id) & boxed$game_id %in% games, , drop = FALSE]
  }
  key <- function(gid, team, athlete) paste(gid, team, athlete)
  keys <- key(counted$game_id, counted$team_id, counted$athlete_id)
  # a box row with an NA id matches no play
  keys[is.na(counted$game_id) | is.na(counted$team_id) | is.na(counted$athlete_id)] <- NA_character_
  if (!is.null(t) && nrow(counted)) {
    k_sh <- key(t$game_id[sh], t$offense[sh], t$athlete_id_1[sh])
    shot <- t$shot[sh]
    made <- t$made[sh]
    three <- t$three[sh]
    ftc <- t$ftc[sh]
    counted$sc_fga <- .bb_sc_sum(shot, k_sh, keys)
    counted$sc_fgm <- .bb_sc_sum(shot & made, k_sh, keys)
    counted$sc_fg3a <- .bb_sc_sum(shot & three, k_sh, keys)
    counted$sc_fg3m <- .bb_sc_sum(shot & three & made, k_sh, keys)
    counted$sc_fta <- .bb_sc_sum(ftc, k_sh, keys)
    counted$sc_ftm <- .bb_sc_sum(ftc & made, k_sh, keys)
    counted$sc_ast <- .bb_sc_sum(rep(1L, sum(as_)), key(t$game_id[as_], t$offense[as_], t$athlete_id_2[as_]), keys)
  } else {
    for (c in c("sc_fga", "sc_fgm", "sc_fg3a", "sc_fg3m", "sc_fta", "sc_ftm", "sc_ast")) {
      counted[[c]] <- integer(nrow(counted))
    }
  }
  counted$sc_fg_pts <- 2L * counted$sc_fgm + counted$sc_fg3m
  counted$sc_ft_pts <- counted$sc_ftm
  counted$sc_pts <- counted$sc_fg_pts + counted$sc_ft_pts
  counted$sc_fg_pct <- .bb_sc_ratio(counted$sc_fgm, counted$sc_fga)
  counted <- counted[order(counted$game_id, counted$team_id, counted$athlete_id, na.last = FALSE), , drop = FALSE]
  .bb_sc_frame(counted, schema)
}

#' Group keys of `df`'s `by` columns (NA its own value) and the groups in
#' sorted order (NA first, as polars sorts)
#' @keywords internal
#' @noRd
.bb_sc_groups <- function(df, by) {
  k <- do.call(paste, c(lapply(by, function(c) df[[c]]), sep = "\r"))
  first <- which(!duplicated(k))
  ord <- do.call(order, c(lapply(by, function(c) df[[c]][first]), na.last = FALSE))
  list(key = k, first = first[ord], keys = k[first][ord])
}

#' Distinct values of `x` per group of `gr` (`.bb_sc_groups()`), NA one value
#' as polars' `n_unique()` counts it
#' @keywords internal
#' @noRd
.bb_sc_n_unique <- function(x, gr) {
  if (is.factor(x)) x <- as.character(x)
  parts <- split(x, factor(gr$key, levels = gr$keys))
  unname(vapply(parts, function(v) length(unique(v)), integer(1)))
}

#' Abort when `df` lacks a column the season sum reads
#' @keywords internal
#' @noRd
.bb_sc_season_require <- function(df, arg, cols) {
  absent <- setdiff(cols, names(df))
  if (length(absent)) {
    cli::cli_abort("{.arg {arg}} is missing {length(absent)} column{?s}: {.field {absent}}.")
  }
}

#' Team season totals (`wnba_team_second_chance_season()`)
#' @keywords internal
#' @noRd
.bb_sc_team_season <- function(team_box) {
  df <- as.data.frame(team_box)
  counts <- c(.SC_TEAM_COUNTS, .SC_OPP_COUNTS)
  .bb_sc_season_require(df, "team_box", c("season", "season_type", "team_id", "game_id", counts))
  df$season <- .bb_sc_key_int(df$season, "season")
  df$season_type <- .bb_sc_key_int(df$season_type, "season_type")
  df$team_id <- .bb_sc_int(df$team_id)
  gr <- .bb_sc_groups(df, c("season", "season_type", "team_id"))
  out <- df[gr$first, c("season", "season_type", "team_id"), drop = FALSE]
  out$games <- .bb_sc_n_unique(df$game_id, gr)
  for (c in counts) out[[c]] <- .bb_sc_sum(.bb_sc_dbl(df[[c]]), gr$key, gr$keys)
  points <- if ("points" %in% names(df)) .bb_sc_dbl(df$points) else rep(NA_real_, nrow(df))
  # a game without its points leaves the share NA rather than over the games that have them
  has_na <- rowsum(as.integer(is.na(points)), gr$key, reorder = FALSE)[gr$keys, 1] > 0
  total <- .bb_sc_sum(points, gr$key, gr$keys)
  total[has_na] <- NA_integer_
  out$sc_fg_pct <- .bb_sc_ratio(out$sc_fgm, out$sc_fga)
  out$sc_ppp <- .bb_sc_ratio(out$sc_pts, out$sc_poss)
  out$sc_fg3_pct <- .bb_sc_ratio(out$sc_fg3m, out$sc_fg3a)
  out$sc_ft_pct <- .bb_sc_ratio(out$sc_ftm, out$sc_fta)
  out$opp_sc_fg_pct <- .bb_sc_ratio(out$opp_sc_fgm, out$opp_sc_fga)
  out$opp_sc_ppp <- .bb_sc_ratio(out$opp_sc_pts, out$opp_sc_poss)
  out$sc_pts_per_game <- .bb_sc_ratio(out$sc_pts, out$games)
  out$sc_pts_share <- .bb_sc_ratio(out$sc_pts, total)
  .bb_sc_frame(out, .SC_SCHEMAS$team_season)
}

#' Player season totals (`wnba_player_second_chance_season()`)
#' @keywords internal
#' @noRd
.bb_sc_player_season <- function(player_box) {
  df <- as.data.frame(player_box)
  .bb_sc_season_require(
    df, "player_box", c("season", "season_type", "athlete_id", "team_id", "game_id", .SC_COUNTS)
  )
  for (c in c("season", "season_type")) df[[c]] <- .bb_sc_key_int(df[[c]], c)
  for (c in c("athlete_id", "team_id")) df[[c]] <- .bb_sc_int(df[[c]])
  gr <- .bb_sc_groups(df, c("season", "season_type", "athlete_id", "team_id"))
  out <- df[gr$first, c("season", "season_type", "athlete_id", "team_id"), drop = FALSE]
  out$games <- .bb_sc_n_unique(df$game_id, gr)
  for (c in .SC_COUNTS) out[[c]] <- .bb_sc_sum(.bb_sc_dbl(df[[c]]), gr$key, gr$keys)
  out$sc_fg_pct <- .bb_sc_ratio(out$sc_fgm, out$sc_fga)
  out$sc_pts_per_game <- .bb_sc_ratio(out$sc_pts, out$games)
  .bb_sc_frame(out, .SC_SCHEMAS$player_season)
}
