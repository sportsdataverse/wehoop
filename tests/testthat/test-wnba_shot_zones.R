## Tests for WNBA shot-zone classification helpers and public API.
##
## These test the internal (unexported) .add_shot_zones() helper — accessible
## via wehoop:::.add_shot_zones() after devtools::load_all() — and a live-gated
## smoke test for wnba_shot_zones().
##
## Classification contract mirrors sdv-py add_shot_zones() (Phase 6d port):
##   FG rows: is_field_goal == 1 (no such column: event_type %in% c("1", "2"))
##   Rule 1: NOT FG, or an attempt with no location (through 2010) → NA
##   Rule 2: shot_value == 3 & y_legacy <= 87.5 → "corner_3" (no 22 ft test: the WNBA's corner is nearer)
##   Rule 3: shot_value == 3 (other) → "above_the_break_3"
##   Rule 4: at the rim (R/shot_rim.R, sdv-py's shared rim) → "restricted_area"
##   Rule 5: shot_distance < 8 & abs(x_legacy) <= 80 → "in_the_paint_non_ra"
##   Rule 6: else → "mid_range"

# ---------------------------------------------------------------------------
# Classification unit test (hand-checkable, one row per zone + non-FG)
# ---------------------------------------------------------------------------

test_that(".add_shot_zones classifies all zones correctly", {
  skip_on_cran()
  # Build minimal fixture — only columns required by .add_shot_zones
  df <- data.frame(
    event_type    = c("1",   "2",    "1",  "1",   "2",   "3"),
    shot_value    = c(3L,    3L,     2L,   2L,    2L,    0L),
    x_legacy      = c(230,   50,     10,   40,    100,   NA_real_),
    y_legacy      = c(50,    250,    10,   60,    150,   NA_real_),
    shot_distance = c(24,    26,     2,    6,     15,    NA_real_),
    stringsAsFactors = FALSE
  )

  result <- .add_shot_zones(df)

  expect_true("shot_zone" %in% colnames(result),
              label = "shot_zone column present in result")

  # Row 1: corner_3 — shot_value=3, y_legacy=50 <= 87.5
  expect_equal(result$shot_zone[1], "corner_3",
               label = "corner_3: y=50 <= 87.5")

  # Row 2: above_the_break_3 — shot_value=3, y_legacy=250 > 87.5
  expect_equal(result$shot_zone[2], "above_the_break_3",
               label = "above_the_break_3: shot_value=3 but y=250 > 87.5")

  # Row 3: restricted_area — shot_distance=2 < 4
  expect_equal(result$shot_zone[3], "restricted_area",
               label = "restricted_area: shot_distance=2 < 4")

  # Row 4: in_the_paint_non_ra — shot_distance=6 < 8, abs(x_legacy)=40 <= 80
  expect_equal(result$shot_zone[4], "in_the_paint_non_ra",
               label = "in_the_paint_non_ra: dist=6<8 & abs(x)=40<=80")

  # Row 5: mid_range — shot_distance=15 >= 8 (falls through all 2PT rules)
  expect_equal(result$shot_zone[5], "mid_range",
               label = "mid_range: shot_distance=15, not corner/ra/paint")

  # Row 6: non-FG (event_type="3", FreeThrow) → NA
  expect_true(is.na(result$shot_zone[6]),
              label = "non-FG row (event_type=3) → NA shot_zone")
})

# ---------------------------------------------------------------------------
# Parity with sportsdataverse-py on three seasons' lines
# ---------------------------------------------------------------------------

test_that(".add_shot_zones() gives sportsdataverse-py's WNBA zones on release rows", {
  # fixtures/shot_zones/README.md: 2010 (20 ft 6 in line, unlocated attempts), 2012 (the last season of that line) and 2026
  want <- utils::read.csv(test_path("fixtures", "shot_zones", "wnba_shot_zones.csv"),
                          colClasses = c(game_id = "character"), na.strings = "")
  got <- .add_shot_zones(want[setdiff(names(want), "shot_zone")])
  expect_identical(got$shot_zone, want$shot_zone)
  fg3 <- want[want$is_field_goal == 1 & want$shot_value == 3, ]
  corner <- fg3[fg3$shot_zone %in% "corner_3", ]
  # the corner threes a 22 ft test calls above the break
  near <- tapply(abs(corner$x_legacy) < 220, corner$game_id, sum)
  expect_identical(as.vector(near), c(8L, 8L, 3L))
  # the unlocated attempts are the 2010 game's; it is the only one with field goals in no zone
  no_zone <- want[want$is_field_goal == 1 & is.na(want$shot_zone), ]
  expect_identical(unique(no_zone$game_id), "1021000183")
  expect_true(all(no_zone$x_legacy == 0 & no_zone$y_legacy == 0))
})

