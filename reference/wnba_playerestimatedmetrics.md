# **Get WNBA Stats API Player Estimated Metrics**

**Get WNBA Stats API Player Estimated Metrics**

**Get WNBA Stats API Player Estimated Metrics**

## Usage

``` r
wnba_playerestimatedmetrics(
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

Return a named list of data frames: PlayerEstimatedMetrics

**PlayerEstimatedMetrics**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| GP | character | Games played. |
| W | character | Wins. |
| L | character | Losses. |
| W_PCT | character | Wins percentage (0-1 decimal). |
| MIN | character | Minutes played. |
| E_OFF_RATING | character | Estimated points the team scored per 100 possessions with the player on the court. |
| E_DEF_RATING | character | Estimated points the team allowed per 100 possessions with the player on the court. |
| E_NET_RATING | character | Estimated net rating: offensive rating minus defensive rating. |
| E_AST_RATIO | character | Estimated assists per 100 possessions used. |
| E_OREB_PCT | character | Estimated share of available offensive rebounds grabbed (0-1). |
| E_DREB_PCT | character | Estimated share of available defensive rebounds grabbed (0-1). |
| E_REB_PCT | character | Estimated share of available rebounds grabbed (0-1). |
| E_TOV_PCT | character | Estimated turnovers per 100 possessions used. |
| E_USG_PCT | character | Estimated share of the team's possessions the player used while on the court (0-1). |
| E_PACE | character | Estimated team possessions per game with the player on the court. |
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
| E_TOV_PCT_RANK | character | Rank by estimated turnover percentage among the rows of this table (1 = lowest). |
| E_USG_PCT_RANK | character | Rank by estimated usage percentage among the rows of this table (1 = highest). |
| E_PACE_RANK | character | Rank by estimated pace among the rows of this table (1 = highest). |

## Details

      wnba_playerestimatedmetrics()

## See also

[family_wnba_player](https://wehoop.sportsdataverse.org/reference/family_wnba_player.md)
lists every function in this family.

## Author

Saiem Gilani
