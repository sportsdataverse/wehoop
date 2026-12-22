# **Get ESPN WNBA Team News**

**Get ESPN WNBA Team News**

**Get ESPN WNBA Team News**

## Usage

``` r
espn_wnba_team_news(team_id, limit = 25)
```

## Arguments

- team_id:

  character or integer. ESPN team ID (e.g. `17` for Las Vegas Aces).

- limit:

  integer. Maximum number of articles to return. Default `25`.

## Value

Returns a tibble of team news articles.

Columns as documented in the shared
[espn_basketball_news_schema](https://wehoop.sportsdataverse.org/reference/espn_basketball_news_schema.md)
table.

## Details

Retrieve ESPN WNBA news for a specific team. Uses
`getOption("wehoop.proxy")` or `http_proxy`/`https_proxy` environment
variables for proxy configuration (per-call proxy override is not
supported for ESPN wrappers).

## See also

[family_espn_wnba](https://wehoop.sportsdataverse.org/reference/family_espn_wnba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wnba_team_news(team_id = "17", limit = 5)
#> ── ESPN WNBA Team News (team_id=17) from ESPN.com ────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-22 03:31:09 UTC
#> # A tibble: 5 × 9
#>        id type  headline description published premium byline link_web league_id
#>     <int> <chr> <chr>    <chr>       <chr>     <lgl>   <chr>  <chr>    <chr>    
#> 1  5.08e7 Story A'ja Wi… The sports… 2026-12-… FALSE   Kalan… https:/… 46       
#> 2  5.08e7 Story The 12 … The 2027 W… 2026-12-… FALSE   Micha… https:/… 59       
#> 3  5.08e7 Head… WNBA's … The 2027 r… 2026-12-… FALSE   Kendr… https:/… 59       
#> 4  5.08e7 Head… Olympic… Olympic fi… 2026-12-… FALSE   NA     https:/… 3700     
#> 5  5.06e7 Story The fou… When free … 2026-12-… FALSE   Karee… https:/… 59       
# }
```
