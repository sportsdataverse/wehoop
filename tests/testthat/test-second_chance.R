### Parity oracle for sportsdataverse-py's second-chance stats:
###   sportsdataverse/nba/nba_second_chance.py (on nba_game_splits._split_events) ->
###   wnba_/wbb_second_chance_plays(), wnba_/wbb_team_second_chance_box(),
###   wnba_/wbb_player_second_chance_box(), wnba_/wbb_team_second_chance_season(),
###   wnba_/wbb_player_second_chance_season()
###
### Inputs are real released WNBA and women's college games (and the same games
### edited one way per case); the oracles are sdv-py's output on them, keyed by
### `case` and `grp` (fixtures/second_chance/README.md and
### data-raw/parity_second_chance_oracle.py).

skip_on_cran()
skip_if_no_fixtures("second_chance")

sc_path <- function(...) testthat::test_path("fixtures", "second_chance", ...)

sc_read <- function(file) as.data.frame(arrow::read_parquet(sc_path(file)))

# every column, value for value: integers and logicals identical, doubles to the last bit
# (each rate is one division, correctly rounded in both engines)
sc_expect_frame <- function(r, o, info) {
  expect_identical(names(r), names(o), info = info)
  expect_identical(nrow(r), nrow(o), info = info)
  if (nrow(r) != nrow(o)) return(invisible())
  for (col in names(o)) {
    i <- paste(info, col)
    oc <- o[[col]]
    if (inherits(oc, "integer64")) oc <- bit64::as.integer.integer64(oc)
    if (is.double(r[[col]])) {
      expect_identical(r[[col]], as.double(oc), info = i)
    } else if (is.logical(r[[col]])) {
      expect_identical(r[[col]], as.logical(oc), info = i)
    } else {
      expect_identical(r[[col]], as.integer(oc), info = i)
    }
  }
}

sc_oracle <- function(frame, case, grp) {
  o <- sc_read(paste0("sc_", frame, "_oracle.parquet"))
  o <- o[o$case == case & o$grp == grp, setdiff(names(o), c("case", "grp")), drop = FALSE]
  rownames(o) <- NULL
  o
}

sc_fn <- function(grp, what) {
  get(paste0(if (startsWith(grp, "wnba")) "wnba_" else "wbb_", what), envir = asNamespace("wehoop"))
}

test_that("the second-chance plays and boxes match sdv-py on every case, row and column", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  cases <- sc_read("sc_cases.parquet")
  expect_setequal(unique(cases$case), c(
    "released", "no_points_attempted", "legacy_xy", "no_passer", "mid_game", "shuffled",
    "reflagged", "period_clock", "heave", "no_offense", "nulls", "empty"
  ))
  for (k in seq_len(nrow(cases))) {
    case <- cases$case[[k]]
    grp <- cases$grp[[k]]
    info <- paste(case, grp)
    pbp <- sc_read(paste0("pbp_", case, "_", grp, ".parquet"))
    box <- sc_read(paste0("player_box_", grp, ".parquet"))

    plays <- sc_fn(grp, "second_chance_plays")(pbp)
    o <- sc_oracle("plays", case, grp)
    expect_identical(o$row, seq_len(nrow(pbp)), info = info)
    added <- setdiff(names(o), "row")
    sc_expect_frame(as.data.frame(plays)[, added, drop = FALSE], o[, added, drop = FALSE], paste(info, "plays"))
    # every input column comes back unchanged, in place, the flags after it
    kept <- setdiff(names(pbp), added)
    expect_identical(names(plays), c(kept, added), info = info)
    expect_identical(as.data.frame(plays)[, kept, drop = FALSE], pbp[, kept, drop = FALSE], info = info)

    sc_expect_frame(sc_fn(grp, "team_second_chance_box")(pbp), sc_oracle("team_box", case, grp), paste(info, "team"))

    if (cases$player_error[[k]]) {
      expect_error(sc_fn(grp, "player_second_chance_box")(pbp, box), "athlete_id_2", info = info)
    } else {
      sc_expect_frame(
        sc_fn(grp, "player_second_chance_box")(pbp, box), sc_oracle("player_box", case, grp),
        paste(info, "player")
      )
      sc_expect_frame(
        sc_fn(grp, "player_second_chance_box")(pbp), sc_oracle("player_nobox", case, grp),
        paste(info, "player, no box")
      )
    }
  }
})

