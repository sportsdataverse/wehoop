# Values, not only shapes: the ESPN parsers against what the recorded payloads say
# (fixtures/http). Until 3.1.0 each of these came back empty, as rows of NA or with the
# statistics missing.

recorded_json <- function(url) {
  hit <- http_fixture_index("http")[[url]]
  path <- testthat::test_path("fixtures", "http", hit$file)
  jsonlite::fromJSON(rawToChar(memDecompress(readBin(path, "raw", file.size(path)), "gzip")), simplifyVector = FALSE)
}

test_that("espn_wnba_injuries() has a row per injured player", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_injuries(season = 2020))
  raw <- recorded_json("https://site.api.espn.com/apis/site/v2/sports/basketball/wnba/injuries")
  players <- unlist(lapply(raw$injuries, function(team) lapply(team$injuries, function(i) c(team$id, i$athlete$displayName))),
                    recursive = FALSE)
  expect_identical(x$team_id, vapply(players, `[[`, "", 1L))
  expect_identical(x$athlete_name, vapply(players, `[[`, "", 2L))
  expect_false(anyNA(x[c("athlete_id", "status", "date", "type")]))
  expect_true(all(grepl("^[0-9]+$", x$athlete_id)))
  # the feed is today's report, so it is labelled with its own season, not the one asked for
  expect_identical(unique(x$season), as.integer(raw$season$year))
})

test_that("espn_wnba_team_schedule() reads the opponent, the site and the score", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_team_schedule(team_id = "17", season = 2025))
  # LV @ NY, 2025-05-17: Liberty 92, Aces 78
  expect_identical(c(x$opponent_abbrev[1], x$opponent_id[1]), c("NY", "9"))
  expect_identical(c(x$home_away[1], x$team_score[1], x$opponent_score[1]), c("away", "78", "92"))
  expect_false(x$winner[1])
  expect_identical(c(x$season_type[1], x$season[1]), c(2L, 2025L))
  expect_identical(x$broadcast[1], "ABC, ESPN+, Disney+, WNBA League Pass")
  # WSH @ LV: a home win
  expect_identical(c(x$home_away[3], x$team_score[3], x$opponent_score[3]), c("home", "75", "72"))
  expect_true(x$winner[3])
})

test_that("ids are read from ESPN's links when a list holds links only", {
  skip_on_cran()
  local_http_fixtures()
  expect_identical(suppressMessages(espn_wnba_seasons())$season[1:2], c(2027L, 2026L))
  expect_false(anyNA(suppressMessages(espn_wnba_venues())$venue_id))
  expect_false(anyNA(suppressMessages(espn_wnba_coaches(season = 2025))$coach_id))
  awards <- suppressMessages(espn_wnba_player_awards(athlete_id = "3149391"))
  expect_identical(c(awards$season[1], awards$award_id[1]), c("2026", "237"))
  prob <- suppressMessages(espn_wnba_game_probabilities(event_id = "401736171", limit = 50))
  expect_identical(prob$play_id[1], "4017361714")
  expect_identical(.espn_ref_id(NULL, "venues"), NA_character_)
})

test_that("espn_wnba_game_odds() reads each side's money line, opening and closing", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_game_odds(event_id = "401736171"))
  expect_identical(c(x$home_money_line, x$away_money_line), c(-500L, 550L, 360L, -1400L))
  expect_identical(c(x$home_team_odds_open, x$away_team_odds_open), c(-700, -700, 450, 450))
  # the live line has no close
  expect_identical(c(x$home_team_odds_close, x$away_team_odds_close), c(-500, NA, 360, NA))
})

test_that("espn_wnba_player_overview() finds the next game", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_player_overview(athlete_id = "3149391", season = 2024))$NextGame
  expect_identical(x$name, "Golden State Valkyries at Las Vegas Aces")
})

