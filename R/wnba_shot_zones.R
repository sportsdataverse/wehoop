# ---------------------------------------------------------------------------
# WNBA shot-zone classification
#
# R port of sportsdataverse-py sportsdataverse/nba/nba_shot_zones.py::add_shot_zones.
# Classifies every field-goal attempt in a wehoop V3 PBP frame into one of five
# WNBA shot zones, mirroring the pbpstats-core convention used by sdv-py, with the WNBA's
# corner rule of its nba_shot_zone_profiles (`corner_min_abs_x = 0`).
# ---------------------------------------------------------------------------

# ---------------------------------------------------------------------------
# .add_shot_zones — internal classifier
# ---------------------------------------------------------------------------

#' @importFrom dplyr mutate case_when
#' @noRd
.add_shot_zones <- function(pbp) {
  # Never-raise on empty input
  if (nrow(pbp) == 0L) {
    pbp$shot_zone <- character(0L)
    return(pbp)
  }

  # whole-frame vectors, so the frame is ungrouped first (a grouped frame would recycle them per group)
  pbp <- dplyr::ungroup(pbp)
  # a field goal by the V3 `is_field_goal` flag, which the release rows carry too: their `event_type` is a name
  # ("made_shot"), not wnba_pbp()'s V2 code, the fallback where the flag is absent
  field_goal <- if ("is_field_goal" %in% names(pbp)) {
    as.numeric(pbp$is_field_goal) %in% 1
  } else {
    pbp$event_type %in% c("1", "2")
  }
  # through 2010 the feed parks the attempts it has no location for at the hoop's center
  unlocated <- .wnba_unlocated(pbp)
  # the shared rim (R/shot_rim.R): the type text decides a shot with no distance
  rim <- .is_rim(.rim_distance_ft(pbp), if ("sub_type" %in% names(pbp)) pbp$sub_type)
  pbp <- dplyr::mutate(
    pbp,
    shot_zone = dplyr::case_when(
      # Rule 1: non-FG rows and unlocated attempts → NA
      !.env$field_goal | .env$unlocated ~ NA_character_,
      # Rule 2: corner 3 — y <= 87.5, the band below the NBA's break. No 22 ft test on x, as in the NBA: the WNBA's
      # corner line was 19 ft 9 in, then 20 ft 6 in until 2013, and is just under 22 ft since
      .data$shot_value == 3L & .data$y_legacy <= 87.5 ~ "corner_3",
      # Rule 3: any other 3-pointer
      .data$shot_value == 3L ~ "above_the_break_3",
      # Rule 4: restricted area — at the rim (under 4 ft; see R/shot_rim.R)
      .env$rim ~ "restricted_area",
      # Rule 5: paint (non-RA) — distance < 8 ft AND close to the lane
      .data$shot_distance < 8 & abs(.data$x_legacy) <= 80 ~ "in_the_paint_non_ra",
      # Rule 6: everything else
      TRUE ~ "mid_range"
    )
  )

  pbp
}

# Whether a row is a WNBA attempt with no recorded location: exactly (0, 0) in a season through 2010, read from the
# game id ("10" + season type + two-digit year). From 2011 on a (0, 0) attempt is a real one at the hoop.
.wnba_unlocated <- function(pbp) {
  if (!all(c("game_id", "x_legacy", "y_legacy") %in% names(pbp))) return(rep(FALSE, nrow(pbp)))
  id <- as.character(pbp$game_id)
  id <- ifelse(is.na(id), NA_character_, stringr::str_pad(id, 10, pad = "0"))
  yy <- suppressWarnings(as.integer(substr(id, 4, 5)))
  (yy >= 97 | yy <= 10) %in% TRUE & (pbp$x_legacy == 0 & pbp$y_legacy == 0) %in% TRUE
}


# ---------------------------------------------------------------------------
# wnba_shot_zones — public API
# ---------------------------------------------------------------------------