test_that("the season sums match sdv-py, a game without its points leaving the share NA", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  for (case in c("released", "one_game_no_points", "no_points", "season_na")) {
    input <- sc_read(paste0("season_team_", case, "_input.parquet"))
    expect_identical("points" %in% names(input), case != "no_points")
    sc_expect_frame(
      wnba_team_second_chance_season(input), sc_oracle("team_season", case, "all"), paste(case, "team season")
    )
    expect_identical(wbb_team_second_chance_season(input), wnba_team_second_chance_season(input))
  }
  input <- sc_read("season_player_released_input.parquet")
  sc_expect_frame(
    wnba_player_second_chance_season(input), sc_oracle("player_season", "released", "all"), "player season"
  )
  expect_identical(wbb_player_second_chance_season(input), wnba_player_second_chance_season(input))
})

test_that("the R boxes chain into the season sums as sdv-py's do", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  team_in <- sc_read("season_team_released_input.parquet")
  games <- unique(team_in[, c("game_id", "team_id", "season", "season_type", "points")])
  boxes <- do.call(rbind, lapply(c("wnba", "wbb", "wbb15", "wnba25", "wbb26"), function(grp) {
    as.data.frame(sc_fn(grp, "team_second_chance_box")(sc_read(paste0("pbp_released_", grp, ".parquet"))))
  }))
  joined <- merge(boxes, games, by = c("game_id", "team_id"), sort = FALSE)
  sc_expect_frame(wnba_team_second_chance_season(joined), sc_oracle("team_season", "released", "all"), "chained")
})

test_that("the counts hold the spec's identities on every released game", {
  skip_if_not_installed("arrow")
  for (grp in c("wnba", "wbb", "wbb15", "wnba25", "wbb26")) {
    pbp <- sc_read(paste0("pbp_released_", grp, ".parquet"))
    team <- sc_fn(grp, "team_second_chance_box")(pbp)
    flags <- sc_fn(grp, "second_chance_plays")(pbp)
    # I5: the play points of the window add up to the team's event points
    pts <- stats::aggregate(sc_play_pts ~ game_id + offense_team_id, data = flags, FUN = sum)
    m <- merge(team, pts, by.x = c("game_id", "team_id"), by.y = c("game_id", "offense_team_id"), all.x = TRUE)
    m$sc_play_pts[is.na(m$sc_play_pts)] <- 0L
    expect_identical(as.integer(m$sc_play_pts), m$sc_fg_pts + m$sc_ft_pts, info = grp)
    expect_true(all(team$sc_fgm <= team$sc_fga & team$sc_fg3m <= team$sc_fg3a & team$sc_ast <= team$sc_fgm), info = grp)
    # the opponent columns are the other row of the game
    expect_identical(team$opp_sc_pts, team$sc_pts[match(paste(team$game_id, team$opp_team_id), paste(team$game_id, team$team_id))])
  }
})