test_that("a game log has the game, the opponent and the player's box line", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_player_gamelog(athlete_id = "3149391", season = 2024))
  # NY @ LV, 2024-10-06, game 4 of the semifinals: 19 points, 10 rebounds on 7 of 13
  g <- x[x$event_id == "401724941", ]
  expect_identical(c(g$opponent_abbreviation, g$at_vs, g$game_result, g$score), c("NY", "vs", "L", "76-62"))
  expect_identical(g$season_type_name, "2024 Postseason")
  expect_identical(c(g$minutes, g$points, g$total_rebounds, g$assists, g$steals), c(37, 19, 10, 1, 1))
  expect_identical(c(g$field_goals_made, g$field_goals_attempted, g$field_goal_pct), c(7, 13, 53.8))
  # every game counts once, and has a line
  expect_false(anyDuplicated(x$event_id) > 0L)
  expect_false(anyNA(x[c("season_type_name", "minutes", "points")]))

  x <- suppressMessages(espn_wbb_player_gamelog(athlete_id = "5239592", season = 2025))
  raw <- recorded_json(paste0("https://site.web.api.espn.com/apis/common/v3/sports/basketball/",
                              "womens-college-basketball/athletes/5239592/gamelog?season=2025"))
  first <- raw$seasonTypes[[1]]$categories[[1]]$events[[1]]
  line <- stats::setNames(unlist(first$stats), unlist(raw$names))
  g <- x[x$event_id == first$eventId, ]
  expect_identical(c(g$minutes, g$points), as.numeric(line[c("minutes", "points")]))
  expect_identical(paste(g$field_goals_made, g$field_goals_attempted, sep = "-"),
                   line[["fieldGoalsMade-fieldGoalsAttempted"]])
})

test_that("splits have one numeric column per statistic", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_player_splits(athlete_id = "3149391", season = 2024))
  expect_identical(c(x$split_name, x$split_abbreviation), c("All Splits", "Total"))
  expect_identical(c(x$games_played, x$avg_minutes, x$avg_field_goals_made, x$avg_field_goals_attempted, x$field_goal_pct),
                   c(38, 34.4, 10.1, 19.6, 51.8))
  x <- suppressMessages(espn_wbb_player_splits(athlete_id = "5239592", season = 2026))
  expect_identical(x$split_name[1:2], c("Home", "Away"))
  expect_identical(x$games_played[1:2], c(21, 12))
  expect_identical(x$avg_field_goals_made[1:2], c(7.9, 6.8))
})

test_that("the event log lists the season asked for", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_player_eventlog(athlete_id = "3149391", season = 2024))
  expect_identical(unique(x$team_id), "17")
  expect_true(all(x$played))
  expect_true(all(grepl("/events/[0-9]+", x$event_ref)))
  expect_false(anyNA(x$competition_ref))
})

test_that("awards carry their names", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_player_awards(athlete_id = "3149391"))
  first <- recorded_json(paste0("https://sports.core.api.espn.com/v2/sports/basketball/leagues/wnba/seasons/2026/",
                                "awards/237?lang=en&region=us"))
  expect_identical(c(x$name[1], x$description[1]), c(first$name, first$description))
  expect_false(anyNA(x$name))
  x <- suppressMessages(espn_wbb_player_awards(athlete_id = "4433404"))
  expect_identical(x$name, c("1st Team AP All-American", "Lisa Leslie Award"))
  # ESPN describes some awards only
  expect_identical(x$description, c(NA, "Best center"))
})

test_that("the statistics log says which team each link is for", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_player_statisticslog(athlete_id = "3149391"))
  expect_identical(x$type[1:2], c("total", "team"))
  expect_identical(x$team_id[1:2], c(NA, "17"))
  expect_true(all(grepl("/athletes/3149391/statistics", x$statistics_ref)))
})

test_that("an overview has the season line, the last games and the fantasy outlook", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_player_overview(athlete_id = "3149391", season = 2024))
  expect_identical(x$Statistics$split_name[1:2], c("Regular Season", "Postseason"))
  expect_identical(x$Statistics$games_played[1:2], c(41, 6))
  expect_identical(x$Statistics$avg_points[1:2], c(26.2, 27.5))
  expect_identical(c(x$Last5Games$opponent_abbreviation[1], x$Last5Games$score[1]), c("GS", "87-77 OT"))
  expect_identical(x$Last5Games$points[1:2], c(21, 24))
  expect_identical(c(x$FantasyOutlook$draft_rank, x$FantasyOutlook$position_rank), c(1, 1))
})

