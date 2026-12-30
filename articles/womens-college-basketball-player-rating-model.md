# Women's College Basketball Player Rating Model

**How good is this player?** The box score says what they did. On-court
results say what happened to the score while they played.
[`load_ncaa_wbb_blended_rating()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_blended_rating.md)
returns one rating that uses both: it starts from the box score, then
moves toward the on-court results. It is in points per 100 possessions
against an average Division I player.

The numbers under [How did it do?](#how-did-it-do) come from the test in
the [sportsdataverse-py
write-up](https://py.sportsdataverse.org/docs/guides/models/college-blended-rating).
Everything else is computed here from the published ratings.

## Which rating should I use?

`wehoop` has three league-wide ratings of college players. They answer
different questions, so don’t rank players from two of them together.

| Loader | Reads | Use it for |
|----|----|----|
| [`load_ncaa_wbb_blended_rating()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_blended_rating.md) | Box score, minutes, team strength, last season and on-court results | The best single guess at how good a player is |
| [`load_ncaa_wbb_rapm()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_lineups.md) | On-court results only | What happened with the player on the floor ([article](https://wehoop.sportsdataverse.org/articles/womens-college-basketball-rapm-model.md)) |
| [`load_wbb_player_value()`](https://wehoop.sportsdataverse.org/reference/load_wbb_player_value.md) | Box score only | What the box score alone says ([article](https://wehoop.sportsdataverse.org/articles/womens-college-basketball-player-value-model.md)) |

## Loading the ratings

``` r

library(wehoop)
library(dplyr)
library(ggplot2)

ratings <- load_ncaa_wbb_blended_rating(seasons = 2026)

ratings |>
  summarise(players = n(), rated = sum(has_rating))
#> # A tibble: 1 × 2
#>   players rated
#>     <int> <int>
#> 1    4599  2942
```

There is one row per player and season, starting with 2013 (2012-13). A
player needs 1,000 possessions, offense and defense together, to get a
rating. The others are listed with `has_rating` `FALSE` and an empty
rating. That means not rated, not average.

``` r

ratings |>
  filter(has_rating) |>
  arrange(desc(rating)) |>
  select(player, team, class, off_poss, offense, defense, rating) |>
  mutate(across(offense:rating, \(x) round(x, 1))) |>
  head(15)
#> # A tibble: 15 × 7
#>    player            team             class off_poss offense defense rating
#>    <chr>             <chr>            <chr>    <int>   <dbl>   <dbl>  <dbl>
#>  1 Sarah Strong      UConn            So.       1963    12.8    11.8   24.7
#>  2 Lauren Betts      UCLA             Sr.       1791    11.7     8.7   20.4
#>  3 Hannah Hidalgo    Notre Dame       Jr.       2356    13.8     5.9   19.7
#>  4 Madina Okot       South Carolina   Sr.       1677     8.1    11.5   19.6
#>  5 MiLaysia Fulwiley LSU              Jr.       1565    10.8     8.7   19.5
#>  6 Joyce Edwards     South Carolina   So.       2268    10.3     7.5   17.7
#>  7 Brooklyn Meyer    South Dakota St. Sr.       1769    11.1     6.5   17.5
#>  8 Madison Booker    Texas            Jr.       2320    10.8     6.7   17.4
#>  9 Oluchi Okananwa   Maryland         Jr.       1664    10.6     6.5   17.2
#> 10 Kyla Oldacre      Texas            Sr.       1517     7.3     9.7   16.9
#> 11 Talaysia Cooper   Tennessee        Jr.       1469    11.1     5.5   16.6
#> 12 Mikayla Blakes    Vanderbilt       So.       2191    13.5     3.1   16.6
#> 13 Raegan Beers      Oklahoma         Sr.       1697     8.5     7.9   16.4
#> 14 Azzi Fudd         UConn            Sr.       2098    10.9     5.2   16.1
#> 15 Kiki Rice         UCLA             Sr.       2030    10.7     5.2   15.9
```

`rating` is `offense` plus `defense`, and higher is better in all three,
defense included. Read the list in tiers, not as an exact order.

## How it works

1.  **The start.** The player’s box score and minutes, how strong the
    team is, last season’s rating, and whether they are new to college
    basketball.
2.  **The update.** Every stretch of play with the same ten players on
    the floor. A player whose team did better or worse than expected in
    those stretches moves up or down. Results from last season count
    too, but less.

Each season is rated on its own games and on earlier seasons only.

## Players and their teams

`team_rating` is the team’s own rating on the same scale. Good teams
have good players, but some strong players are on weak teams:

``` r

rated <- ratings |>
  filter(has_rating, !is.na(team_rating))

ggplot(rated, aes(team_rating, rating)) +
  geom_hline(yintercept = 0, colour = "grey70") +
  geom_point(alpha = 0.25, size = 0.9, colour = "#221A4D") +
  labs(
    title = "Player rating against team rating, 2025-26",
    subtitle = "Women's Division I players with 1,000+ possessions",
    x = "Team rating (points per 100 possessions)",
    y = "Player rating (points per 100 possessions)",
    caption = "Data: wehoop::load_ncaa_wbb_blended_rating()"
  ) +
  theme_minimal()
```

![Scatter plot of each rated player's rating against the team's rating
in 2025-26 women's college basketball. The two rise together, with a
wide spread of players on every
team.](womens-college-basketball-player-rating-model_files/figure-html/team-1.png)

The five best rated players on teams below the Division I average:

``` r

rated |>
  filter(team_rating < 0) |>
  slice_max(rating, n = 5) |>
  select(player, team, class, rating, team_rating) |>
  mutate(across(c(rating, team_rating), \(x) round(x, 1)))
#> # A tibble: 5 × 5
#>   player                team        class rating team_rating
#>   <chr>                 <chr>       <chr>  <dbl>       <dbl>
#> 1 Adrianna Smith        Maine       Sr.     13.2        -0.5
#> 2 Antoniette Emma-Nnopu Weber St.   Sr.     11.1        -9.9
#> 3 Gianna Corbitt        Chattanooga So.      9.6        -3.6
#> 4 Charlotte O'Keefe     UTRGV       Sr.      9.2        -5.2
#> 5 Jayda McNabb          Air Force   Jr.      9.2        -5.3
```

## Following a player across seasons

stats.ncaa.org gives a player a new `player_id` every season.
`person_id` stays the same, so use it to join seasons. About 2 in 100
returning players still get a new one.

``` r

two <- load_ncaa_wbb_blended_rating(seasons = 2025:2026) |>
  filter(has_rating)

pairs <- inner_join(
  two |> filter(season == 2025) |> select(person_id, rating_2025 = rating),
  two |> filter(season == 2026) |> select(person_id, rating_2026 = rating),
  by = "person_id", relationship = "one-to-one"
)
c(players = nrow(pairs), r = round(cor(pairs$rating_2025, pairs$rating_2026), 2))
#> players       r 
#> 1513.00    0.89
```

That correlation is high partly by design: last season’s rating is one
of the things the new one starts from. It isn’t evidence that the rating
is right. The next section is.

## How did it do?

The rule was written before anything was fitted: rate players through
January, then predict the margin of every later stretch of play. The
error is squared points per 100 possessions, over the 2023 to 2026
seasons (7,601 games). Each row says how much lower this rating’s error
was than a rival’s, with a 95% range from whole games.

| Rival                            | Lower error by         | Seasons won |
|----------------------------------|------------------------|-------------|
| Box score alone                  | 3.18 (2.34 to 3.98)    | 4 of 4      |
| On-court results alone           | 11.09 (9.49 to 12.67)  | 4 of 4      |
| Team ratings alone               | 18.67 (16.75 to 20.55) | 4 of 4      |
| Its own start, before the update | 0.15 (0.06 to 0.25)    | 2 of 4      |

A season counts as won when its own 95% range is on the rating’s side of
zero. These are small steps: the error itself is about 2,674, and most
of that is the luck of a few possessions.

It also said the most about the next season. Its correlation with a
player’s on-court results a year later was 0.72, against 0.70 for the
box score alone and 0.67 for this season’s on-court results.

## Limitations

- **The on-court part adds very little.** Most of the rating is its
  start, as the last row of the table shows.
- **It is no better at the margin of a whole game.** Its typical miss is
  9.61 points, against 9.60 for the box score alone and 9.55 for team
  ratings alone.
- **The box score rival doesn’t use minutes, and this rating does.** So
  it isn’t a win over every possible box score rating.
- **Only 2026 was fully unseen.** An earlier study had looked at a box
  score rating on 2016 to 2025. In 2026 this rating beat the box score
  alone by 3.2.
- **`low_80` and `high_80` are empty so far.** They are not error bars.
  They say where a rating should stand at the end of the season in
  progress, and only a file built between February 1 and the end of
  March fills them in.
- **The season in progress is a snapshot.** The help page of
  [`load_ncaa_wbb_blended_rating()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_blended_rating.md)
  says how recent it is.

## Where to go next

- [Women’s college
  RAPM](https://wehoop.sportsdataverse.org/articles/womens-college-basketball-rapm-model.md),
  [player
  value](https://wehoop.sportsdataverse.org/articles/womens-college-basketball-player-value-model.md),
  [team
  ratings](https://wehoop.sportsdataverse.org/articles/womens-college-basketball-team-ratings-model.md)
  and [win
  probability](https://wehoop.sportsdataverse.org/articles/womens-college-basketball-win-probability-model.md).
- Reference:
  [`load_ncaa_wbb_blended_rating()`](https://wehoop.sportsdataverse.org/reference/load_ncaa_wbb_blended_rating.md).

## Citation

``` bibtex
@misc{wehoop_wbb_player_rating,
  author = {Saiem Gilani},
  title = {Women's College Basketball Player Rating Model},
  url = {https://wehoop.sportsdataverse.org/articles/womens-college-basketball-player-rating-model.html},
  year = {2026}
}
```