test_that("a free throw names the offense by its play type, and a possession ends with its period", {
  skip_if_not_installed("arrow")
  # WBB 401700527 marks every free throw shooting_play false: a trip changes the
  # offense and the dead-ball rebound between two free throws opens no window
  # (sdv-py #1430: 338 sc_poss 10 and sc_pts 15, 2348 10 and 10; 11 / 16 and
  # 11 / 13 when those free throws named no offense)
  pbp <- sc_read("pbp_released_wbb.parquet")
  g <- pbp[pbp$game_id == 401700527, , drop = FALSE]
  expect_false(any(g$shooting_play[grepl("free ?throw", g$type_text, ignore.case = TRUE)] %in% TRUE))
  team <- as.data.frame(wbb_team_second_chance_box(g))
  team <- team[order(team$team_id), c("team_id", "sc_poss", "sc_pts")]
  expect_identical(team$sc_poss, c(10L, 10L))
  expect_identical(team$sc_pts[team$team_id == 338L], 15L)
  expect_identical(team$sc_pts[team$team_id == 2348L], 10L)
  # no possession spans two periods (the plays before a period's first play that
  # names an offense used to carry the last period's possession)
  for (grp in c("wnba", "wbb", "wbb15", "wnba25", "wbb26")) {
    p <- as.data.frame(sc_fn(grp, "second_chance_plays")(sc_read(paste0("pbp_released_", grp, ".parquet"))))
    p <- p[!is.na(p$possession_number) & !is.na(p$period_number), , drop = FALSE]
    periods <- tapply(p$period_number, paste(p$game_id, p$possession_number), function(x) length(unique(x)))
    expect_true(all(periods == 1L), info = grp)
  }
})

test_that("a supplied player box with no rows is an empty roster, and a fractional season key stops", {
  skip_if_not_installed("arrow")
  pbp <- sc_read("pbp_released_wnba.parquet")
  box <- sc_read("player_box_wnba.parquet")
  one <- pbp[pbp$game_id == pbp$game_id[1], , drop = FALSE]
  expect_identical(nrow(wnba_player_second_chance_box(one, box[0, , drop = FALSE])), 0L)
  expect_identical(nrow(wnba_player_second_chance_box(one, box[box$game_id != pbp$game_id[1], , drop = FALSE])), 0L)
  expect_gt(nrow(wnba_player_second_chance_box(one)), 0L)
  input <- sc_read("season_team_released_input.parquet")
  whole <- input
  whole$season_type <- as.double(whole$season_type)
  expect_identical(wnba_team_second_chance_season(whole), wnba_team_second_chance_season(input))
  frac <- whole
  frac$season_type[1] <- 2.5
  expect_error(wnba_team_second_chance_season(frac), "season_type.*whole number")
  frac$season_type <- as.character(whole$season_type)
  frac$season_type[1] <- "2.5"
  expect_error(wnba_team_second_chance_season(frac), "season_type.*whole number")
  frac$season_type <- NaN
  expect_error(wnba_team_second_chance_season(frac), "season_type.*whole number")
  frac$season_type <- "regular"
  expect_error(wnba_team_second_chance_season(frac), "season_type.*whole number")
  frac$season_type <- paste0(whole$season_type, ".0")
  expect_identical(wnba_team_second_chance_season(frac), wnba_team_second_chance_season(input))
  pin <- sc_read("season_player_released_input.parquet")
  pin$season <- as.double(pin$season) + 0.5
  expect_error(wnba_player_second_chance_season(pin), "season.*whole number")
})

test_that("zero plays give the documented zero-row frames", {
  skip_if_not_installed("arrow")
  pbp <- sc_read("pbp_empty_wbb.parquet")
  expect_identical(nrow(wbb_team_second_chance_box(pbp)), 0L)
  expect_identical(nrow(wbb_player_second_chance_box(pbp)), 0L)
  expect_named(wbb_team_second_chance_box(pbp), names(sc_oracle("team_box", "released", "wbb")))
  expect_identical(nrow(wbb_second_chance_plays(pbp)), 0L)
  expect_named(wbb_player_second_chance_box(pbp), names(sc_oracle("player_box", "released", "wbb")))
  expect_named(wbb_second_chance_plays(pbp), c(names(pbp), names(sc_oracle("plays", "released", "wbb"))[-1]))
  team_season <- wbb_team_second_chance_season(sc_read("season_team_released_input.parquet")[0, ])
  expect_named(team_season, names(sc_oracle("team_season", "released", "all")))
  expect_identical(nrow(team_season), 0L)
  player_season <- wbb_player_second_chance_season(sc_read("season_player_released_input.parquet")[0, ])
  expect_named(player_season, names(sc_oracle("player_season", "released", "all")))
})