#' **Fetch WNBA Play-by-Play and Classify Field-Goal Attempts by Shot Zone**
#' @name wnba_shot_zones
NULL
#' @title
#' **Fetch WNBA Play-by-Play and Classify Field-Goal Attempts by Shot Zone**
#' @rdname wnba_shot_zones
#' @author Saiem Gilani
#' @param game_id A length-1 character string -- the ten-character WNBA Stats
#'   game identifier (e.g. \code{"1022400003"} for a 2024 WNBA game).
#' @param ... Reserved for future keyword arguments (currently ignored).
#' @return Returns a \code{data.frame} containing the full V3 play-by-play for
#'   \code{game_id} with an appended \code{shot_zone} column:
#'
#'    |col_name            |types     |description                                                                                                 |
#'    |:-------------------|:---------|:-----------------------------------------------------------------------------------------------------------|
#'    |event_type          |character |Play event type code. \code{"1"} = MadeShot, \code{"2"} = MissedShot, \code{"3"} = FreeThrow, etc.         |
#'    |shot_value          |integer   |Point value of the shot attempt (2 or 3); 0 for non-FGA events.                                            |
#'    |x_legacy            |numeric   |Horizontal court coordinate (legacy units). Negative = left side of the court.                              |
#'    |y_legacy            |numeric   |Vertical court coordinate (legacy units). Values near 0 = baseline.                                         |
#'    |shot_distance       |numeric   |Distance from the basket in feet.                                                                           |
#'    |shot_zone           |character |Shot-zone classification. One of \code{"corner_3"}, \code{"above_the_break_3"}, \code{"restricted_area"}, \code{"in_the_paint_non_ra"}, \code{"mid_range"}. \code{NA} on non-field-goal rows and unlocated attempts.|
#'
#'   All other columns from the V3 PBP schema (\code{wnba_pbp()}) are also
#'   present.  Returns a 0-row frame when the game cannot be fetched (never-raise).
#'
#'   **Shot zone definitions (pbpstats-core aligned):**
#'   \itemize{
#'     \item \code{"corner_3"} -- three-point attempt with
#'       \code{y_legacy <= 87.5} (the baseline corner area). Unlike the NBA's,
#'       it has no 22 ft minimum: the WNBA's corner line has always been nearer.
#'     \item \code{"above_the_break_3"} -- all other three-point attempts.
#'     \item \code{"restricted_area"} -- two-point attempt at the rim: under 4 ft
#'       by the whole-foot \code{shot_distance} where it reads 3 or under or 5
#'       or over, else by the exact \code{x_legacy}/\code{y_legacy} distance; with
#'       no location, a dunk, layup, tip-in or finger roll \code{sub_type}.
#'     \item \code{"in_the_paint_non_ra"} -- two-point attempt 4-8 ft from
#'       the basket and within 80 legacy units of the paint center
#'       (\code{abs(x_legacy) <= 80}).
#'     \item \code{"mid_range"} -- all remaining two-point attempts.
#'   }
#'
#'   Seasons through 2010 record many attempts at exactly \code{(0, 0)}: the feed
#'   had no location for them, so their \code{shot_zone} is \code{NA}.
#' @keywords WNBA Lineup Functions
#' @family WNBA Lineup Functions
#' @export
#' @details
#' ```r
#'  df <- wnba_shot_zones(game_id = "1022400003")
#'  print(table(df$shot_zone, useNA = "ifany"))
#' ```
#' @examplesIf interactive() && !nzchar(Sys.getenv("CI"))
#' \donttest{
#'   try({
#'     df <- wnba_shot_zones(game_id = "1022400003")
#'     print(df[!is.na(df$shot_zone), c("shot_distance", "shot_zone")])
#'   })
#' }
wnba_shot_zones <- function(game_id, ...) {
  pbp <- wnba_pbp(game_id = game_id, on_court = FALSE, version = "v3")
  .add_shot_zones(pbp) |>
    dplyr::as_tibble() |>
    janitor::clean_names() |>
    make_wehoop_data("WNBA Shot Zones", Sys.time())
}
