# espn_*_game_rosters() on saved ESPN answers. ESPN leaves a field out when it has
# no value for it (a jersey, a birthplace, a team color, the statistics link), and
# one such gap used to empty the whole roster. Each file in
# fixtures/espn_game_rosters/ holds every answer for one game, byte for byte as
# ESPN sent it on 2026-12-27: URL -> list(status, body).

game_roster_fixture <- function(name) {
  path <- test_path("fixtures", "espn_game_rosters", paste0(name, ".json.gz"))
  skip_if_not(file.exists(path), "saved ESPN rosters are not in the built tarball")
  jsonlite::fromJSON(path, simplifyVector = FALSE)
}

# Answer every request from the saved game; `override` replaces the status of the
# URLs that match a pattern (c(pattern = status)).
local_game_roster <- function(name, override = integer(0), env = parent.frame()) {
  saved <- game_roster_fixture(name)
  httr2::local_mocked_responses(function(req) {
    hit <- saved[[req$url]]
    if (is.null(hit)) stop("No saved ESPN answer for ", req$url)
    changed <- vapply(names(override), grepl, logical(1), x = req$url)
    status <- if (any(changed)) override[[which(changed)[[1]]]] else hit$status
    httr2::response(
      status_code = as.integer(status), url = req$url,
      headers = list("Content-Type" = "application/json"), body = charToRaw(enc2utf8(hit$body))
    )
  }, env = env)
  invisible(saved)
}

# The saved answers of one kind, parsed: "athletes", "teams" or "roster".
saved_records <- function(saved, kind) {
  pattern <- switch(kind, athletes = "/athletes/", teams = "/teams/", roster = "/roster$")
  hits <- saved[grepl(pattern, names(saved)) & vapply(saved, function(x) x$status == 200L, logical(1))]
  unname(lapply(hits, function(x) jsonlite::fromJSON(x$body, simplifyVector = FALSE)))
}

# Every value of `field` (a path) in the saved athletes, keyed by athlete id.
athlete_values <- function(saved, field) {
  athletes <- saved_records(saved, "athletes")
  values <- lapply(athletes, function(a) purrr::pluck(a, !!!field, .default = NA))
  stats::setNames(unlist(values), vapply(athletes, function(a) as.character(a$id), character(1)))
}

expect_athlete_column <- function(x, column, saved, field) {
  want <- athlete_values(saved, field)[as.character(x$athlete_id)]
  expect_equal(as.character(x[[column]]), as.character(unname(want)), info = column)
}

expect_documented_types <- function(x, columns) {
  expect_identical(names(x)[seq_along(columns)], names(columns))
  type <- vapply(x[names(columns)], function(v) class(v)[[1]], character(1))
  expect_identical(type, columns)
}

columns_of <- function(fn) wehoop:::.espn_game_roster_columns[[fn]]

expect_jersey <- function(x, saved) {
  entries <- unlist(lapply(saved_records(saved, "roster"), `[[`, "entries"), recursive = FALSE)
  game <- stats::setNames(
    vapply(entries, function(e) e$jersey %||% NA_character_, character(1)),
    vapply(entries, function(e) as.character(e$playerId), character(1))
  )
  profile <- athlete_values(saved, "jersey")
  id <- as.character(x$athlete_id)
  expect_identical(x$jersey, unname(dplyr::coalesce(game[id], as.character(profile[id]))))
}

test_that("WNBA players without a birthplace are not dropped", {
  # 5 of the 24 players have an empty birthplace, which used to remove them silently
  saved <- local_game_roster("wnba_400445822")
  empty <- vapply(saved_records(saved, "athletes"), function(a) length(a$birthPlace) == 0L, logical(1))
  expect_equal(c(length(empty), sum(empty)), c(24L, 5L))

  expect_no_message(x <- espn_wnba_game_rosters(game_id = 400445822))
  expect_s3_class(x, "wehoop_data")
  expect_equal(nrow(x), 24L)
  expect_true("Tamika Catchings" %in% x$full_name)
  expect_documented_types(x, columns_of("espn_wnba_game_rosters"))
  expect_athlete_column(x, "birth_place_city", saved, c("birthPlace", "city"))
  expect_athlete_column(x, "years", saved, c("experience", "years"))
  expect_jersey(x, saved)
})

test_that("a WNBA team without a color, guid or logos keeps its names in their columns", {
  saved <- local_game_roster("wnba_220820004")
  teams <- saved_records(saved, "teams")
  expect_true(any(vapply(teams, function(t) is.null(t$color) && length(t$logos) == 0L, logical(1))))

  expect_no_message(x <- espn_wnba_game_rosters(game_id = 220820004))
  expect_equal(nrow(x), 22L)
  expect_documented_types(x, columns_of("espn_wnba_game_rosters"))
  for (team in teams) {
    rows <- x[x$team_id == as.integer(team$id), ]
    expect_gt(nrow(rows), 0L)
    expect_identical(unique(rows$team_display_name), team$displayName)
    expect_identical(unique(rows$team_abbreviation), team$abbreviation)
    expect_identical(unique(rows$team_color), team$color %||% NA_character_)
    expect_identical(unique(rows$team_is_active), team$isActive)
  }
})

test_that("a women's college player without an ESPN profile is left out with a warning", {
  saved <- local_game_roster("wbb_303550183")
  expect_warning(x <- espn_wbb_game_rosters(game_id = 303550183), "Left out 1 player .*13759")
  expect_equal(nrow(x), 9L)
  expect_documented_types(x, columns_of("espn_wbb_game_rosters"))
  expect_athlete_column(x, "full_name", saved, "fullName")
  expect_athlete_column(x, "experience_years", saved, c("experience", "years"))
  expect_jersey(x, saved)
})

test_that("a game without a roster at ESPN is empty and says why", {
  saved <- local_game_roster("wbb_223550202")
  expect_true(any(vapply(saved, function(x) x$status == 404L, logical(1))))
  expect_message(x <- espn_wbb_game_rosters(game_id = 223550202), "404")
  expect_equal(NROW(x), 0L)
})

test_that("a refused request is reported, not returned as a short roster", {
  local_game_roster("wnba_400445822", override = c("/athletes/" = 403L))
  expect_message(x <- espn_wnba_game_rosters(game_id = 400445822), "403")
  expect_equal(NROW(x), 0L)
})

test_that("the column list is the help page's table", {
  rd <- tryCatch(tools::Rd_db("wehoop"), error = function(e) list())
  if (length(rd) == 0L) rd <- tools::Rd_db(dir = test_path("..", ".."))
  for (fn in names(wehoop:::.espn_game_roster_columns)) {
    page <- Filter(function(x) grepl(paste0("\\alias{", fn, "}"), paste(as.character(x), collapse = ""), fixed = TRUE), rd)
    expect_length(page, 1L)
    lines <- strsplit(paste(as.character(page[[1]]), collapse = ""), "\n", fixed = TRUE)[[1]]
    cells <- regmatches(lines, regexec("^\\s*([a-z0-9_]+)\\s*\\\\tab\\s*([a-z]+)", lines))
    documented <- vapply(Filter(length, cells), function(x) paste(x[[2]], x[[3]]), character(1))
    columns <- columns_of(fn)
    # the page documents several functions: the list must be one unbroken run of it
    starts <- which(documented == paste(names(columns)[[1]], columns[[1]]))
    run <- vapply(starts, function(i) {
      identical(documented[seq(i, length.out = length(columns))], paste(names(columns), columns))
    }, logical(1))
    expect_true(any(run), info = fn)
  }
})
