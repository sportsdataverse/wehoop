# **Get ESPN WNBA News**

**Get ESPN WNBA News**

**Get ESPN WNBA News**

## Usage

``` r
espn_wnba_news(limit = 50)
```

## Arguments

- limit:

  integer. Maximum number of articles to return. Default `50`.

## Value

Returns a tibble of news articles.

Columns as documented in the shared
[espn_basketball_news_schema](https://wehoop.sportsdataverse.org/reference/espn_basketball_news_schema.md)
table.

## Details

Retrieve ESPN WNBA news. Uses `getOption("wehoop.proxy")` or
`http_proxy`/`https_proxy` environment variables for proxy configuration
(per-call proxy override is not supported for ESPN wrappers).

## See also

[family_espn_wnba](https://wehoop.sportsdataverse.org/reference/family_espn_wnba.md)
lists every function in this family.

## Author

Saiem Gilani

## Examples

``` r
# \donttest{
  espn_wnba_news(limit = 5)
#> ── ESPN WNBA News from ESPN.com ──────────────────────────────── wehoop 3.1.0 ──
#> ℹ Data updated: 2026-12-12 06:11:17 UTC
#> # A tibble: 5 × 9
#>        id type  headline description published premium byline link_web league_id
#>     <int> <chr> <chr>    <chr>       <chr>     <lgl>   <chr>  <chr>    <chr>    
#> 1  5.08e7 Head… Adam Si… A new WNBA… 2026-12-… FALSE   Alexa… https:/… 59       
#> 2  5.07e7 Story Why Jam… What are t… 2026-12-… FALSE   Micha… https:/… 59       
#> 3  5.07e7 Head… New Yor… The New Yo… 2026-12-… FALSE   Alexa… https:/… 59       
#> 4  5.07e7 Story What ar… NBA execut… 2026-12-… FALSE   Micha… https:/… 59       
#> 5  5.07e7 Head… Fever h… The Fever … 2026-12-… FALSE   Alexa… https:/… 59       
# }
```
