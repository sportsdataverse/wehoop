# espn_wnba_athletes.R
# Public WNBA shims for ESPN athlete endpoints.
# These are thin wrappers over the internal helpers in
# espn_basketball_athlete_helpers.R.

# ---------------------------------------------------------------------------
# espn_wnba_player_info
# ---------------------------------------------------------------------------

#' **Get ESPN WNBA Athlete Info**
#' @name espn_wnba_player_info
NULL
#' @title
#' **Get ESPN WNBA Athlete Info**
#' @rdname espn_wnba_player_info
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param ... Additional arguments; currently unused but retained for
#'   forward compatibility. Proxy configuration should use
#'   `options(wehoop.proxy = ...)` -- see `?wehoop` for details.
#' @return A named list of data frames: `Bio`, `Team`, `Position`,
#'   `Status`, `College`, `Draft`.
#'
#'    **Bio**
#'
#'    Columns as documented in the shared [espn_basketball_player_info_bio_schema] table.
#'
#'    **Team**
#'
#'    |col_name     |types     |description                      |
#'    |:------------|:---------|:--------------------------------|
#'    |id           |character |Unique play identification number |
#'    |abbreviation |character |Short abbreviation.              |
#'    |display_name |character |Display name.                    |
#'
#'    **Position**
#'
#'    |col_name     |types     |description                      |
#'    |:------------|:---------|:--------------------------------|
#'    |id           |character |Unique play identification number |
#'    |name         |character |Display name.                    |
#'    |abbreviation |character |Short abbreviation.              |
#'
#'    **Status**
#'
#'    |col_name |types     |description                      |
#'    |:--------|:---------|:--------------------------------|
#'    |id       |character |Unique play identification number |
#'    |name     |character |Display name.                    |
#'    |type     |character |Record type / category.          |
#'
#'    **College**
#'
#'    |col_name |types     |description                      |
#'    |:--------|:---------|:--------------------------------|
#'    |id       |character |Unique play identification number |
#'    |name     |character |Display name.                    |
#'    |mascot   |character |Team mascot.                     |
#'
#'    **Draft**
#'
#'    |col_name  |types     |description                 |
#'    |:---------|:---------|:---------------------------|
#'    |year      |character |4-digit year.               |
#'    |round     |character |Tournament / playoff round. |
#'    |selection |character |Selection.                  |
#'
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble select any_of
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN WNBA Functions
#' @seealso [family_espn_wnba] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_wnba_player_info(athlete_id = "3149391")
#' }
espn_wnba_player_info <- function(athlete_id, ...) {
  .espn_basketball_athlete_info(
    league     = "wnba",
    athlete_id = athlete_id,
    ...
  )
}

# ---------------------------------------------------------------------------
# espn_wnba_player_overview
# ---------------------------------------------------------------------------

#' @title
#' **Get ESPN WNBA Athlete Overview**
#' @rdname espn_wnba_player_eventlog
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param season Season year (numeric). Defaults to the most recent WNBA season.
#' @param ... Additional arguments; currently unused.
#' @return A named list of data frames: `Statistics`, `NextGame`,
#'   `Last5Games`, `Headlines`, `FantasyOutlook`.
#'
#'    **Statistics**
#'
#'    Columns as documented in the shared [espn_basketball_player_overview_statistics_schema] table.
#'
#'    **NextGame**
#'
#'    Columns as documented in the shared [espn_basketball_player_overview_next_game_schema] table.
#'
#'    **Last5Games**
#'
#'    The game, team and opponent columns of [espn_wnba_player_gamelog()], and one
#'    numeric column per statistic ESPN lists, such as `minutes` and `points`.
#'
#'    **Headlines**
#'
#'    |col_name    |types     |description                       |
#'    |:-----------|:---------|:---------------------------------|
#'    |headline    |character |News headline.                    |
#'    |description |character |Long-form description text.       |
#'    |published   |character |Publication timestamp (ISO 8601). |
#'    |byline      |character |Author of the story.              |
#'    |type        |character |Kind of story, such as Story.     |
#'
#'    **FantasyOutlook**
#'
#'    |col_name      |types     |description                                     |
#'    |:-------------|:---------|:-----------------------------------------------|
#'    |outlook       |character |ESPN fantasy outlook for the season, as text.   |
#'    |draft_rank    |numeric   |ESPN fantasy draft rank.                        |
#'    |position_rank |numeric   |ESPN fantasy rank at the position.              |
#'    |percent_owned |numeric   |Percent of fantasy leagues rostering the player. |
#'    |last7_days    |numeric   |Change in `percent_owned` over seven days.      |
#'
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble select any_of
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN WNBA Functions
#' @seealso [family_espn_wnba] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_wnba_player_overview(athlete_id = "3149391", season = 2024)
#' }
espn_wnba_player_overview <- function(athlete_id,
                                       season = most_recent_wnba_season(),
                                       ...) {
  .espn_basketball_athlete_overview(
    league     = "wnba",
    athlete_id = athlete_id,
    season     = season,
    ...
  )
}

