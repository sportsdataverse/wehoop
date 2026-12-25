# **Get WNBA Stats API League Standings V3**

**Get WNBA Stats API League Standings V3**

**Get WNBA Stats API League Standings V3**

## Usage

``` r
wnba_leaguestandingsv3(
  league_id = "10",
  season = most_recent_wnba_season() - 1,
  season_type = "Regular Season",
  season_year = "",
  ...
)
```

## Arguments

- league_id:

  league_id

- season:

  season

- season_type:

  season_type

- season_year:

  season_year

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Return a named list of data frames: Standings

**Standings**

|  |  |  |
|----|----|----|
| col_name | types | description |
| LeagueID | character | League identifier ("10" for the WNBA). |
| SeasonID | character | Season type digit followed by the year, such as "22023". |
| TeamID | character | Unique team identifier. |
| TeamCity | character | Team city or region. |
| TeamName | character | Team nickname. |
| TeamSlug | character | Lower-case team name used in site addresses, such as "aces". |
| Conference | character | Filter players or teams by conference. |
| ConferenceRecord | character | Win-loss record against the team's own conference, such as "7-3". |
| PlayoffRank | character | Playoff seeding position. |
| ClinchIndicator | character | Letter marking what the team has clinched, such as " - x"; blank when nothing. |
| Division | character | Team division. |
| DivisionRecord | character | Win-loss record against the team's own division, such as "7-3". |
| DivisionRank | character | Standing in the division; 0 when the league has no divisions. |
| WINS | character | Total wins. |
| LOSSES | character | Total losses. |
| WinPCT | character | Winning percentage (0-1). |
| LeagueRank | character | Standing in the whole league. |
| Record | character | Record string (e.g. '12-4'). |
| HOME | character | Home. |
| ROAD | character | Road. |
| L10 | character | L10. |
| Last10Home | character | Win-loss record in the last 10 home games, such as "7-3". |
| Last10Road | character | Win-loss record in the last 10 road games, such as "7-3". |
| OT | character | Win-loss record in overtime games, such as "7-3". |
| ThreePTSOrLess | character | Win-loss record in games decided by 3 points or fewer, such as "7-3". |
| TenPTSOrMore | character | Win-loss record in games decided by 10 points or more, such as "7-3". |
| LongHomeStreak | character | Longest home streak in games; positive for wins, negative for losses. |
| strLongHomeStreak | character | Longest home streak as text, such as "W 3" or "L 1". |
| LongRoadStreak | character | Longest road streak in games; positive for wins, negative for losses. |
| strLongRoadStreak | character | Longest road streak as text, such as "W 3" or "L 1". |
| LongWinStreak | character | Longest winning streak, in games. |
| LongLossStreak | character | Longest losing streak, in games. |
| CurrentHomeStreak | character | Current home streak in games; positive for wins, negative for losses. |
| strCurrentHomeStreak | character | Current home streak as text, such as "W 3" or "L 1". |
| CurrentRoadStreak | character | Current road streak in games; positive for wins, negative for losses. |
| strCurrentRoadStreak | character | Current road streak as text, such as "W 3" or "L 1". |
| CurrentStreak | character | Current streak in games; positive for wins, negative for losses. |
| strCurrentStreak | character | Strcurrentstreak. |
| ConferenceGamesBack | character | Games behind the conference leader. |
| DivisionGamesBack | character | Games behind the division leader. |
| ClinchedConferenceTitle | character | 1 when the team has clinched the conference title, otherwise 0. |
| ClinchedDivisionTitle | character | 1 when the team has clinched the division title, otherwise 0. |
| ClinchedPlayoffBirth | character | 1 when the team has clinched a playoff berth, otherwise 0 (the API spells it Birth). |
| ClinchedPlayIn | character | 1 when the team has clinched a play-in place, otherwise 0. |
| EliminatedConference | character | 1 when the team is out of the conference race, otherwise 0. |
| EliminatedDivision | character | 1 when the team is out of the division race, otherwise 0. |
| AheadAtHalf | character | Win-loss record when ahead at halftime, such as "7-3". |
| BehindAtHalf | character | Win-loss record when behind at halftime, such as "7-3". |
| TiedAtHalf | character | Win-loss record when tied at halftime, such as "7-3". |
| AheadAtThird | character | Win-loss record when ahead after three quarters, such as "7-3". |
| BehindAtThird | character | Win-loss record when behind after three quarters, such as "7-3". |
| TiedAtThird | character | Win-loss record when tied after three quarters, such as "7-3". |
| Score100PTS | character | Win-loss record when scoring 100 points or more, such as "7-3". |
| OppScore100PTS | character | Win-loss record when the opponent scores 100 points or more, such as "7-3". |
| OppOver500 | character | Win-loss record against teams with a winning record, such as "7-3". |
| LeadInFGPCT | character | Win-loss record when shooting a better field goal percentage than the opponent, such as "7-3". |
| LeadInReb | character | Win-loss record when outrebounding the opponent, such as "7-3". |
| FewerTurnovers | character | Win-loss record when committing fewer turnovers than the opponent, such as "7-3". |
| PointsPG | character | Points scored per game. |
| OppPointsPG | character | Points allowed per game. |
| DiffPointsPG | character | Point differential per game. |
| vsEast | character | Win-loss record against the Eastern Conference, such as "7-3". |
| vsAtlantic | character | Win-loss record against the Atlantic Division, such as "7-3". |
| vsCentral | character | Win-loss record against the Central Division, such as "7-3". |
| vsSoutheast | character | Win-loss record against the Southeast Division, such as "7-3". |
| vsWest | character | Win-loss record against the Western Conference, such as "7-3". |
| vsNorthwest | character | Win-loss record against the Northwest Division, such as "7-3". |
| vsPacific | character | Win-loss record against the Pacific Division, such as "7-3". |
| vsSouthwest | character | Win-loss record against the Southwest Division, such as "7-3". |
| Jan | character | Win-loss record in January; empty when the team played no games that month. |
| Feb | character | Win-loss record in February; empty when the team played no games that month. |
| Mar | character | Win-loss record in March; empty when the team played no games that month. |
| Apr | character | Win-loss record in April; empty when the team played no games that month. |
| May | character | Win-loss record in May; empty when the team played no games that month. |
| Jun | character | Win-loss record in June; empty when the team played no games that month. |
| Jul | character | Win-loss record in July; empty when the team played no games that month. |
| Aug | character | Win-loss record in August; empty when the team played no games that month. |
| Sep | character | Win-loss record in September; empty when the team played no games that month. |
| Oct | character | Win-loss record in October; empty when the team played no games that month. |
| Nov | character | Win-loss record in November; empty when the team played no games that month. |
| Dec | character | Win-loss record in December; empty when the team played no games that month. |
| Score_80_Plus | character | Win-loss record when scoring 80 points or more, such as "7-3". |
| Opp_Score_80_Plus | character | Win-loss record when the opponent scores 80 points or more, such as "7-3". |
| Score_Below_80 | character | Win-loss record when scoring fewer than 80 points, such as "7-3". |
| Opp_Score_Below_80 | character | Win-loss record when the opponent scores fewer than 80 points, such as "7-3". |
| TotalPoints | character | Total points scored. |
| OppTotalPoints | character | Total points allowed. |
| DiffTotalPoints | character | Total point differential. |

## Details

[League Standings](https://www.wnba.com/standings/#?season=2022)

      wnba_leaguestandingsv3(league_id = '10', season = most_recent_wnba_season() - 1)

## See also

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
[`wnba_leagueseasonmatchups()`](https://wehoop.sportsdataverse.org/reference/wnba_leagueseasonmatchups.md),
[`wnba_shotchartleaguewide()`](https://wehoop.sportsdataverse.org/reference/wnba_shotchartleaguewide.md)

## Author

Saiem Gilani
