# **Load blended women's college basketball player ratings**

Loads the `ncaa_wbb_blended_rating` release: women's college basketball
players rated season by season, in points per 100 possessions against an
average Division I player, from the box score and on-court results
together. `offense`, `defense` and `rating` are all better when higher.
One row per player per season; those under 1,000 possessions have no
rating (`has_rating` is `FALSE`).

`person_id` follows a player from season to season, though about 2 in
100 returning players have a new one. `player_id` and `team_id` are the
stats.ncaa.org ids, which are new every season; they are integers, as in
the other `load_ncaa_wbb_*()` loaders.
[`load_ncaa_wbb_rapm()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md)
is a different rating that reads on-court results only, so don't rank
the two together.

The 2027 file is a snapshot of games through December 23, 2026 and is
not updated daily.

## Usage

``` r
load_ncaa_wbb_blended_rating(
  seasons = most_recent_wbb_season(),
  ...,
  dbConnection = NULL,
  tablename = NULL
)
```

## Source

The `ncaa_wbb_blended_rating` release:
<https://github.com/sportsdataverse/sportsdataverse-data/releases/tag/ncaa_wbb_blended_rating>,
published by <https://github.com/sportsdataverse/sportsdataverse-data>.

## Arguments

- seasons:

  A vector of 4-digit years, the season's **END** year (2026 = 2025-26).
  Published coverage starts at 2013 (2012-13). Pass `seasons = TRUE` for
  every published season.

- ...:

  Additional arguments passed to an underlying function that writes the
  season data into a database.

- dbConnection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)

- tablename:

  The name of the data table within the database

## Value

Returns a `wehoop_data` tibble with one row per player-season.

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season as its 4-digit ending year (2026 = 2025-26). |
| person_id | character | Id that follows a player from season to season and team to team, linked by name, height and class on the rosters of consecutive seasons. A few links are missed (a skipped season, a namesake, a changed name), so about 2 in 100 returning players have a new id. A player no roster lists has an id made from the season, team and name instead ('name:2013:Brown:...'), good for that season only. |
| player_id | integer | stats.ncaa.org player id. The site gives a player a new one every season; `NA` when there is no roster entry for the player. |
| player | character | Player name, from the season's roster where it lists the player. |
| team_id | integer | stats.ncaa.org team id, which is new every season. It is not an ESPN team id. |
| team | character | Team name on stats.ncaa.org. |
| class | character | Class that season as the roster lists it, for example 'Fr.' or 'Sr.'; '—' where the roster leaves it out, `NA` when there is no roster entry. |
| position | character | Position that season as the roster lists it, for example 'G' or 'F'; empty text where the roster leaves it out, `NA` when there is no roster entry. |
| minutes | numeric | Minutes played in the season. |
| off_poss | integer | Offensive possessions the player was on the court for. |
| def_poss | integer | Defensive possessions the player was on the court for. |
| has_rating | logical | `TRUE` when the player has a rating: at least 1,000 possessions, offense and defense together. |
| offense | numeric | Points per 100 possessions the player adds on offense, against an average Division I player; higher is better. `NA` when `has_rating` is `FALSE`. |
| defense | numeric | Points per 100 possessions the player prevents on defense, against an average Division I player; higher is better here too. `NA` when `has_rating` is `FALSE`. |
| rating | numeric | offense plus defense: points per 100 possessions against an average Division I player, from the box score and on-court results together. A different rating from `rapm_net` in [`load_ncaa_wbb_rapm()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md), which reads on-court results only. `NA` when `has_rating` is `FALSE`. |
| low_80 | numeric | Low end of the 80 percent range for where the rating will stand at the end of the season in progress. Filled only in files built from February 1 to the end of March of that season; `NA` in every file published in December 2026. |
| high_80 | numeric | High end of the same 80 percent range as `low_80`, `NA` whenever `low_80` is. |
| team_rating | numeric | The team's own rating that season, in points per 100 possessions on the same scale; the same for every player on the team. |

## See also

Other NCAA WBB loader functions:
[`load_ncaa_wbb_linescore()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_linescore.md),
[`load_ncaa_wbb_metric_curves()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_metric_curves.md),
[`load_ncaa_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md)

## Examples

``` r
# \donttest{
  try(load_ncaa_wbb_blended_rating(seasons = most_recent_wbb_season()))
#> ──────────────────────────────────────────────────────────────── wehoop 3.1.0 ──
#> # A tibble: 4,647 × 18
#>    season person_id     player_id player    team_id team  class position minutes
#>     <int> <chr>             <int> <chr>       <int> <chr> <chr> <chr>      <dbl>
#>  1   2027 pedde933d1164  11516634 Sarah St…  628774 UConn Jr.   F           472.
#>  2   2027 p664f8ed3b328  11521414 Joyce Ed…  628794 Sout… Jr.   F           352.
#>  3   2027 p0e80e1c24e79  11516680 MiLaysia…  629013 LSU   Sr.   G           315.
#>  4   2027 pcdfbc722c1b8  11515471 JuJu Wat…  628796 Sout… Sr.   G           435.
#>  5   2027 p3950ead3c152  11513716 Hannah H…  628788 Notr… Sr.   G           448.
#>  6   2027 p04aec3b0b845  11521166 Madison …  628798 Texas Sr.   F           452.
#>  7   2027 paa30fb84e086  11950803 Chloe Ki…  628794 Sout… Sr.   F           297.
#>  8   2027 p2d410b872bd3  11517194 Clara St…  629005 Kent… Sr.   C           331.
#>  9   2027 pd22e1f341f30  11510054 Breya Cu…  628798 Texas Sr.   F           362.
#> 10   2027 pb357ae48ebdf  11519091 Mikaylah…  629013 LSU   Sr.   G           436.
#> # ℹ 4,637 more rows
#> # ℹ 9 more variables: off_poss <int>, def_poss <int>, has_rating <lgl>,
#> #   offense <dbl>, defense <dbl>, rating <dbl>, low_80 <dbl>, high_80 <dbl>,
#> #   team_rating <dbl>
# }
```
