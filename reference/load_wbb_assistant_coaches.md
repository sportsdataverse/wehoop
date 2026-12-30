# **Load women's college basketball assistant coaches**

Loads the `wbb_assistant_coaches` release: the assistant coaches of
women's Division I teams, 2024 (2023-24) to 2026, as Wikipedia's
articles on each team's season list them. One row per coach, team and
season. The release is one file with every season; filter on `season`,
the year the season ends (2026 = 2025-26).

Names are as the article prints them and there is no person id, so one
coach can appear under two spellings. A coach who left during the season
may or may not be listed, and a team without an article has no rows.
`source_url` links to the exact revision each row was read from.

## Usage

``` r
load_wbb_assistant_coaches(..., dbConnection = NULL, tablename = NULL)
```

## Source

The `wbb_assistant_coaches` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wbb_assistant_coaches>,
published by <https://github.com/sportsdataverse/sportsdataverse-data>.

## Arguments

- ...:

  Additional arguments passed to an underlying function that writes the
  data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

Returns a `wehoop_data` tibble with one row per coach, team and season.
With both `dbConnection` and `tablename`, it writes the table to the
database and returns `NULL`.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, named by the year it ends (2026 = 2025-26). |
| team_id | integer | The team's ESPN id, a whole number (150 is Duke). |
| team | character | The team's name as ESPN displays it ("Duke Blue Devils"). |
| coach_order | integer | Position in the article's list, from 1. |
| coach_name | character | The coach's name, as the article prints it. |
| title | character | `associate head coach` where the article marks one, otherwise `assistant coach`. |
| note | character | What the article says in brackets after the name, such as `5th season`; NA when nothing. |
| coach_article | character | Title of the coach's own Wikipedia article, when the name links to one; NA otherwise. |
| source_article | character | Title of the Wikipedia season article the row was read from. |
| source_url | character | Link to the exact revision of that article. |
| license | character | License of the row: CC BY-SA 4.0. |

## License and credit

The table comes from
[Wikipedia](https://en.wikipedia.org/wiki/Main_Page) and is shared under
[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), not
under wehoop's own license. Credit Wikipedia and SportsDataverse, and
share anything built from the table under the same license.

## See also

Other WBB coach loader functions:
[`load_wbb_head_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wbb_head_coaches.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_wbb_assistant_coaches())
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 3,671 × 11
#>    season team_id team          coach_order coach_name title note  coach_article
#>     <int>   <int> <chr>               <int> <chr>      <chr> <chr> <chr>        
#>  1   2024       2 Auburn Tigers           1 Fred Will… assi… NA    NA           
#>  2   2024       2 Auburn Tigers           2 Damitria … assi… NA    NA           
#>  3   2024       2 Auburn Tigers           3 Savannah … assi… NA    NA           
#>  4   2024       2 Auburn Tigers           4 Ketara Ch… assi… NA    NA           
#>  5   2024       2 Auburn Tigers           5 Alex Stew… assi… NA    NA           
#>  6   2024       5 UAB Blazers             1 Taren Mar… asso… NA    NA           
#>  7   2024       5 UAB Blazers             2 Kayla Ale… assi… NA    NA           
#>  8   2024       5 UAB Blazers             3 Alison Se… assi… NA    NA           
#>  9   2024       5 UAB Blazers             4 Kara Rawls assi… NA    NA           
#> 10   2024       6 South Alabam…           1 Eryc Pitt… assi… NA    NA           
#> # ℹ 3,661 more rows
#> # ℹ 3 more variables: source_article <chr>, source_url <chr>, license <chr>
# }
```
