test_that("load_wnba_rosters returns a wehoop_data tibble for the most recent season", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()

  rosters <- load_wnba_rosters(seasons = most_recent_wnba_season())

  if (length(rosters) == 0 || nrow(rosters) == 0) {
    skip("No rows returned at test time -- release may not exist yet")
  }

  expect_s3_class(rosters, "wehoop_data")
  expect_s3_class(rosters, "data.frame")

  core_cols <- c("season", "team_id", "athlete_id")
  expect_in(sort(core_cols), sort(colnames(rosters)))
})

# the shape of a published file: `roster_source` is in the 2002-2023 files only
fake_roster <- function(url) {
  season <- as.integer(sub(".*rosters_(\\d{4})\\.rds$", "\\1", url))
  out <- data.table::data.table(season = season, team_id = 3L, athlete_id = "828")
  if (season < 2024) out$roster_source <- "derived_from_box_scores"
  out
}

test_that("load_wnba_rosters starts in 2002 and stacks files with and without roster_source", {
  asked <- character()
  local_mocked_bindings(
    rds_from_url = function(url) {
      asked <<- c(asked, url)
      fake_roster(url)
    },
    .release_asset_exists = function(url) TRUE
  )

  rosters <- load_wnba_rosters(seasons = c(2002, 2024))
  expect_match(asked, "espn_wnba_rosters/rosters_(2002|2024)\\.rds$")
  expect_equal(rosters$season, c(2002L, 2024L))
  expect_type(rosters$athlete_id, "integer")
  expect_equal(rosters$roster_source, c("derived_from_box_scores", NA))

  expect_error(load_wnba_rosters(seasons = 2001), "2002")
})

test_that("load_wnba_rosters appends to a table written before roster_source existed", {
  skip_if_not_installed("DBI")
  skip_if_not_installed("RSQLite")
  local_mocked_bindings(
    rds_from_url = fake_roster,
    .release_asset_exists = function(url) TRUE
  )
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  withr::defer(DBI::dbDisconnect(con))

  load_wnba_rosters(seasons = 2024, dbConnection = con, tablename = "wnba_rosters")
  expect_false("roster_source" %in% DBI::dbListFields(con, "wnba_rosters"))
  load_wnba_rosters(seasons = 2002:2003, dbConnection = con, tablename = "wnba_rosters")
  load_wnba_rosters(seasons = 2025, dbConnection = con, tablename = "wnba_rosters")

  stored <- DBI::dbReadTable(con, "wnba_rosters")
  expect_equal(stored$season, c(2024L, 2002L, 2003L, 2025L))
  expect_equal(
    stored$roster_source,
    c(NA, "derived_from_box_scores", "derived_from_box_scores", NA)
  )
})

test_that("the published rosters before 2024 are the box-score rosters", {
  skip_on_cran()
  skip_on_ci()
  skip_load_test()

  rosters <- load_wnba_rosters(seasons = c(2002, 2010, 2023))
  expect_setequal(unique(rosters$season), c(2002, 2010, 2023))
  expect_setequal(rosters$roster_source, "derived_from_box_scores")
  expect_true(all(is.na(rosters$age)))
  # a player traded during the season has a row per team, never two for one team
  expect_equal(anyDuplicated(rosters[, c("season", "team_id", "athlete_id")]), 0L)
})
