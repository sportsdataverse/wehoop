# **Load women's college basketball head coaches**

Loads the `wbb_head_coaches` release: the head coach or coaches of every
women's Division I team, 2011 (2010-11) to 2026, with the games each one
coached. One row per coach and spell, so a team that changed coaches
during the season has a row for each. The release is one file with every
season; filter on `season`, the year the season ends (2026 = 2025-26).

`basis` says how the games were assigned. For the few team seasons that
two people shared or no source divides (`co_head`, `unresolved`), a row
is the coach's official season record: it has no dates, and the rows can
add up to more games than the team played.

## Usage

``` r
load_wbb_head_coaches(..., dbConnection = NULL, tablename = NULL)
```

## Source

The `wbb_head_coaches` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/wbb_head_coaches>,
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

Returns a `wehoop_data` tibble with one row per coach, team and spell.
With both `dbConnection` and `tablename`, it writes the table to the
database and returns `NULL`.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season, named by the year it ends (2026 = 2025-26). |
| team_id | integer | The team's ESPN id, a whole number (150 is Duke). |
| team | character | The team's name as ESPN displays it ("Duke Blue Devils"). |
| coach_id | character | The coach's stats.ncaa.org person id, as text, or the coach's name when stats.ncaa.org has no page for them. |
| coach_name | character | The coach's name. |
| stint_order | integer | 1 for the season's first coach, 2 for the next, and so on. |
| is_interim | logical | TRUE where a source calls the coach an interim, FALSE for a coach who also had the job the season before or after, NA when not known. |
| basis | character | How the games were assigned: season_only (one coach all season), dated_change (a source dates the change), record_split (the coaches' own records fit the results), or co_head / unresolved (the row is the coach's official season record). |
| start_date | Date | Date of the coach's first game of the spell; NA for co_head and unresolved rows. |
| end_date | Date | Date of the coach's last game of the spell; NA for co_head and unresolved rows. |
| games | integer | Games the coach is credited with in the spell. |
| wins | integer | Wins in those games. |
| losses | integer | Losses in those games. |
| first_game_id | integer | ESPN id of the spell's first game; NA for co_head and unresolved rows. |
| last_game_id | integer | ESPN id of the spell's last game; NA for co_head and unresolved rows. |

## License and credit

The table is shared under [CC BY-SA
4.0](https://creativecommons.org/licenses/by-sa/4.0/), not under
wehoop's own license. Some change dates, interims and names come from
[Wikipedia](https://en.wikipedia.org/wiki/Main_Page), whose text has
that license. Credit Wikipedia and SportsDataverse, and share anything
built from the table under the same license.

## See also

Other WBB coach loader functions:
[`load_wbb_assistant_coaches()`](https://wehoop.sportsdataverse.org/reference/load_wbb_assistant_coaches.md)

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  try(load_wbb_head_coaches())
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 5,685 × 15
#>    season team_id team          coach_id coach_name stint_order is_interim basis
#>     <int>   <int> <chr>         <chr>    <chr>            <int> <lgl>      <chr>
#>  1   2011       2 Auburn Tigers 25473    Nell Fort…           1 FALSE      seas…
#>  2   2011       5 UAB Blazers   26856    Audra Smi…           1 FALSE      seas…
#>  3   2011       6 South Alabam… 3133     Rick Piet…           1 FALSE      seas…
#>  4   2011       8 Arkansas Raz… 3748     Tom Collen           1 FALSE      seas…
#>  5   2011       9 Arizona Stat… 586      Charli Tu…           1 NA         seas…
#>  6   2011      12 Arizona Wild… 34650    Niya Butts           1 FALSE      seas…
#>  7   2011      13 Cal Poly Mus… 1176     Faith Mim…           1 FALSE      seas…
#>  8   2011      16 Sacramento S… 36893    Jamie Cra…           1 FALSE      seas…
#>  9   2011      21 San Diego St… 165      Beth Burns           1 FALSE      seas…
#> 10   2011      23 San José Sta… 21775    Pam DeCos…           1 NA         seas…
#> # ℹ 5,675 more rows
#> # ℹ 7 more variables: start_date <date>, end_date <date>, games <int>,
#> #   wins <int>, losses <int>, first_game_id <int>, last_game_id <int>
# }
```
