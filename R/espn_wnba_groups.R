# espn_wnba_groups.R
# espn_wnba_conferences() -- mirrors espn_wbb_conferences() using the WNBA
# core API's season groups: its scoreboard-conferences list is empty.

#' **Get ESPN WNBA Conferences**
#' @name espn_wnba_conferences
NULL
#' @title
#' **Get ESPN WNBA Conferences**
#' @rdname espn_wnba_conferences
#' @author Saiem Gilani
#' @return A `wehoop_data` tibble with one row per conference:
#'
#'    Columns as documented in the shared [espn_basketball_conferences_schema] table.
#'    `conference_logo` is always `NA`: ESPN gives none for the WNBA.
#'    `parent_group_id` is the group both conferences belong to (the league).
#'
#' @importFrom jsonlite fromJSON
#' @importFrom janitor clean_names
#' @importFrom dplyr select filter mutate rename
#' @import rvest
#' @export
#' @keywords WNBA Conferences
#' @concept ESPN WNBA Functions
#' @seealso [family_espn_wnba] lists every function in this family.
#' @examples
#' \donttest{
#'   try(espn_wnba_conferences())
#' }
espn_wnba_conferences <- function() {
  .args <- .capture_args()
  old <- options(list(stringsAsFactors = FALSE, scipen = 999))
  on.exit(options(old))

  conferences <- data.frame(
    conference_uid        = character(0),
    group_id              = integer(0),
    conference_name       = character(0),
    conference_short_name = character(0),
    conference_logo       = character(0),
    parent_group_id       = integer(0),
    conference_id         = integer(0),
    stringsAsFactors      = FALSE
  ) %>%
    dplyr::as_tibble() %>%
    make_wehoop_data(
      "ESPN WNBA Conferences Information from ESPN.com",
      Sys.time()
    )

  tryCatch(
    expr = .wehoop_with_warnings("espn_wnba_conferences", {
      conferences <- .espn_core_conferences("wnba", most_recent_wnba_season()) %>%
        make_wehoop_data(
          "ESPN WNBA Conferences Information from ESPN.com",
          Sys.time()
        )
    }),
    error = function(e) .report_api_error(
      e,
      hint = "Invalid arguments or no conferences info available!",
      args = .args
    ),
    finally = {}
  )
  return(conferences)
}
