# **Load wehoop WNBA Stats team strength**

Loads one row per team per season, regular season only, with
possession-adjusted offensive, defensive and net ratings (a ridge
regression with a home-court term), strength of schedule (`sos`) and of
victory (`sov`), raw ratings, pace and the four factors for and against.
Every metric has three companions: `_rank` (1 = best), `_pct`
(percentile) and `_n` (its sample size). Built from the WNBA Stats
possessions and schedules with sportsdataverse-py's
`wnba_team_strength()` and published to the `wnba_stats_team_strength`
release tag. `team_id` joins the other WNBA Stats loaders.

## Usage

``` r
load_wnba_stats_team_strength(
  seasons = most_recent_wnba_stats_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wnba_stats_team_strength>

## Arguments

- seasons:

  A vector of 4-digit years associated with given WNBA seasons.
  Published coverage runs 1997 through the most recent season, with no
  gaps. Pass `seasons = TRUE` for every published season. (Min: 1997)

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the team strength data table within the database

## Value

Returns a `wehoop_data` tibble with one row per team and season.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | WNBA season (its calendar year). |
| team_id | integer | stats.nba.com team id (the 10-digit franchise id). |
| games | integer | Games with at least one possession in the season (from the possession release). |
| wins | integer | Wins in the season type's completed games (the schedule's final scores). |
| losses | integer | Losses in the season type's completed games. |
| poss | integer | Offensive possessions in the season, counted from possession rows. |
| opp_poss | integer | Defensive possessions in the season (the opponents' offensive possessions). |
| pts | integer | Points scored on the team's offensive possessions in the season. Counted from each possession's made shots and free throws. |
| opp_pts | integer | Points allowed on the team's defensive possessions in the season. |
| adj_off_rtg | numeric | Adjusted offensive rating: points per 100 possessions against an average defense on a neutral court. The ridge intercept plus the team's offense coefficient (points per 100 on each possession on offense, defense and home terms; penalty RIDGE_LAMBDA). |
| adj_def_rtg | numeric | Adjusted defensive rating: points allowed per 100 possessions against an average offense on a neutral court. The ridge intercept plus the team's defense coefficient; lower is better. |
| adj_net_rtg | numeric | Adjusted net rating: adj_off_rtg minus adj_def_rtg. |
| sos | numeric | Strength of schedule: the mean adj_net_rtg of the opponents of the team's completed games, one weight per game (an opponent met four times counts four times). |
| sov | numeric | Strength of victory: the mean adj_net_rtg of the opponents the team beat, one weight per win; `NA` with no win. |
| off_rtg | numeric | Offensive rating: points scored per 100 offensive possessions. |
| def_rtg | numeric | Defensive rating: points allowed per 100 defensive possessions. |
| net_rtg | numeric | Net rating: off_rtg minus def_rtg. |
| pace | numeric | Pace: possessions per 40 minutes, the mean of poss and opp_poss over the game clock those possessions used. |
| efg_pct | numeric | Effective field-goal percentage, (FGM + 0.5 \* 3PM) / FGA, as a fraction. |
| tov_pct | numeric | Turnovers per offensive possession, as a fraction. |
| orb_pct | numeric | Offensive rebound rate: offensive rebounds over offensive-rebound chances (own OREB plus the defense's DREB), as a fraction. |
| ft_rate | numeric | Free-throw rate, FTA / FGA. |
| opp_efg_pct | numeric | Opponents' effective field-goal percentage, (FGM + 0.5 \* 3PM) / FGA, as a fraction. |
| opp_tov_pct | numeric | Opponents' turnovers per possession (turnovers forced), as a fraction. |
| opp_orb_pct | numeric | Opponents' offensive rebound rate, as a fraction (one minus the team's defensive rebound rate). |
| opp_ft_rate | numeric | Opponents' free-throw rate, FTA / FGA. |
| adj_off_rtg_rank | numeric | Rank of adj_off_rtg within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers. |
| adj_def_rtg_rank | numeric | Rank of adj_def_rtg within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers. |
| adj_net_rtg_rank | numeric | Rank of adj_net_rtg within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers. |
| sos_rank | numeric | Rank of sos within the season (the highest value ranks 1; the hardest schedule ranks 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers. |
| sov_rank | numeric | Rank of sov within the season (the highest value ranks 1; the strongest wins rank 1; ties average), among teams that played at least half the most games any team played in the season; `NA` for a non-qualifier, an `NA` value, or fewer than five qualifiers. |
| off_rtg_rank | numeric | Rank of off_rtg within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose off_rtg_n is at least 660 offensive possessions (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| def_rtg_rank | numeric | Rank of def_rtg within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose def_rtg_n is at least 810 defensive possessions (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| net_rtg_rank | numeric | Rank of net_rtg within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose net_rtg_n is at least 840 possessions (offense plus defense) (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| pace_rank | numeric | Rank of pace within the season (the highest value ranks 1; pace has no better direction; ties average), among teams that played at least half the most games any team played in the season, whose pace_n is at least 7 games (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. An owner-accepted exception (2026-11-09), as on the unseen 2023-2025 seasons the 7-game gate is 0.33 signal, under a third, as measured by the gate's proxy (ESPN box possessions per game over whole regular seasons, not per split); this table's own pace scores 0.44 there. Pace stays ranked, as no data or source defect was found (rate_gates). |
| efg_pct_rank | numeric | Rank of efg_pct within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose efg_pct_n is at least 750 field-goal attempts (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| tov_pct_rank | numeric | Rank of tov_pct within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose tov_pct_n is at least 1,100 offensive possessions (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| orb_pct_rank | numeric | Rank of orb_pct within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose orb_pct_n is at least 220 offensive-rebound chances (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| ft_rate_rank | numeric | Rank of ft_rate within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose ft_rate_n is at least 720 field-goal attempts (the sample at which the rate is half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| opp_efg_pct_rank | numeric | Rank of opp_efg_pct within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose opp_efg_pct_n is at least 1,300 opponent field-goal attempts (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| opp_tov_pct_rank | numeric | Rank of opp_tov_pct within the season (the highest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose opp_tov_pct_n is at least 350 defensive possessions (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| opp_orb_pct_rank | numeric | Rank of opp_orb_pct within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose opp_orb_pct_n is at least 860 opponent offensive-rebound chances (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| opp_ft_rate_rank | numeric | Rank of opp_ft_rate within the season (the lowest value ranks 1; ties average), among teams that played at least half the most games any team played in the season, whose opp_ft_rate_n is at least 880 opponent field-goal attempts (the sample at which the rate was, on the fit seasons, half signal, rate_gates); `NA` for a non-qualifier, a sample under that gate, an `NA` rate, or fewer than five qualifiers. |
| adj_off_rtg_pct | numeric | Percentile of adj_off_rtg within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| adj_def_rtg_pct | numeric | Percentile of adj_def_rtg within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| adj_net_rtg_pct | numeric | Percentile of adj_net_rtg within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| sos_pct | numeric | Percentile of sos within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| sov_pct | numeric | Percentile of sov within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| off_rtg_pct | numeric | Percentile of off_rtg within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| def_rtg_pct | numeric | Percentile of def_rtg within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| net_rtg_pct | numeric | Percentile of net_rtg within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| pace_pct | numeric | Percentile of pace within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| efg_pct_pct | numeric | Percentile of efg_pct within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| tov_pct_pct | numeric | Percentile of tov_pct within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| orb_pct_pct | numeric | Percentile of orb_pct within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| ft_rate_pct | numeric | Percentile of ft_rate within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| opp_efg_pct_pct | numeric | Percentile of opp_efg_pct within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| opp_tov_pct_pct | numeric | Percentile of opp_tov_pct within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| opp_orb_pct_pct | numeric | Percentile of opp_orb_pct within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| opp_ft_rate_pct | numeric | Percentile of opp_ft_rate within the season among the same qualified teams: 100 \* (n + 1 - rank) / (n + 1), n the number ranked, so the best team is under 100 and nobody is 0; `NA` when the rank is `NA`. |
| adj_off_rtg_n | integer | Sample size of adj_off_rtg: the team's offensive possessions in the season. |
| adj_def_rtg_n | integer | Sample size of adj_def_rtg: the team's defensive possessions in the season. |
| adj_net_rtg_n | integer | Sample size of adj_net_rtg: the team's offensive plus defensive possessions in the season. |
| sos_n | integer | Sample size of sos: the completed games against a rated opponent. |
| sov_n | integer | Sample size of sov: the wins against a rated opponent. |
| off_rtg_n | integer | Sample size of off_rtg: the team's offensive possessions in the season. |
| def_rtg_n | integer | Sample size of def_rtg: the team's defensive possessions in the season. |
| net_rtg_n | integer | Sample size of net_rtg: the team's offensive plus defensive possessions in the season. |
| pace_n | integer | Sample size of pace: the game clock the season's possessions used, in regulation games (48 minutes, 40 in the WNBA and college), rounded: about the games played, overtime adding a little. |
| efg_pct_n | integer | Sample size of efg_pct: the team's field-goal attempts in the season. |
| tov_pct_n | integer | Sample size of tov_pct: the team's offensive possessions in the season. |
| orb_pct_n | integer | Sample size of orb_pct: the team's offensive-rebound chances in the season. |
| ft_rate_n | integer | Sample size of ft_rate: the team's field-goal attempts in the season. |
| opp_efg_pct_n | integer | Sample size of opp_efg_pct: the opponents' field-goal attempts in the season. |
| opp_tov_pct_n | integer | Sample size of opp_tov_pct: the team's defensive possessions in the season. |
| opp_orb_pct_n | integer | Sample size of opp_orb_pct: the opponents' offensive-rebound chances in the season. |
| opp_ft_rate_n | integer | Sample size of opp_ft_rate: the opponents' field-goal attempts in the season. |

## See also

Other WNBA Stats loader functions:
[`load_wnba_stats_game_lineups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_game_lineups.md),
[`load_wnba_stats_gravity()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_gravity.md),
[`load_wnba_stats_leaguedash()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_leaguedash.md),
[`load_wnba_stats_matchups()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_matchups.md),
[`load_wnba_stats_metric_curves()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_metric_curves.md),
[`load_wnba_stats_player_boxscores()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_player_boxscores.md),
[`load_wnba_stats_rolling_windows()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_rolling_windows.md),
[`load_wnba_stats_rosters()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_coaches.md),
[`load_wnba_stats_shot_quality()`](https://wehoop.sportsdataverse.org/reference/load_wnba_stats_shot_quality.md)

## Examples

``` r
# \donttest{
  try(load_wnba_stats_team_strength(seasons = most_recent_wnba_stats_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 15 × 77
#>    season    team_id games  wins losses  poss opp_poss   pts opp_pts adj_off_rtg
#>     <int>      <int> <int> <int>  <int> <int>    <int> <int>   <int>       <dbl>
#>  1   2026 1611661313    44    26     18  3509     3508  3941    3802        112.
#>  2   2026 1611661317    44    16     28  3493     3495  3712    3854        107.
#>  3   2026 1611661319    44    31     13  3514     3529  4025    3776        113.
#>  4   2026 1611661320    44    16     28  3594     3585  3830    4018        107.
#>  5   2026 1611661321    44    27     17  3488     3474  3933    3751        112.
#>  6   2026 1611661322    44    28     16  3478     3478  3696    3640        106.
#>  7   2026 1611661323    44    11     33  3505     3489  3470    3875        101.
#>  8   2026 1611661324    44    33     11  3502     3515  3997    3681        113.
#>  9   2026 1611661325    44    28     16  3621     3620  4222    3979        115.
#> 10   2026 1611661327    44    17     27  3514     3517  3794    4005        108.
#> 11   2026 1611661328    44     8     36  3562     3555  3616    3913        103.
#> 12   2026 1611661329    44    16     28  3624     3634  3818    3989        106.
#> 13   2026 1611661330    44    30     14  3548     3539  4019    3717        112.
#> 14   2026 1611661331    44    32     12  3284     3292  3615    3305        109.
#> 15   2026 1611661332    44    11     33  3526     3532  3769    4152        108.
#> # ℹ 67 more variables: adj_def_rtg <dbl>, adj_net_rtg <dbl>, sos <dbl>,
#> #   sov <dbl>, off_rtg <dbl>, def_rtg <dbl>, net_rtg <dbl>, pace <dbl>,
#> #   efg_pct <dbl>, tov_pct <dbl>, orb_pct <dbl>, ft_rate <dbl>,
#> #   opp_efg_pct <dbl>, opp_tov_pct <dbl>, opp_orb_pct <dbl>, opp_ft_rate <dbl>,
#> #   adj_off_rtg_rank <dbl>, adj_def_rtg_rank <dbl>, adj_net_rtg_rank <dbl>,
#> #   sos_rank <dbl>, sov_rank <dbl>, off_rtg_rank <dbl>, def_rtg_rank <dbl>,
#> #   net_rtg_rank <dbl>, pace_rank <dbl>, efg_pct_rank <dbl>, …
# }
```