test_that("the nulls case still changes the count against the released game", {
  skip_if_not_installed("arrow")
  released <- sc_read("pbp_released_wnba.parquet")
  rows <- which(released$game_id == 401620226)
  r <- sc_oracle("plays", "released", "wnba")[rows, ]
  n <- sc_oracle("plays", "nulls", "wnba")
  for (col in c("offense_team_id", "chance_number", "possession_number")) {
    expect_false(identical(r[[col]], n[[col]]), info = col)
  }
  rt <- sc_oracle("team_box", "released", "wnba")
  rt <- rt[rt$game_id == 401620226, ]
  nt <- sc_oracle("team_box", "nulls", "wnba")
  expect_false(identical(rt$sc_pts, nt$sc_pts))
  expect_false(identical(rt$sc_poss, nt$sc_poss))
})

test_that("integer64, factor and data.table inputs count as the plain frame does", {
  skip_if_not_installed("arrow")
  skip_if_not_installed("bit64")
  skip_if_not_installed("data.table")
  pbp <- sc_read("pbp_released_wbb.parquet")
  box <- sc_read("player_box_wbb.parquet")
  want_team <- wbb_team_second_chance_box(pbp)
  want_player <- wbb_player_second_chance_box(pbp, box)
  ids <- c("game_id", "team_id", "home_team_id", "away_team_id", "athlete_id_1", "athlete_id_2")
  as64 <- pbp
  for (col in ids) as64[[col]] <- bit64::as.integer64(as64[[col]])
  as64$game_play_number <- bit64::as.integer64(as64$game_play_number)
  expect_identical(wbb_team_second_chance_box(as64), want_team)
  expect_identical(wbb_player_second_chance_box(as64, box), want_player)
  fac <- pbp
  for (col in ids) fac[[col]] <- factor(fac[[col]])
  expect_identical(wbb_team_second_chance_box(fac), want_team)
  fac_box <- box
  for (col in c("game_id", "team_id", "athlete_id")) fac_box[[col]] <- factor(fac_box[[col]])
  expect_identical(wbb_player_second_chance_box(fac, fac_box), want_player)
  expect_identical(wbb_team_second_chance_box(data.table::as.data.table(pbp)), want_team)
  expect_identical(
    wbb_player_second_chance_box(data.table::as.data.table(pbp), data.table::as.data.table(box)), want_player
  )
})

test_that("plays without a game_id are left out, with one warning", {
  skip_if_not_installed("arrow")
  pbp <- sc_read("pbp_released_wnba.parquet")
  gone <- pbp$game_id == 401620350
  na_id <- pbp
  na_id$game_id[gone] <- NA
  want <- wnba_team_second_chance_box(pbp[!gone, ])
  expect_warning(got <- wnba_team_second_chance_box(na_id), "left out 344 plays without a")
  expect_identical(got, want)
  expect_warning(flags <- wnba_second_chance_plays(na_id), "without a")
  expect_true(all(is.na(flags$possession_number[gone])))
  expect_identical(flags[!gone, ], wnba_second_chance_plays(pbp[!gone, ]))
})

test_that("a game_play_number that is not a number warns and sorts first", {
  skip_if_not_installed("arrow")
  pbp <- sc_read("pbp_released_wnba.parquet")
  pbp$game_play_number <- as.character(pbp$game_play_number)
  pbp$game_play_number[pbp$game_id == 401620350 & pbp$game_play_number == "5"] <- "five"
  expect_warning(wnba_team_second_chance_box(pbp), "1 .*game_play_number.* value is not a number")
})