# ---------------------------------------------------------------------------
# espn_wnba_player_stats_v3
# ---------------------------------------------------------------------------

#' @title
#' **Get ESPN WNBA Athlete Stats**
#' @rdname espn_wnba_player_eventlog
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param season Season year (numeric). Defaults to the most recent WNBA season.
#' @param ... Additional arguments; currently unused.
#' @return A wide `wehoop_data` tibble, one row per athlete-season-team, with
#'   the ESPN stat categories spread across prefixed columns:
#'
#'    |col_name      |types     |description                                              |
#'    |:-------------|:---------|:--------------------------------------------------------|
#'    |athlete_id    |character |ESPN athlete identifier (echoed input).                  |
#'    |season        |integer   |Season year for the stat line.                           |
#'    |team_id       |character |ESPN team identifier for that season.                    |
#'    |team_slug     |character |Team slug (e.g. 'phoenix-mercury').                      |
#'    |avg_*         |numeric   |Per-game season-average stats (e.g. `avg_avg_points`).   |
#'    |tot_*         |numeric   |Season-total stats (e.g. `tot_points`).                  |
#'    |misc_*        |numeric   |Miscellaneous season totals.                             |
#'
#'   Stat column names come from ESPN's positional `names` array per category,
#'   cleaned via [janitor::make_clean_names()]; the exact set varies by season.
#'
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble select any_of bind_rows bind_cols full_join mutate relocate across arrange tibble
#' @importFrom janitor clean_names make_clean_names
#' @export
#' @concept ESPN WNBA Functions
#' @seealso [family_espn_wnba] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_wnba_player_stats_v3(athlete_id = "4068159", season = 2024)
#' }
espn_wnba_player_stats_v3 <- function(athlete_id,
                                    season = most_recent_wnba_season(),
                                    ...) {
  .espn_basketball_athlete_stats(
    league     = "wnba",
    athlete_id = athlete_id,
    season     = season,
    ...
  )
}

# ---------------------------------------------------------------------------
# espn_wnba_player_gamelog
# ---------------------------------------------------------------------------

#' @title
#' **Get ESPN WNBA Athlete Gamelog**
#' @rdname espn_wnba_player_eventlog
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param season Season year (numeric). Defaults to the most recent WNBA season.
#' @param ... Additional arguments; currently unused.
#' @return A single tibble with one row per game, newest first as ESPN lists
#'   them: `athlete_id`, `season`, the game (`event_id`, `game_date`, `score`, `game_result`), the
#'   player's team (`team_*`), the opponent (`opponent_*`), the part of the
#'   season (`season_type_name`), and one numeric column per statistic, such as
#'   `minutes`, `points` and `field_goals_made`. A made-attempted pair is two
#'   columns. The statistics are the ones ESPN lists for the season.
#'
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble bind_rows any_of
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN WNBA Functions
#' @seealso [family_espn_wnba] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_wnba_player_gamelog(athlete_id = "3149391", season = 2024)
#' }
espn_wnba_player_gamelog <- function(athlete_id,
                                      season = most_recent_wnba_season(),
                                      ...) {
  .espn_basketball_athlete_gamelog(
    league     = "wnba",
    athlete_id = athlete_id,
    season     = season,
    ...
  )
}

# ---------------------------------------------------------------------------
# espn_wnba_player_splits
# ---------------------------------------------------------------------------

#' @title
#' **Get ESPN WNBA Athlete Splits**
#' @rdname espn_wnba_player_eventlog
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param season Season year (numeric). Defaults to the most recent WNBA season.
#' @param ... Additional arguments; currently unused.
#' @return A single tibble with one row per split: `athlete_id`, `season`,
#'   `category` (the kind of split, such as Month or Opponent), `split_name`, `split_abbreviation`, and one
#'   numeric column per statistic, such as `avg_points`. A made-attempted pair is
#'   two columns.
#'
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble bind_rows select any_of
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN WNBA Functions
#' @seealso [family_espn_wnba] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_wnba_player_splits(athlete_id = "3149391", season = 2024)
#' }
espn_wnba_player_splits <- function(athlete_id,
                                     season = most_recent_wnba_season(),
                                     ...) {
  .espn_basketball_athlete_splits(
    league     = "wnba",
    athlete_id = athlete_id,
    season     = season,
    ...
  )
}

