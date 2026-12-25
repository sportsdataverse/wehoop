# **Get WNBA Stats API Team Estimated Metrics**

**Get WNBA Stats API Team Estimated Metrics**

**Get WNBA Stats API Team Estimated Metrics**

## Usage

``` r
wnba_teamestimatedmetrics(
  league_id = "10",
  season = most_recent_wnba_season() - 1,
  season_type = "Regular Season",
  ...
)
```

## Arguments

- league_id:

  League - default: '00'. Other options include '10': WNBA, '20':
  G-League

- season:

  Season - format 2020-21

- season_type:

  Season Type - Regular Season, Playoffs, All-Star

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Return a named list of data frames: TeamEstimatedMetrics

**TeamEstimatedMetrics**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ID | character | Unique team identifier. |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| W_PCT | character | Wins percentage (0-1 decimal). |
| MIN | character | Minutes played. |
| E_OFF_RATING | character | Estimated offensive rating: points scored per 100 possessions. |
| E_DEF_RATING | character | Estimated defensive rating: points allowed per 100 possessions. |
| E_NET_RATING | character | Estimated net rating: offensive rating minus defensive rating. |
| E_PACE | character | Estimated pace: possessions per game. |
| E_AST_RATIO | character | Estimated assists per 100 possessions used. |
| E_OREB_PCT | character | Estimated share of available offensive rebounds grabbed (0-1). |
| E_DREB_PCT | character | Estimated share of available defensive rebounds grabbed (0-1). |
| E_REB_PCT | character | Estimated share of available rebounds grabbed (0-1). |
| E_TM_TOV_PCT | character | Estimated turnovers as a share of possessions (0-1). |
| GP_RANK | character | Rank by games played among the rows of this table (1 = most). |
| W_RANK | character | Rank by wins among the rows of this table (1 = most). |
| L_RANK | character | Rank by losses among the rows of this table (1 = fewest). |
| W_PCT_RANK | character | Rank by winning percentage among the rows of this table (1 = highest). |
| MIN_RANK | character | Rank by minutes among the rows of this table (1 = most). |
| E_OFF_RATING_RANK | character | Rank by estimated offensive rating among the rows of this table (1 = highest). |
| E_DEF_RATING_RANK | character | Rank by estimated defensive rating among the rows of this table (1 = lowest). |
| E_NET_RATING_RANK | character | Rank by estimated net rating among the rows of this table (1 = highest). |
| E_AST_RATIO_RANK | character | Rank by estimated assist ratio among the rows of this table (1 = highest). |
| E_OREB_PCT_RANK | character | Rank by estimated offensive rebound percentage among the rows of this table (1 = highest). |
| E_DREB_PCT_RANK | character | Rank by estimated defensive rebound percentage among the rows of this table (1 = highest). |
| E_REB_PCT_RANK | character | Rank by estimated rebound percentage among the rows of this table (1 = highest). |
| E_TM_TOV_PCT_RANK | character | Rank by estimated turnover percentage among the rows of this table (1 = lowest). |
| E_PACE_RANK | character | Rank by estimated pace among the rows of this table (1 = highest). |

## Details

     wnba_teamestimatedmetrics()

## See also

[family_wnba_team](https://wehoop.sportsdataverse.org/reference/family_wnba_team.md)
lists every function in this family.

## Author

Saiem Gilani
