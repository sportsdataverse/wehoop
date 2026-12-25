# **Get WNBA Stats API Franchise Leaders**

**Get WNBA Stats API Franchise Leaders**

**Get WNBA Stats API Franchise Leaders**

## Usage

``` r
wnba_franchiseleaders(league_id = "10", team_id = "1611661324", ...)
```

## Arguments

- league_id:

  league_id

- team_id:

  team_id

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Returns a named list of data frames: FranchiseLeaders

**FranchiseLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| PTS | character | Points scored. |
| PTS_PERSON_ID | character | Player id of the franchise's career leader in points. |
| PTS_PLAYER | character | Name of the franchise's career leader in points. |
| AST | character | Assists. |
| AST_PERSON_ID | character | Player id of the franchise's career leader in assists. |
| AST_PLAYER | character | Name of the franchise's career leader in assists. |
| REB | character | Total rebounds. |
| REB_PERSON_ID | character | Player id of the franchise's career leader in rebounds. |
| REB_PLAYER | character | Name of the franchise's career leader in rebounds. |
| BLK | character | Blocks. |
| BLK_PERSON_ID | character | Player id of the franchise's career leader in blocks. |
| BLK_PLAYER | character | Name of the franchise's career leader in blocks. |
| STL | character | Steals. |
| STL_PERSON_ID | character | Player id of the franchise's career leader in steals. |
| STL_PLAYER | character | Name of the franchise's career leader in steals. |

## Details

Franchise Leaders page on stats.wnba.com:
`stats.wnba.com/team/1611661324/franchise-leaders`

      wnba_franchiseleaders(league_id = '10', team_id = '1611661324')

## See also

Other WNBA Franchise Functions:
[`wnba_franchisehistory()`](https://wehoop.sportsdataverse.org/reference/wnba_franchisehistory.md),
[`wnba_franchiseleaderswrank()`](https://wehoop.sportsdataverse.org/reference/wnba_franchiseleaderswrank.md),
[`wnba_franchiseplayers()`](https://wehoop.sportsdataverse.org/reference/wnba_franchiseplayers.md)

## Author

Saiem Gilani