# ---------------------------------------------------------------------------
# espn_wnba_player_eventlog
# ---------------------------------------------------------------------------

#' **Get ESPN WNBA Athlete Eventlog**
#' @name espn_wnba_player_eventlog
NULL
#' @title
#' **Get ESPN WNBA Athlete Eventlog**
#' @rdname espn_wnba_player_eventlog
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param season Season year (numeric). Defaults to the most recent WNBA season.
#' @param ... Additional arguments; currently unused.
#' @return A single tibble. Per-event `statistics.$ref` URLs from the ESPN
#'   core-v2 API are returned as the character column `statistics_ref` and
#'   are NOT resolved. Similarly, `event_ref`, `competition_ref`, and
#'   `team_ref` are returned as character columns.
#'
#'    |col_name        |types     |description                              |
#'    |:---------------|:---------|:----------------------------------------|
#'    |athlete_id      |character |ESPN athlete identifier (echoed input).  |
#'    |season          |integer   |Season year (echoed input).              |
#'    |event_ref       |character |Link to the game.                        |
#'    |competition_ref |character |Link to the competition.                 |
#'    |team_ref        |character |Link to the team played for.             |
#'    |statistics_ref  |character |Link to the statistics in the game.      |
#'    |team_id         |character |ESPN team identifier.                    |
#'    |played          |logical   |Whether the player played.               |
#'
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble bind_rows any_of
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN WNBA Functions
#' @seealso [family_espn_wnba] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_wnba_player_eventlog(athlete_id = "3149391", season = 2024)
#' }
espn_wnba_player_eventlog <- function(athlete_id,
                                       season = most_recent_wnba_season(),
                                       ...) {
  .espn_basketball_athlete_eventlog(
    league     = "wnba",
    athlete_id = athlete_id,
    season     = season,
    ...
  )
}

# ---------------------------------------------------------------------------
# espn_wnba_player_awards
# ---------------------------------------------------------------------------

#' **Get ESPN WNBA Athlete Awards**
#' @name espn_wnba_player_awards
NULL
#' @title
#' **Get ESPN WNBA Athlete Awards**
#' @rdname espn_wnba_player_awards
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param ... Additional arguments; currently unused.
#' @return A single tibble with one row per award. An athlete with no awards
#'   gives an empty tibble with the same columns. `name` and `description` take
#'   one more request per distinct award.
#'
#'    Columns as documented in the shared [espn_basketball_player_awards_schema] table.
#'
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble select any_of
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN WNBA Functions
#' @seealso [family_espn_wnba] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_wnba_player_awards(athlete_id = "3149391")
#' }
espn_wnba_player_awards <- function(athlete_id, ...) {
  .espn_basketball_athlete_awards(
    league     = "wnba",
    athlete_id = athlete_id,
    ...
  )
}

# ---------------------------------------------------------------------------
# espn_wnba_player_statisticslog
# ---------------------------------------------------------------------------

#' @title
#' **Get ESPN WNBA Athlete Statisticslog**
#' @rdname espn_wnba_player_eventlog
#' @author Saiem Gilani
#' @param athlete_id ESPN athlete identifier (character or numeric).
#' @param season Season year (numeric). Defaults to the most recent WNBA season.
#' @param ... Additional arguments; currently unused.
#' @return A single tibble with the player's whole career, whatever the
#'   `season`: each season has a `total` row and one row per team played for.
#'   The statistics behind `statistics_ref` are not fetched.
#'
#'    |col_name       |types     |description                                            |
#'    |:--------------|:---------|:------------------------------------------------------|
#'    |athlete_id     |character |ESPN athlete identifier (echoed input).                |
#'    |season         |integer   |Season year (4 digits).                                |
#'    |type           |character |`total` for the season, `team` for the part with one team. |
#'    |team_id        |character |ESPN team identifier; `NA` on a `total` row.           |
#'    |statistics_ref |character |Link to the statistics.                                |
#'
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble bind_rows any_of
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN WNBA Functions
#' @seealso [family_espn_wnba] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_wnba_player_statisticslog(athlete_id = "3149391", season = 2024)
#' }
espn_wnba_player_statisticslog <- function(athlete_id,
                                            season = most_recent_wnba_season(),
                                            ...) {
  .espn_basketball_athlete_statisticslog(
    league     = "wnba",
    athlete_id = athlete_id,
    season     = season,
    ...
  )
}
