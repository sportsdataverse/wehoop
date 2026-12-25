# **Get WNBA Stats API League Dashboard Team Shot Locations**

**Get WNBA Stats API League Dashboard Team Shot Locations**

**Get WNBA Stats API League Dashboard Team Shot Locations**

## Usage

``` r
wnba_leaguedashteamshotlocations(
  conference = "",
  date_from = "",
  date_to = "",
  distance_range = "By Zone",
  division = "",
  game_scope = "",
  game_segment = "",
  last_n_games = 0,
  league_id = "10",
  location = "",
  measure_type = "Base",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  po_round = "",
  pace_adjust = "N",
  per_mode = "Totals",
  period = 0,
  player_experience = "",
  player_position = "",
  plus_minus = "N",
  rank = "N",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  shot_clock_range = "",
  starter_bench = "",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  ...
)
```

## Arguments

- conference:

  conference

- date_from:

  date_from

- date_to:

  date_to

- distance_range:

  distance_range

- division:

  division

- game_scope:

  game_scope

- game_segment:

  game_segment

- last_n_games:

  last_n_games

- league_id:

  league_id

- location:

  location

- measure_type:

  measure_type

- month:

  month

- opponent_team_id:

  opponent_team_id

- outcome:

  outcome

- po_round:

  po_round

- pace_adjust:

  pace_adjust

- per_mode:

  per_mode

- period:

  period

- player_experience:

  player_experience

- player_position:

  player_position

- plus_minus:

  plus_minus

- rank:

  rank

- season:

  season

- season_segment:

  season_segment

- season_type:

  season_type

- shot_clock_range:

  shot_clock_range

- starter_bench:

  starter_bench

- team_id:

  team_id

- vs_conference:

  vs_conference

- vs_division:

  vs_division

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Returns a named list of data frames: ShotLocations

**ShotLocations**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| Restricted_Area_FGM | character | Field goals made in the restricted area. |
| Restricted_Area_FGA | character | Field goal attempts in the restricted area. |
| Restricted_Area_FG_PCT | character | Field goal percentage in the restricted area (0-1). |
| In_The_Paint_Non_RA_FGM | character | Field goals made in the paint outside the restricted area. |
| In_The_Paint_Non_RA_FGA | character | Field goal attempts in the paint outside the restricted area. |
| In_The_Paint_Non_RA_FG_PCT | character | Field goal percentage in the paint outside the restricted area (0-1). |
| Mid_Range_FGM | character | Field goals made from mid-range. |
| Mid_Range_FGA | character | Field goal attempts from mid-range. |
| Mid_Range_FG_PCT | character | Field goal percentage from mid-range (0-1). |
| Left_Corner_3_FGM | character | Field goals made from three in the left corner. |
| Left_Corner_3_FGA | character | Field goal attempts from three in the left corner. |
| Left_Corner_3_FG_PCT | character | Field goal percentage from three in the left corner (0-1). |
| Right_Corner_3_FGM | character | Field goals made from three in the right corner. |
| Right_Corner_3_FGA | character | Field goal attempts from three in the right corner. |
| Right_Corner_3_FG_PCT | character | Field goal percentage from three in the right corner (0-1). |
| Above_the_Break_3_FGM | character | Field goals made from three above the break. |
| Above_the_Break_3_FGA | character | Field goal attempts from three above the break. |
| Above_the_Break_3_FG_PCT | character | Field goal percentage from three above the break (0-1). |
| Backcourt_FGM | character | Field goals made from the backcourt. |
| Backcourt_FGA | character | Field goal attempts from the backcourt. |
| Backcourt_FG_PCT | character | Field goal percentage from the backcourt (0-1). |
| Corner_3_FGM | character | Field goals made from three in either corner. |
| Corner_3_FGA | character | Field goal attempts from three in either corner. |
| Corner_3_FG_PCT | character | Field goal percentage from three in either corner (0-1). |

## Details

     wnba_leaguedashteamshotlocations(league_id = '10', season = most_recent_wnba_season() - 1)

## See also

Other WNBA League Functions:
[`wnba_leaguedashlineups()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashlineups.md),
[`wnba_leaguedashplayerbiostats()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayerbiostats.md),
[`wnba_leaguedashplayerclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayerclutch.md),
[`wnba_leaguedashplayershotlocations()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayershotlocations.md),
[`wnba_leaguedashplayerstats()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayerstats.md),
[`wnba_leaguedashteamclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashteamclutch.md),
[`wnba_leaguedashteamstats()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashteamstats.md),
[`wnba_leaguegamefinder()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguegamefinder.md),
[`wnba_leaguegamelog()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguegamelog.md),
[`wnba_leaguelineupviz()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguelineupviz.md),
[`wnba_leagueplayerondetails()`](https://wehoop.sportsdataverse.org/reference/wnba_leagueplayerondetails.md),
[`wnba_leagueseasonmatchups()`](https://wehoop.sportsdataverse.org/reference/wnba_leagueseasonmatchups.md),
[`wnba_leaguestandingsv3()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguestandingsv3.md),
[`wnba_shotchartleaguewide()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartleaguewide.md)

Other WNBA Shooting Functions:
[`wnba_leaguedashplayershotlocations()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayershotlocations.md),
[`wnba_playerdashboardbyclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_playerdashboardbyclutch.md),
[`wnba_shotchartdetail()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartdetail.md),
[`wnba_shotchartleaguewide()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartleaguewide.md),
[`wnba_shotchartlineupdetail()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartlineupdetail.md),
[`wnba_teamdashboardbyclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_teamdashboardbyclutch.md)

## Author

Saiem Gilani
