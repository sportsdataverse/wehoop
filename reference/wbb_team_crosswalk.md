# **Get the WBB cross-source team crosswalk**

Build a wide, one-row-per-team-per-season crosswalk linking ESPN, Fox
Sports (Bifrost), and Bart Torvik (barttorvik.com/ncaaw) women's college
basketball team identities, keyed on `espn_team_id`. Yahoo columns are
NA placeholders. ESPN is deduped by `team_id` (first occurrence kept).
Fox is joined on the full normalized mascot name (with a curated alias
bridge for cases where Fox and ESPN differ); Torvik is joined on the
normalized school/location name after a curated alias pass for common
divergences (e.g. "UConn" / "Connecticut", "Ole Miss" / "Mississippi").

Every source is read **as of `season`**:

- `espn_conference` is the conference each team was in that season,
  under that season's name, from the SDV conference reference
  ([`load_wbb_team_group_seasons()`](https://wehoop.sportsdataverse.org/reference/load_wbb_team_group_seasons.md)
  and
  [`load_wbb_group_seasons()`](https://wehoop.sportsdataverse.org/reference/load_wbb_group_seasons.md)).
  The team list includes ESPN's Division I members for the requested
  season and teams listed under a Division I conference in at least ten
  distinct games on that season's schedule
  ([`load_wbb_schedule()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md),
  scheduled games included), plus every team in that season's SDV
  conference reference. `espn_abbreviation`, `espn_display_name`,
  `espn_short_name`, `espn_location` and `espn_mascot` are ESPN's
  current names (the names the Fox and Torvik joins match on); a program
  ESPN no longer lists keeps that season's names. A new season's
  schedule file is published in October; until then the season raises an
  error.

- `fox_section` comes from Fox's per-conference standings for that
  season (`league/standings?groupId=&season=`), which start in 2018-19:
  earlier seasons get NA `fox_*`. Fox lists teams under the conference
  they joined the NEXT season, so `fox_section` is set to NA where it
  disagrees with `espn_conference`, and for any Fox conference with
  fewer than two agreeing teams that stay put the next season.
  `fox_team_id` is kept.

- `bart_*` comes from Torvik's `/ncaaw/{season}_team_results.csv` (2021
  on; earlier seasons get NA `bart_*`).

A source that fails raises an error instead of returning a crosswalk
whose columns are silently all NA. Torvik answering with no teams
(blocked or empty) for a season it covers, Fox returning no standings
for the season, a missing conference reference, an incomplete ESPN
Division I team or conference index, an empty or malformed season
schedule, and a missing ESPN season profile for a listed team raise an
error of class `crosswalk_source_error`.

## Usage

``` r
wbb_team_crosswalk(season = most_recent_wbb_season(), fox = NULL)
```

## Arguments

- season:

  Season year (4-digit, ending year, e.g. `2025` = 2024-25). Defaults to
  [`most_recent_wbb_season()`](https://wehoop.sportsdataverse.org/reference/most_recent_wbb_season.md).

- fox:

  An already-fetched frame with `fox_team_id`, `fox_team_name` and
  `fox_section`, or `NULL` (default) to fetch `season`'s Fox standings
  live. Pass an empty
  [`data.frame()`](https://rdrr.io/r/base/data.frame.html) to skip Fox.

## Value

A `wehoop_data` tibble, one row per ESPN team:

|  |  |  |
|----|----|----|
| col_name | types | description |
| season | integer | Season year. |
| espn_team_id | integer | ESPN team id (canonical key). |
| espn_abbreviation | character | ESPN abbreviation. |
| espn_display_name | character | ESPN display name (school + mascot). |
| espn_short_name | character | ESPN short name. |
| espn_location | character | ESPN school/location only. |
| espn_mascot | character | ESPN mascot/nickname. |
| espn_conference | character | Conference that season, under that season's name (NA if not in a Division I conference). |
| fox_team_id | character | Fox Bifrost team id (NA if unmatched). |
| fox_team_name | character | Fox team name (NA if unmatched). |
| fox_section | character | Fox conference that season (NA if unmatched or unconfirmed). |
| bart_team | character | Torvik team name (NA if unmatched). |
| bart_conf | character | Torvik conference abbreviation (NA if unmatched). |
| yahoo_team_id | character | Yahoo team id (NA placeholder). |
| yahoo_team_name | character | Yahoo team name (NA placeholder). |
| fox_match_confidence | numeric | 1 for matched, NA for unmatched. |
| bart_match_confidence | numeric | 1 for matched, NA for unmatched. |
| match_method | character | "fox+bart"/"fox_only"/"bart_only"/"espn_only". |

## See also

Other WBB Crosswalk Functions:
[`load_wbb_ncaa_espn_team_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_ncaa_espn_team_crosswalk.md),
[`load_wnba_team_crosswalk()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_crosswalk.md),
[`wbb_player_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wbb_player_crosswalk.md),
[`wbb_schedule_crosswalk()`](https://wehoop.sportsdataverse.org/reference/wbb_schedule_crosswalk.md)

## Examples

``` r
# \donttest{
  # fox = data.frame() skips the per-conference Fox calls; drop it to fill the Fox columns.
  try(wbb_team_crosswalk(season = 2025, fox = data.frame()))
#> ── WBB team crosswalk (ESPN / Fox / Torvik) ──────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-22 03:05:45 UTC
#> # A tibble: 362 × 18
#>    season espn_team_id espn_abbreviation espn_display_name       espn_short_name
#>     <int>        <int> <chr>             <chr>                   <chr>          
#>  1   2025         2579 SC                South Carolina Gamecoc… South Carolina 
#>  2   2025           26 UCLA              UCLA Bruins             UCLA           
#>  3   2025           30 USC               USC Trojans             USC            
#>  4   2025         2449 NDSU              North Dakota State Bis… N Dakota St    
#>  5   2025          251 TEX               Texas Longhorns         Texas          
#>  6   2025         2287 ILST              Illinois State Redbirds Illinois St    
#>  7   2025         2870 PFW               Purdue Fort Wayne Mast… Purdue FW      
#>  8   2025          135 MINN              Minnesota Golden Gophe… Minnesota      
#>  9   2025         2057 BEL               Belmont Bruins          Belmont        
#> 10   2025         2084 BUF               Buffalo Bulls           Buffalo        
#> # ℹ 352 more rows
#> # ℹ 13 more variables: espn_location <chr>, espn_mascot <chr>,
#> #   espn_conference <chr>, fox_team_id <chr>, fox_team_name <chr>,
#> #   fox_section <chr>, bart_team <chr>, bart_conf <chr>, yahoo_team_id <chr>,
#> #   yahoo_team_name <chr>, fox_match_confidence <dbl>,
#> #   bart_match_confidence <dbl>, match_method <chr>
# }
```
