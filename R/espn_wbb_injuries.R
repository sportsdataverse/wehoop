#' **Get ESPN Women's College Basketball Injuries**
#' @name espn_wbb_injuries
NULL
#' @title
#' **Get ESPN Women's College Basketball Injuries**
#' @rdname espn_wbb_injuries
#' @author Saiem Gilani
#' @param season Numeric or character season year (e.g. `2025`). ESPN serves
#'   today's report whatever season is asked for, so the `season` column is that
#'   report's own season; this value is used only if ESPN names none.
#'   Defaults to `most_recent_wbb_season()`.
#' @param ... Currently unused; reserved for future argument threading.
#' @return Returns a tibble of league-wide WBB injury records. ESPN's WBB
#'   injury data is typically sparse; the function returns an empty tibble
#'   (zero rows) when no injuries are reported.
#'
#'    **Injuries**
#'
#'    Columns as documented in the shared [espn_basketball_injuries_schema] table.
#'
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble bind_rows mutate
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN WBB Functions
#' @seealso [family_espn_wbb] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_wbb_injuries()
#' }
espn_wbb_injuries <- function(season = most_recent_wbb_season(), ...) {
  .espn_basketball_league_injuries(
    league = "womens-college-basketball",
    season = season,
    ...
  )
}


#' **Get ESPN Women's College Basketball Team Injuries**
#' @name espn_wbb_team_injuries
NULL
#' @title
#' **Get ESPN Women's College Basketball Team Injuries**
#' @rdname espn_wbb_team_injuries
#' @author Saiem Gilani
#' @param team_id ESPN team identifier (character or numeric; passed as-is).
#'   Use `espn_wbb_teams()` to look up team IDs. Example: `"2509"` (UConn).
#' @param ... Currently unused; reserved for future argument threading.
#' @return Returns a tibble of injury records for the specified WBB team.
#'   Returns an empty tibble (zero rows) when the team has no reported
#'   injuries.
#'
#'    **Injuries**
#'
#'    Columns as documented in the shared [espn_basketball_team_injuries_injuries_schema] table.
#'
#' @importFrom jsonlite fromJSON
#' @importFrom dplyr as_tibble bind_rows
#' @importFrom janitor clean_names
#' @export
#' @concept ESPN WBB Functions
#' @seealso [family_espn_wbb] lists every function in this family.
#' @examples
#' \donttest{
#'   espn_wbb_team_injuries(team_id = "2509")
#' }
espn_wbb_team_injuries <- function(team_id, ...) {
  .espn_basketball_team_injuries(
    league  = "womens-college-basketball",
    team_id = team_id,
    ...
  )
}
