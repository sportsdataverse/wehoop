# **Get WNBA Stats API Team Details**

**Get WNBA Stats API Team Details**

**Get WNBA Stats API Team Details**

## Usage

``` r
wnba_teamdetails(team_id = "1611661328", ...)
```

## Arguments

- team_id:

  Team ID

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Return a named list of data frames: TeamAwardsChampionships,
TeamAwardsConf, TeamAwardsDiv, TeamBackground, TeamHistory, TeamHof,
TeamRetired, TeamSocialSites

**TeamBackground**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| ABBREVIATION | character | Short abbreviation. |
| NICKNAME | character | Team or athlete nickname. |
| YEARFOUNDED | character | Year the team was founded. |
| CITY | character | City. |
| ARENA | character | Name of the home arena. |
| ARENACAPACITY | character | Seating capacity of the arena. |
| OWNER | character | Team owner. |
| GENERALMANAGER | character | Team general manager. |
| HEADCOACH | character | Team head coach. |
| DLEAGUEAFFILIATION | character | Name of the team's G League affiliate; empty when there is none. |

**TeamHistory**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| CITY | character | City. |
| NICKNAME | character | Team or athlete nickname. |
| YEARFOUNDED | character | First year of the team under this city and nickname. |
| YEARACTIVETILL | character | Last year of the team under this city and nickname. |

**TeamSocialSites**

|              |           |                                                    |
|--------------|-----------|----------------------------------------------------|
| col_name     | types     | description                                        |
| ACCOUNTTYPE  | character | Social network, such as "Facebook" or "Instagram". |
| WEBSITE_LINK | character | Address of the team's page on that network.        |

**TeamAwardsChampionships**

|              |           |                                |
|--------------|-----------|--------------------------------|
| col_name     | types     | description                    |
| YEARAWARDED  | character | Year the championship was won. |
| OPPOSITETEAM | character | Team beaten in the finals.     |

**TeamAwardsConf**

|              |         |                                                     |
|--------------|---------|-----------------------------------------------------|
| col_name     | types   | description                                         |
| YEARAWARDED  | integer | Year the title was won.                             |
| OPPOSITETEAM | integer | Opponent; empty for conference and division titles. |

**TeamAwardsDiv**

Same columns as the **TeamAwardsConf** table above.

**TeamHof**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYERID | character | Unique player identifier. |
| PLAYER | character | Player name. |
| POSITION | character | Listed roster position (G, F, C, etc.). |
| JERSEY | character | Jersey number worn by the player. |
| SEASONSWITHTEAM | character | Seasons the player spent with the team, such as "2007-2014". |
| YEAR | character | 4-digit year. |

**TeamRetired**

Same columns as the **TeamHof** table above.

## Details

     wnba_teamdetails(team_id = '1611661328')

## See also

[family_wnba_team](https://wehoop.sportsdataverse.org/reference/family_wnba_team.md)
lists every function in this family.

## Author

Saiem Gilani
