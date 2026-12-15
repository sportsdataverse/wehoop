# **TBF Shots**

Every field-goal attempt of a finished game (2025-26 onward) with its
court position.

Endpoint:
`GET https://miniappapi.tbf.org.tr/webapi-service/api/Match/shot-chart`

## Usage

``` r
tbf_shots(match_id)
```

## Arguments

- match_id:

  Required. TBF game id (integer), e.g. 346279; match_id in
  [`tbf_schedule()`](https://wehoop.sportsdataverse.org/reference/tbf_schedule.md).
  One global sequence across leagues and seasons. Only a finished game
  is served.

## Value

A `wehoop_data` tibble. One row per attempt. `x` and `y` are percentages
of a horizontal full court. Every column below is always present (a
zero-row tibble keeps them and their types); an answer with nothing in
it raises `wehoop_no_data`, as in sportsdataverse-py.

|  |  |  |
|----|----|----|
| col_name | type | description |
| match_id | integer | TBF game id (key space: TBF games, ONE global sequence across leagues and seasons: 62552 in 2006-07, 346279 in 2026-27). The match_id argument of every game wrapper; the routes echo it as a string or null, the runtime stamps the integer asked for. |
| period | integer | Period number of the attempt: 1-4; overtime numbering is unverified. |
| period_type | integer | Period type code: 1 = regulation, 2 = overtime (from the app code; no overtime game in the samples). |
| side | character | Side of the shooting team (isHome). |
| shot_player_id | integer | Shooter id in the SHOT-CHART key space, which is NOT the TBF person id of the box score (Quentin Peterson = 2814324 here, 501076 as a TBF person): join shots to box rows on player_name + jersey_number + side. |
| player_name | character | Player name as TBF prints it for that route (title case, Turkish letters kept). |
| jersey_number | character | Shirt number as a string, so '0' and '00' stay distinct. |
| x | integer | Court x position: integer percent (0-100) of the LENGTH of a horizontal full court from the LEFT baseline (baskets near 5 and 95); teams change ends at half-time. Metres (x / 100 x 28) are an inference. |
| y | integer | Court y position: integer percent (0-100) of the court WIDTH from the BOTTOM sideline (baskets near 50), verified from the app's drawing code (top = 100 - y). Metres (y / 100 x 15) are an inference. |
| made | logical | True when the attempt was made (isSucceed). |

## Details

Source, terms of use, request pacing, seasons, coverage and error
classes of this family: see the notes in
[`tbf_seasons()`](https://wehoop.sportsdataverse.org/reference/tbf_seasons.md).

## See also

[family_tbf](https://wehoop.sportsdataverse.org/reference/family_tbf.md)
lists every function in this family.

## Examples

``` r
# \donttest{
  try(tbf_shots(match_id = 346279))
#> Error in tbf_shots(match_id = 346279) : 
#>   miniappapi.tbf.org.tr/webapi-service/api/Match/mac-header answered HTTP
#> 403: <!DOCTYPE html><html lang="en-US"><head><title>Just a
#> moment...</title><meta http-equiv="Content-Type" content="text/html;
#> charset=UTF-8"><meta http-equiv="X-UA-Compatible" content="IE=Edge"><meta nam
# }
```
