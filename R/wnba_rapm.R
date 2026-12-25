# ---------------------------------------------------------------------------
# WNBA RAPM — Regularized Adjusted Plus-Minus
#
# Mirror of hoopR/R/nba_rapm.R — identical internal logic (RAPM is
# league-agnostic: it operates purely on a possessions frame with
# off_player_1..5 / def_player_1..5 / points columns).
# Only the public function name changes: nba_rapm → wnba_rapm.
# ---------------------------------------------------------------------------

# Schema for the 0-row empty sentinel (6 columns, correct types).
# Routed through the standard wehoop pipeline so the empty return also
# carries the wehoop_data class and attributes.
.rapm_empty_frame <- function() {
  data.frame(
    player_id = integer(0),
    o_rapm    = numeric(0),
    d_rapm    = numeric(0),
    rapm      = numeric(0),
    off_poss  = integer(0),
    def_poss  = integer(0)
  ) |>
    dplyr::as_tibble() |>
    janitor::clean_names() |>
    make_wehoop_data("WNBA RAPM", Sys.time())
}

# Ridge coefficients of y on X at one penalty, solved exactly: minimizes
# sum((y - b0 - X b)^2) + alpha * sum(b^2) with b0 unpenalized (the X'X is
# centred instead). The same solve, on the same penalty scale, as
# sportsdataverse-py's ridge_rapm_coef(); glmnet's lambda is on another scale
# (it divides by n and by the sd of y).
.ridge_rapm_coef <- function(X, y, alpha) {
  n    <- nrow(X)
  mu   <- Matrix::colSums(X) / n
  gram <- as.matrix(Matrix::crossprod(X)) - n * tcrossprod(mu)
  # below this the penalty is lost to rounding and the matrix stays singular
  if (alpha <= max(diag(gram)) * ncol(gram) * .Machine$double.eps) {
    cli::cli_abort("{.arg alpha} is too small to fit these possessions; try a larger one.")
  }
  diag(gram) <- diag(gram) + alpha
  rhs  <- as.numeric(Matrix::crossprod(X, y)) - n * mu * mean(y)
  unname(solve(gram, rhs))
}