test_that("season statistics have a row per season and a column per statistic", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_player_stats_v3(athlete_id = "4068159", season = 2024))
  expect_identical(x$season[1:2], c(2020L, 2023L))
  expect_identical(x$team_id[1:2], c("16", "11"))
  expect_identical(x$avg_games_played[1:2], c(12, 40))
  expect_identical(x$avg_avg_points[1:2], c(2.8, 8.2))
  expect_identical(x$tot_points[1:2], c(34, 328))
  expect_identical(x$misc_assist_turnover_ratio[1:2], c(2, 1.9))
})

test_that("team leaders name every category and every player", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_team_leaders(team_id = "17", season = 2024))
  expect_identical(c(x$category[1], x$display_name[1]), c("pointsPerGame", "Points Per Game"))
  expect_identical(c(x$athlete_id[1], x$athlete_name[1]), c("3149391", "A'ja Wilson"))
  expect_equal(x$value[1], 26.86842, tolerance = 1e-6)
  # ranks restart with each category
  expect_true(all(tapply(x$rank, x$category, min) == 1L))
  # ESPN lists players with enough games first: 8.6 points in 27 games is behind 1.4 in 39
  points <- x[x$category == "pointsPerGame", ]
  expect_identical(points$rank[points$athlete_id == "2590093"], 9L)
  expect_identical(points$rank[points$athlete_id == "2529122"], 10L)
  expect_false(anyNA(x))
  x <- suppressMessages(espn_wbb_team_leaders(team_id = "2579", season = 2025))
  expect_identical(x$athlete_name[1], "Chloe Kitts")
  expect_equal(x$value[1], 14)
})

test_that("espn_wnba_team_injuries() is the team's part of the league's report", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_team_injuries(team_id = "20"))
  raw <- recorded_json("https://site.api.espn.com/apis/site/v2/sports/basketball/wnba/injuries")
  team <- Filter(function(team) team$id == "20", raw$injuries)[[1]]
  expect_identical(x$athlete_name, vapply(team$injuries, function(i) i$athlete$displayName, ""))
  expect_identical(unique(x$team_id), "20")
  expect_identical(c(x$athlete_id[2], x$type[2], x$side[2], x$returns_at[2]), c("3058895", "Leg", "Left", "2027-05-01"))
  # a team with nobody on the report
  none <- suppressMessages(espn_wbb_team_injuries(team_id = "2579"))
  expect_identical(nrow(none), 0L)
})

test_that("espn_wnba_conferences() lists the two conferences", {
  skip_on_cran()
  local_http_fixtures()
  local_mocked_bindings(most_recent_wnba_season = function() 2026L)
  x <- suppressMessages(espn_wnba_conferences())
  expect_identical(x$group_id, c(1L, 2L))
  expect_setequal(x$conference_name, c("Eastern Conference", "Western Conference"))
  expect_identical(x$parent_group_id, c(3L, 3L))
  expect_false(anyNA(x$conference_short_name))
})

test_that("a date without games is an empty scoreboard, not an error", {
  skip_on_cran()
  local_http_fixtures()
  expect_no_message(x <- espn_wnba_scoreboard(season = "20250115"))
  expect_identical(NROW(x), 0L)
})

test_that("espn_wnba_transactions() asks for the calendar year by default", {
  skip_on_cran()
  asked <- NULL
  local_mocked_bindings(.retry_request = function(url, ...) {
    asked <<- url
    stop("no request in this test")
  })
  suppressMessages(espn_wnba_transactions())
  expect_match(asked, paste0("season=", format(Sys.Date(), "%Y")), fixed = TRUE)
})

test_that("espn_wbb_franchises() reads every page of ESPN's list", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wbb_franchises())
  expect_identical(nrow(x), 1525L)
  expect_identical(anyDuplicated(x$franchise_id), 0L)
  expect_match(x$franchise_id, "^[0-9]+$")
  expect_identical(nrow(suppressMessages(espn_wnba_franchises())), 15L)
})

