# **Fit a Ridge-Regression RAPM Model from WNBA Possession Data**

**Fit a Ridge-Regression RAPM Model from WNBA Possession Data**

**Fit a Ridge-Regression RAPM Model from WNBA Possession Data**

## Usage

``` r
wnba_rapm(possessions, alpha = NULL, ...)
```

## Arguments

- possessions:

  A possession-level stint matrix as produced by
  [`wnba_possession_lineups()`](https://wehoop.sportsdataverse.org/reference/wnba_possession_lineups.md),
  with columns `off_player_1` through `off_player_5`, `def_player_1`
  through `def_player_5` (integer WNBA Stats person IDs), and `points`
  (numeric, points scored on that possession).

- alpha:

  Ridge penalty to fit at, a single positive number. `NULL` (the
  default) picks one for these possessions by cross-validation, so the
  scale of the ratings changes from one set of possessions to the next.
  sportsdataverse-py uses one fixed penalty for every season, about
  `1930.7` for the WNBA: pass it to compare seasons, or to match its
  ratings.

- ...:

  Reserved for future keyword arguments (currently ignored).

## Value

Returns a `data.frame` with one row per player:

|  |  |  |
|----|----|----|
| col_name | types | description |
| player_id | integer | WNBA Stats person ID. Rows are sorted ascending by player_id. |
| o_rapm | numeric | Offensive RAPM (per-100-possession points added on offense). Positive = better offensive player. |
| d_rapm | numeric | Defensive RAPM (per-100-possession points saved on defense). Positive = better defensive player (sign is flipped so good defense is positive). |
| rapm | numeric | Total RAPM = o_rapm + d_rapm. Positive = net positive impact. |
| off_poss | integer | Number of possessions the player appeared on offense. |
| def_poss | integer | Number of possessions the player appeared on defense. |

Returns a 0-row frame with the same schema when input is empty or all
possessions have NA lineup cells (never-raise).

**Note:** RAPM is expressed in per-100-possession units. A **full
season** of possessions (~3,000-5,000) is needed for statistically
meaningful estimates. Results from a single game (~120-200 possessions)
are highly unstable and are provided here for pipeline illustration
only.

Values are relative to average: an unpenalized intercept absorbs the
mean points per possession, and every player's coefficient gets the same
ridge penalty (glmnet `standardize = FALSE`), so `o_rapm` and `d_rapm`
each sum to 0 across players. Possession-weighted means are usually near
0 but are not guaranteed to be. Every possession has five offensive and
five defensive players, so the data do not pin down the absolute level
of `o_rapm`, `d_rapm` or `rapm`; that level is a convention of the ridge
fit. What the data identify are differences between players, to the
extent the lineups separate them.

sportsdataverse-py fits the same model with a different default penalty:
this function chooses one by cross-validation, sportsdataverse-py uses a
fixed one. At the same `alpha` the two return the same ratings.

Results are **deterministic**: the cross-validation uses fixed,
construction-based folds (not random), so repeated calls on the same
possessions return identical output with no need to set a seed.

## See also

Other WNBA Lineup Functions:
[`wnba_gamerotation()`](https://wehoop.sportsdataverse.org/reference/wnba_gamerotation.md),
[`wnba_leaguedashlineups()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashlineups.md),
[`wnba_leaguelineupviz()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguelineupviz.md),
[`wnba_possession_lineups()`](https://wehoop.sportsdataverse.org/reference/wnba_possession_lineups.md),
[`wnba_shot_zones()`](https://wehoop.sportsdataverse.org/reference/wnba_shot_zones.md),
[`wnba_shotchartlineupdetail()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartlineupdetail.md),
[`wnba_teamdashlineups()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdashlineups.md)

## Author

Saiem Gilani