#' **Fit a Ridge-Regression RAPM Model from WNBA Possession Data**
#' @name wnba_rapm
NULL
#' @title
#' **Fit a Ridge-Regression RAPM Model from WNBA Possession Data**
#' @rdname wnba_rapm
#' @author Saiem Gilani
#' @param possessions A possession-level stint matrix as produced by
#'   \code{wnba_possession_lineups()}, with columns \code{off_player_1} through
#'   \code{off_player_5}, \code{def_player_1} through \code{def_player_5}
#'   (integer WNBA Stats person IDs), and \code{points} (numeric, points scored
#'   on that possession).
#' @param alpha Ridge penalty to fit at, a single positive number. `NULL` (the
#'   default) picks one for these possessions by cross-validation, so the scale
#'   of the ratings changes from one set of possessions to the next.
#'   sportsdataverse-py uses one fixed penalty for every season, about `1930.7`
#'   for the WNBA: pass it to compare seasons, or to match its ratings.
#' @param ... Reserved for future keyword arguments (currently ignored).
#' @return Returns a \code{data.frame} with one row per player:
#'
#'    |col_name   |types   |description                                                                                                                                   |
#'    |:----------|:-------|:---------------------------------------------------------------------------------------------------------------------------------------------|
#'    |player_id  |integer |WNBA Stats person ID. Rows are sorted ascending by player_id.                                                                                |
#'    |o_rapm     |numeric |Offensive RAPM (per-100-possession points added on offense). Positive = better offensive player.                                              |
#'    |d_rapm     |numeric |Defensive RAPM (per-100-possession points saved on defense). Positive = better defensive player (sign is flipped so good defense is positive).|
#'    |rapm       |numeric |Total RAPM = o_rapm + d_rapm. Positive = net positive impact.                                                                                |
#'    |off_poss   |integer |Number of possessions the player appeared on offense.                                                                                        |
#'    |def_poss   |integer |Number of possessions the player appeared on defense.                                                                                        |
#'
#'   Returns a 0-row frame with the same schema when input is empty or all
#'   possessions have NA lineup cells (never-raise).
#'
#'   **Note:** RAPM is expressed in per-100-possession units. A **full season**
#'   of possessions (~3,000-5,000) is needed for statistically meaningful
#'   estimates. Results from a single game (~120-200 possessions) are highly
#'   unstable and are provided here for pipeline illustration only.
#'
#'   Values are relative to average: an unpenalized intercept absorbs the mean
#'   points per possession, and every player's coefficient gets the same ridge
#'   penalty (glmnet `standardize = FALSE`), so `o_rapm` and `d_rapm` each sum
#'   to 0 across players. Possession-weighted means are usually near 0 but are
#'   not guaranteed to be. Every possession has five offensive and five
#'   defensive players, so the data do not pin down the absolute level of
#'   `o_rapm`, `d_rapm` or `rapm`; that level is a convention of the ridge
#'   fit. What the data identify are differences between players, to the
#'   extent the lineups separate them.
#'
#'   sportsdataverse-py fits the same model with a different default penalty:
#'   this function chooses one by cross-validation, sportsdataverse-py uses a
#'   fixed one. At the same `alpha` the two return the same ratings.
#'
#'   Results are **deterministic**: the cross-validation uses fixed,
#'   construction-based folds (not random), so repeated calls on the same
#'   possessions return identical output with no need to set a seed.
#' @keywords WNBA Lineup Functions
#' @family WNBA Lineup Functions
#' @export
wnba_rapm <- function(possessions, alpha = NULL, ...) {
  if (!is.null(alpha) &&
      !(is.numeric(alpha) && length(alpha) == 1L && is.finite(alpha) && alpha > 0)) {
    cli::cli_abort("{.arg alpha} must be `NULL` or a single positive number.")
  }
  # A fixed penalty is solved directly; only the cross-validated fit needs glmnet.
  rlang::check_installed(
    c(if (is.null(alpha)) "glmnet", "Matrix"),
    reason = "to fit RAPM"
  )
  # Build sparse design (handles empty / all-NA → 0-player sentinel)
  des <- .build_rapm_design(possessions)

  P          <- length(des$player_ids)
  player_ids <- des$player_ids

  # Empty design → 0-row frame with correct schema (never-raise)
  if (P == 0L) {
    return(.rapm_empty_frame())
  }

  X <- des$X
  y <- des$y

  # Possession counts = column sums of the design matrix
  cs       <- Matrix::colSums(X)
  off_poss <- as.integer(cs[seq_len(P)])
  def_poss <- as.integer(cs[seq(P + 1L, 2L * P)])

  # Ridge regression: alpha = 0, CV selects lambda.min.
  #   * The unpenalized intercept absorbs league-average points per
  #     possession; without it the ridge pushes that mean into the player
  #     coefficients (O shifted up, D down).
  #   * standardize = FALSE puts the same penalty on every player's raw
  #     coefficient (Sill 2010; Evolving-Hockey's glmnet RAPM). glmnet's
  #     default standardizes each 0/1 column, which scales a player's raw
  #     penalty by p(1 - p) of their playing-time share p, so rarely used
  #     players are penalized least.
  # Deterministic CV folds (no RNG dependence): assign every k-th possession
  # to a different fold so consecutive possessions are spread across folds.
  # This makes wnba_rapm() reproducible by construction — identical output on
  # every call without the caller needing set.seed().
  n  <- nrow(X)
  nf <- min(10L, n)                           # 10-fold, or fewer if tiny n

  # No player column correlates with the centered points (this includes
  # constant points): every ridge solution is exactly 0, and glmnet errors
  # here (NaN lambda path, or "y is constant"), so return 0 directly.
  foldid <- ((seq_len(n) - 1L) %% nf) + 1L
  # cv.glmnet also errors if any training fold has no signal (e.g. one
  # scoring possession, or the only distinct lineup held out), even when
  # the full input has signal.
  no_signal_fold <- vapply(seq_len(nf), function(k) {
    tr <- foldid != k
    !any(tr) || .rapm_no_signal(X[tr, , drop = FALSE], y[tr])
  }, logical(1))

  if (!is.null(alpha)) {
    coef <- .ridge_rapm_coef(X, y, alpha)
  } else if (.rapm_no_signal(X, y)) {
    coef <- numeric(2L * P)
  } else if (n < 3L || any(no_signal_fold)) {
    # cv.glmnet requires at least 3 rows (one per fold minimum) and
    # training folds with signal; use a fixed lambda instead.
    fit0 <- glmnet::glmnet(X, y, alpha = 0, standardize = FALSE, lambda = 0.1)
    coef <- as.numeric(stats::coef(fit0))[-1L]
  } else {
    fit    <- glmnet::cv.glmnet(X, y, alpha = 0, standardize = FALSE,
                                foldid = foldid)

    # Extract coefficient vector at lambda.min (length 1 + 2P from glmnet;
    # position 1 is the intercept).
    # Use stats::coef S3 dispatch — glmnet registers coef.cv.glmnet internally.
    cf   <- as.numeric(stats::coef(fit, s = "lambda.min"))
    coef <- cf[-1L]  # drop intercept slot → length 2P
  }

  # Sign conventions (matches Python nba_rapm / hoopR nba_rapm):
  #   o_rapm = coef[1..P]      * 100
  #   d_rapm = -coef[P+1..2P] * 100   (negate: good defender reduces pts)
  #   rapm   = o_rapm + d_rapm
  o_rapm <- coef[seq_len(P)]          * 100
  d_rapm <- -coef[seq(P + 1L, 2L * P)] * 100
  rapm   <- o_rapm + d_rapm

  # Assemble output sorted by player_id
  ord <- order(player_ids)
  data.frame(
    player_id = player_ids[ord],
    o_rapm    = o_rapm[ord],
    d_rapm    = d_rapm[ord],
    rapm      = rapm[ord],
    off_poss  = off_poss[ord],
    def_poss  = def_poss[ord],
    stringsAsFactors = FALSE
  ) |>
    dplyr::as_tibble() |>
    janitor::clean_names() |>
    make_wehoop_data("WNBA RAPM", Sys.time())
}