test_that("the venue, coach, athlete and season lists carry the details behind ESPN's links", {
  skip_on_cran()
  local_http_fixtures()
  core <- "https://sports.core.api.espn.com/v2/sports/basketball/leagues/"
  # the recorded answer behind each link of a list, in the list's order
  details <- function(list_url) {
    links <- vapply(recorded_json(paste0(core, list_url, "?limit=1000&page=1"))$items, `[[`, "", "$ref")
    lapply(sub("^http:", "https:", links), recorded_json)
  }
  text <- function(x, ...) vapply(x, function(i) as.character(purrr::pluck(i, ...) %||% NA_character_), "")
  leagues <- c(wnba = "wnba", wbb = "womens-college-basketball")
  for (lg in names(leagues)) {
    wrapper <- function(name, ...) suppressMessages(get(paste0("espn_", lg, "_", name))(...))

    raw <- details(paste0(leagues[[lg]], "/venues"))
    x <- utils::head(wrapper("venues"), length(raw))
    expect_identical(x$venue_id, text(raw, "id"))
    expect_identical(x$full_name, text(raw, "fullName"))
    expect_identical(x$address_city, text(raw, "address", "city"))
    expect_identical(x$indoor, vapply(raw, `[[`, NA, "indoor"))
    expect_false(anyNA(x$name))

    raw <- details(paste0(leagues[[lg]], "/seasons/2025/coaches"))
    x <- wrapper("coaches", season = 2025)
    expect_identical(x$coach_id, text(raw, "id"))
    expect_identical(x$full_name, paste(text(raw, "firstName"), text(raw, "lastName")))
    expect_identical(x$experience, as.integer(text(raw, "experience")))
    expect_identical(x$team_id, sub(".*/teams/([0-9]+).*", "\\1", text(raw, "team", "$ref")))

    raw <- details(paste0(leagues[[lg]], "/seasons/2025/athletes"))
    x <- wrapper("athletes_index", season = 2025, limit = length(raw))
    expect_identical(x$athlete_id, text(raw, "id"))
    expect_identical(x$full_name, text(raw, "fullName"))
    expect_identical(x$position, text(raw, "position", "abbreviation"))
    expect_identical(x$team_id, sub(".*/teams/([0-9]+).*", "\\1", text(raw, "team", "$ref")))
    expect_identical(x$status, text(raw, "status", "type"))
    expect_match(x$link[!is.na(x$link)], paste0("espn.com/", leagues[[lg]], "/player/_/id/"), fixed = TRUE)
    expect_match(x$ref_url, "sports.core.api.espn.com", fixed = TRUE)

    raw <- details(paste0(leagues[[lg]], "/seasons"))
    x <- wrapper("seasons")
    expect_identical(x$season, as.integer(text(raw, "year")))
    expect_identical(x$start_date, text(raw, "startDate"))
    expect_identical(x$display_name, text(raw, "displayName"))
    expect_false(anyNA(x$season_type_count))
  }
})

test_that("espn_wnba_leaders() names each player and team", {
  skip_on_cran()
  local_http_fixtures()
  x <- suppressMessages(espn_wnba_leaders(season = 2024, season_type = 2))
  expect_identical(x$athlete_name[1:2], c("A'ja Wilson", "Arike Ogunbowale"))
  expect_identical(x$team_abbrev[1:2], c("LV", "DAL"))
  expect_false(anyNA(x))
})

test_that("a link that fails leaves its row's details NA and says why", {
  list_page <- '{"pageCount": 2, "items": [{"$ref": "http://espn.test/venues/%d?lang=en"}, {"$ref": "http://espn.test/venues/%d?lang=en"}]}'
  httr2::local_mocked_responses(function(req) {
    json <- function(body, status = 200L) {
      httr2::response(status, url = req$url, headers = "Content-Type: application/json", body = charToRaw(body))
    }
    if (grepl("page=1$", req$url)) return(json(sprintf(list_page, 1L, 2L)))
    if (grepl("page=2$", req$url)) return(json(sprintf(list_page, 3L, 1L)))
    if (grepl("venues/2", req$url)) return(json("{}", 404L))
    json(sprintf('{"fullName": "Arena %s"}', sub(".*venues/(\\d).*", "\\1", req$url)))
  })
  msgs <- capture_messages(x <- espn_wnba_venues())
  # both pages, in order, each venue once
  expect_identical(x$venue_id, c("1", "2", "3"))
  expect_identical(x$full_name, c("Arena 1", NA, "Arena 3"))
  expect_match(paste(msgs, collapse = ""), "HTTP 404")
})

