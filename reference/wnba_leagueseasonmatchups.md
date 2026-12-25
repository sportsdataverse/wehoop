# **Get WNBA Stats API League Season Matchups**

**Get WNBA Stats API League Season Matchups**

**Get WNBA Stats API League Season Matchups**

## Usage

``` r
wnba_leagueseasonmatchups(
  def_player_id = "",
  def_team_id = "",
  league_id = "10",
  off_player_id = "",
  off_team_id = "",
  per_mode = "Totals",
  season = most_recent_wnba_season() - 1,
  season_type = "Regular Season",
  ...
)
```

## Arguments

- def_player_id:

  def_player_id

- def_team_id:

  def_team_id

- league_id:

  league_id

- off_player_id:

  off_player_id

- off_team_id:

  off_team_id

- per_mode:

  per_mode

- season:

  season

- season_type:

  season_type

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Returns a named list of data frames: SeasonMatchups

**SeasonMatchups**

|  |  |  |
|----|----|----|
| col_name | types | description |
| SEASON_ID | character | Unique season identifier. |
| OFF_PLAYER_ID | character | Id of the offensive player. |
| OFF_PLAYER_NAME | character | Name of the offensive player. |
| DEF_PLAYER_ID | character | Id of the defender. |
| DEF_PLAYER_NAME | character | Name of the defender. |
| GP | character | Games played. |
| MATCHUP_MIN | character | Time the two players were matched up. |
| PARTIAL_POSS | character | Possessions matched up, counting the matched-up share of each possession. |
| PLAYER_PTS | character | Points the offensive player scored while matched up. |
| TEAM_PTS | character | Points the offensive player's team scored while the two were matched up. |
| MATCHUP_AST | character | Assists by the offensive player while matched up. |
| MATCHUP_TOV | character | Turnovers by the offensive player while matched up. |
| MATCHUP_BLK | character | Shots by the offensive player that were blocked while matched up. |
| MATCHUP_FGM | character | Field goals the offensive player made while matched up. |
| MATCHUP_FGA | character | Field goals the offensive player attempted while matched up. |
| MATCHUP_FG_PCT | character | Offensive player's field goal percentage while matched up (0-1). |
| MATCHUP_FG3M | character | Three-pointers the offensive player made while matched up. |
| MATCHUP_FG3A | character | Three-pointers the offensive player attempted while matched up. |
| MATCHUP_FG3_PCT | character | Offensive player's three-point percentage while matched up (0-1). |
| HELP_BLK | character | Blocks by help defenders. |
| HELP_FGM | character | Field goals the offensive player made against help defense. |
| HELP_FGA | character | Field goals the offensive player attempted against help defense. |
| HELP_FG_PERC | character | Offensive player's field goal percentage against help defense (0-1). |
| MATCHUP_FTM | character | Free throws the offensive player made while matched up. |
| MATCHUP_FTA | character | Free throws the offensive player attempted while matched up. |
| SFL | character | Shooting fouls the defender committed on the offensive player. |
| MATCHUP_TIME_SEC | character | Time matched up, in seconds; returned for totals only. |

## Details

(No Matchups Data for WNBA yet, so defunct)

     wnba_leagueseasonmatchups(league_id = '10', season = most_recent_wnba_season() - 1)

## See also

[family_wnba_player](https://wehoop.sportsdataverse.org/reference/family_wnba_player.md)
lists every function in this family.

Other WNBA League Functions:
[`wnba_leaguedashlineups()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashlineups.md),
[`wnba_leaguedashplayerbiostats()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayerbiostats.md),
[`wnba_leaguedashplayerclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayerclutch.md),
[`wnba_leaguedashplayershotlocations()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayershotlocations.md),
[`wnba_leaguedashplayerstats()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashplayerstats.md),
[`wnba_leaguedashteamclutch()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashteamclutch.md),
[`wnba_leaguedashteamshotlocations()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashteamshotlocations.md),
[`wnba_leaguedashteamstats()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguedashteamstats.md),
[`wnba_leaguegamefinder()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguegamefinder.md),
[`wnba_leaguegamelog()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguegamelog.md),
[`wnba_leaguelineupviz()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguelineupviz.md),
[`wnba_leagueplayerondetails()`](https://wehoop.sportsdataverse.org/reference/wnba_leagueplayerondetails.md),
[`wnba_leaguestandingsv3()`](https://wehoop.sportsdataverse.org/reference/wnba_leaguestandingsv3.md),
[`wnba_shotchartleaguewide()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartleaguewide.md)

## Author

Saiem Gilani