# TRUE when no column of X correlates with the centered points (this includes
# constant points): every ridge solution is then exactly 0. The tolerance
# scales with the centered points, so adding a constant to every possession
# cannot turn real signal into zeros.
.rapm_no_signal <- function(X, y) {
  yc <- y - mean(y)
  max(abs(Matrix::crossprod(X, yc))) <=
    sqrt(.Machine$double.eps) * max(1, sum(abs(yc)))
}

# Column name vectors (mirrors Python _OFF / _DEF)
.RAPM_OFF_COLS <- paste0("off_player_", 1:5)
.RAPM_DEF_COLS <- paste0("def_player_", 1:5)
.RAPM_LINEUP_COLS <- c(.RAPM_OFF_COLS, .RAPM_DEF_COLS)


#' Build a sparse RAPM design matrix from a possession data frame.
#'
#' Internal helper.  Column layout:
#'   * cols 1..P   -- offense indicator: 1 when player_ids\[i\] was on offense.
#'   * cols P+1..2P -- defense indicator: 1 when player_ids\[i\] was on defense.
#'
#' Possessions with any NA in the 10 lineup cells, or with missing or
#' non-finite points, are silently dropped (never-raise; a partial lineup is
#' unreliable for RAPM, and glmnet cannot fit a missing response).
#'
#' @param possessions data.frame with columns off_player_1..5,
#'   def_player_1..5 (integer player ids) and points (numeric).
#' @return A named list with:
#'   * `X` -- `Matrix::dgCMatrix` of shape (n_poss, 2P).
#'   * `y` -- numeric vector of length n_poss (possession points).
#'   * `player_ids` -- integer vector of length P: sorted distinct player ids.
#' @noRd
.build_rapm_design <- function(possessions) {
  # Empty frame → return 0×0 sparse matrix + empty vectors (never-raise)
  if (nrow(possessions) == 0L) {
    return(list(
      X          = Matrix::sparseMatrix(i = integer(0), j = integer(0),
                                        dims = c(0L, 0L)),
      y          = numeric(0),
      player_ids = integer(0)
    ))
  }

  # Drop possessions with any NA in the 10 lineup cells (never inject a
  # phantom id — mirrors Python possessions.drop_nulls(subset=_OFF + _DEF))
  lineup_mat <- as.matrix(possessions[, .RAPM_LINEUP_COLS])
  complete   <- rowSums(is.na(lineup_mat)) == 0L &
    is.finite(as.numeric(possessions[["points"]]))
  possessions <- possessions[complete, , drop = FALSE]

  if (nrow(possessions) == 0L) {
    return(list(
      X          = Matrix::sparseMatrix(i = integer(0), j = integer(0),
                                        dims = c(0L, 0L)),
      y          = numeric(0),
      player_ids = integer(0)
    ))
  }

  # Rebuild lineup matrix after drop
  lineup_mat <- as.matrix(possessions[, .RAPM_LINEUP_COLS])
  off_mat    <- lineup_mat[, 1:5,  drop = FALSE]  # cols 1-5  = offense
  def_mat    <- lineup_mat[, 6:10, drop = FALSE]  # cols 6-10 = defense

  # Sorted distinct player ids across all 10 lineup slots
  all_ids    <- as.integer(lineup_mat)
  player_ids <- sort(unique(all_ids[!is.na(all_ids)]))
  P          <- length(player_ids)
  n          <- nrow(possessions)

  # Vectorized dense mapping: player_id -> 1-based column position (1..P).
  # match() is O(P) and safe regardless of the numeric magnitude of WNBA
  # person_ids — no max(player_ids)+1 allocation needed.
  #
  # off_mat is n×5 (column-major in R); as.vector() reads column-major,
  # so the row index that repeats 1..n five times is rep(seq_len(n), 5L).
  # def_mat same shape → defense cols are P + match(id, player_ids).
  off_col <- match(as.integer(as.vector(off_mat)), player_ids)
  def_col <- P + match(as.integer(as.vector(def_mat)), player_ids)

  row_off <- rep(seq_len(n), times = 5L)
  row_def <- rep(seq_len(n), times = 5L)

  row_idx <- c(row_off, row_def)
  col_idx <- c(off_col, def_col)

  X <- Matrix::sparseMatrix(
    i    = row_idx,
    j    = col_idx,
    x    = 1.0,
    dims = c(n, 2L * P)
  )

  y <- as.numeric(possessions[["points"]])

  list(X = X, y = y, player_ids = player_ids)
}