test_that("a link that fails in passing is tried again, three times in all", {
  waits <- integer()
  local_mocked_bindings(.espn_wait = function(try, answers) waits <<- c(waits, try))
  asked <- list()
  httr2::local_mocked_responses(function(req) {
    asked[[req$url]] <<- (asked[[req$url]] %||% 0L) + 1L
    name <- basename(req$url)
    n <- asked[[req$url]]
    status <- switch(name, down = 503L, busy = if (n < 3L) 521L else 200L, limited = if (n < 2L) 429L else 200L,
                     gone = 404L, 200L)
    httr2::response(status, url = req$url, headers = "Content-Type: application/json",
                    body = charToRaw(sprintf('{"name": "%s"}', name)))
  })
  # answers in full, a 5xx twice, a 429 once, a 503 every time, and a 404
  refs <- paste0("http://espn.test/", c("fine", "busy", "limited", "down", "gone"))
  msgs <- capture_messages(found <- .espn_fetch_refs(refs, "venue"))
  # each answer stays with its link
  expect_identical(.espn_ref_field(found, refs, "name"), c("fine", "busy", "limited", NA, NA))
  expect_identical(unlist(asked[sub("^http:", "https:", refs)], use.names = FALSE), c(1L, 3L, 2L, 3L, 1L))
  expect_identical(waits, 1:2)
  expect_match(paste(msgs, collapse = ""), "HTTP 503")
  expect_match(paste(msgs, collapse = ""), "HTTP 404")
})

test_that("a request that gets no answer is tried again", {
  local_mocked_bindings(.espn_wait = function(try, answers) NULL)
  rounds <- list()
  local_mocked_bindings(
    req_perform_parallel = function(reqs, ...) {
      rounds[[length(rounds) + 1L]] <<- vapply(reqs, `[[`, "", "url")
      if (length(rounds) == 1L) return(list(httr2::response(200L), simpleError("connection reset")))
      list(httr2::response(200L))
    },
    .package = "httr2"
  )
  answers <- .espn_perform_parallel(lapply(c("https://espn.test/1", "https://espn.test/2"), .build_request))
  expect_identical(vapply(answers, httr2::resp_status, 1L), c(200L, 200L))
  expect_identical(rounds, list(c("https://espn.test/1", "https://espn.test/2"), "https://espn.test/2"))
})

test_that("a limit counts each link once", {
  local_mocked_bindings(.retry_request = function(url, ...) {
    page <- if (grepl("page=1$", url)) c(1L, 1L, 2L) else c(3L, 4L, 5L)
    items <- paste0('{"$ref": "http://espn.test/venues/', page, '"}', collapse = ",")
    httr2::response(200L, headers = "Content-Type: application/json",
                    body = charToRaw(sprintf('{"pageCount": 2, "items": [%s]}', items)))
  })
  expect_identical(.espn_core_links("https://espn.test/venues", limit = 3), paste0("http://espn.test/venues/", 1:3))
})

test_that(".espn_wait() waits as long as ESPN asks, a minute at most", {
  slept <- numeric()
  local_mocked_bindings(Sys.sleep = function(time) slept <<- c(slept, time), .package = "base")
  ask <- function(after) httr2::response(429L, headers = paste0("Retry-After: ", after))
  .espn_wait(1L, list(ask("7"), simpleError("no connection")))
  .espn_wait(1L, list(ask("7200")))
  .espn_wait(2L, list(httr2::response(503L)))
  expect_identical(slept[1:2], c(7, 60))
  expect_true(slept[3] >= 2 && slept[3] <= 6)
})