test_that(".add_shot_zones() decides a two with no distance or location by its type", {
  df <- data.frame(is_field_goal = 1, shot_value = 2L, shot_distance = NA_real_, x_legacy = NA_real_,
                   y_legacy = NA_real_, sub_type = c("Driving Layup", "DUNK", "Jump Shot", NA))
  expect_identical(.add_shot_zones(df)$shot_zone, c("restricted_area", "restricted_area", "mid_range", "mid_range"))
  # without the type there is nothing to place it by
  expect_identical(unique(.add_shot_zones(df[names(df) != "sub_type"])$shot_zone), "mid_range")
})

test_that(".wnba_unlocated() reads the season from the game id", {
  at_hoop <- function(id) .wnba_unlocated(data.frame(game_id = id, x_legacy = 0, y_legacy = 0))
  expect_true(all(at_hoop(c("1029700001", "1020400001", "1021000001", "1041000301"))))
  expect_false(any(at_hoop(c("1021100001", "1022600001", NA))))
  expect_false(.wnba_unlocated(data.frame(game_id = "1021000001", x_legacy = 0, y_legacy = 12)))
  expect_identical(.wnba_unlocated(data.frame(x_legacy = 0, y_legacy = 0)), FALSE)
})

# ---------------------------------------------------------------------------
# Fixture partition test — load pbp_1022400003.rds, check coverage invariants
# ---------------------------------------------------------------------------

test_that(".add_shot_zones partitions all FG rows to exactly one zone (WNBA fixture)", {
  skip_on_cran()
  skip_if_no_fixtures("wnba_engine")
  pbp <- readRDS(test_path("fixtures", "wnba_engine", "pbp_1022400003.rds"))

  result <- .add_shot_zones(pbp)

  # shot_zone column must be present
  expect_true("shot_zone" %in% colnames(result),
              label = "shot_zone column present after .add_shot_zones on WNBA fixture")

  is_fg     <- result$event_type %in% c("1", "2")
  fg_zones  <- result$shot_zone[is_fg]
  nonfg_zones <- result$shot_zone[!is_fg]

  # Every FG row → non-NA zone
  expect_true(all(!is.na(fg_zones)),
              label = "every FG row has a non-NA shot_zone")

  # Every non-FG row → NA zone
  expect_true(all(is.na(nonfg_zones)),
              label = "every non-FG row has NA shot_zone")

  # Count of non-NA shot_zone rows == count of FG rows (1:1 partition)
  expect_equal(sum(!is.na(result$shot_zone)), sum(is_fg),
               label = "non-NA shot_zone count equals FG row count")

  # All shot_zone values are in the valid set
  valid_zones <- c("corner_3", "above_the_break_3",
                   "restricted_area", "in_the_paint_non_ra", "mid_range")
  expect_true(all(fg_zones %in% valid_zones),
              label = "all shot_zone values are in the 5-zone canonical set")

  # Zone distribution sanity: at least restricted_area, mid_range, above_the_break_3 expected
  expect_true(length(unique(fg_zones)) >= 3L,
              label = "at least 3 distinct zones appear in a WNBA game")
})

# ---------------------------------------------------------------------------
# Empty / never-raise test
# ---------------------------------------------------------------------------

test_that(".add_shot_zones never-raises on 0-row input", {
  skip_on_cran()
  skip_if_no_fixtures("wnba_engine")
  pbp   <- readRDS(test_path("fixtures", "wnba_engine", "pbp_1022400003.rds"))
  empty <- head(pbp, 0)

  result <- .add_shot_zones(empty)

  # Should return 0-row frame (not error)
  expect_equal(nrow(result), 0L,
               label = "0-row result from empty input")

  # shot_zone column must be present even on empty input
  expect_true("shot_zone" %in% colnames(result),
              label = "shot_zone column present on 0-row result")

  # Column should be character type
  expect_true(is.character(result$shot_zone),
              label = "shot_zone column is character type on empty result")
})

# ---------------------------------------------------------------------------
# wnba_shot_zones() — gated live test (WNBA_STATS_TESTS=1)
# ---------------------------------------------------------------------------

test_that("wnba_shot_zones() returns a valid shot-zone frame (live)", {
  skip_on_cran()
  skip_on_ci()
  skip_if(
    Sys.getenv("WNBA_STATS_TESTS") != "1",
    message = "Set WNBA_STATS_TESTS=1 to run live WNBA shot-zone tests"
  )
  df <- wnba_shot_zones(game_id = "1022400003")
  skip_if(nrow(df) == 0L, "live wnba_shot_zones returned empty frame")
  expect_true(nrow(df) > 0,
              label = "wnba_shot_zones returns non-empty frame")
  expect_true("shot_zone" %in% colnames(df),
              label = "shot_zone column present in live result")
  valid_zones <- c("corner_3", "above_the_break_3",
                   "restricted_area", "in_the_paint_non_ra", "mid_range")
  # Non-NA shot_zone values must all be in the valid zone set
  nonna_zones <- df$shot_zone[!is.na(df$shot_zone)]
  expect_true(all(nonna_zones %in% valid_zones),
              label = "all non-NA live shot_zone values are in the valid zone set")
  # At least some FG rows are present and classified
  expect_true(length(nonna_zones) > 0,
              label = "wnba_shot_zones classifies at least one FG in a real game")
  Sys.sleep(3)
})
