# Women's College Basketball Win Probability Model

**Win probability (WP) is the chance the home team goes on to win, given
the score, the time left, who has the ball and how good the two teams
are. Every play in `wehoop`’s women’s college basketball play-by-play
carries it.**
[`load_wbb_pbp()`](https://wehoop.sportsdataverse.org/reference/load_wbb_game_rosters.md)
returns two model columns on each play: `home_win_prob`, the in-game
probability, and `pregame_home_prob`, the probability before tip-off
that the in-game model starts from. There is no separate WP file to fall
out of sync with the plays.

This article explains what the model estimates, how it is built, and how
well its probabilities match what actually happened over a full season.
It condenses the official model card in the [wehoop-wbb-data
repository](https://github.com/sportsdataverse/wehoop-wbb-data/blob/main/docs/models/wp_enrich.md);
numbers quoted from that card are labeled as such, and the main
calibration results are recomputed below from the published data.

## What the model estimates

| Column | Meaning |
|----|----|
| `home_win_prob` | Probability the home team wins, after this play |
| `pregame_home_prob` | Probability the home team wins, before the game, from team ratings as of that day |

The away team’s probability is `1 - home_win_prob`.

The pregame prior rates each team on the season’s games before that day,
with last season’s rating, pulled toward the average, blended in as if
it were three extra games. It is **not** a betting line. Seasons through
2008 have no turnovers in ESPN’s box scores, so they keep an older
weekly rating, and 2009 has no rated season before it to blend in.

The play-by-play also carries `game_spread`, `home_favorite`,
`game_spread_available` and `home_team_spread`. They hold a real betting
line where ESPN published one, a small share of women’s games, and are
`NA` everywhere else. `game_spread` is negative when the home team is
favored. The WP model does not use them.

The play-by-play also has `espn_home_wp`, ESPN’s own win probability
where ESPN publishes one. It is a separate model from `home_win_prob`.

## How the model works

As reported in the model card, the in-game model is an XGBoost
classifier over game state:

- the score margin;
- the square root of the time left, and the margin divided by it (a lead
  matters more as time runs out);
- the pregame prior, on the logit scale;
- which team has possession.

It is fitted on the 2022, 2023 and 2025 seasons and applied to every
published season, so 2024 and 2026 are seasons it never saw. Women’s
college basketball was played in halves before the 2015-16 season and in
quarters since. The game-state features do not depend on the period
structure, and the card measures how well the model transfers to the
halves era rather than assuming it (see
[below](#does-it-work-on-an-era-it-never-saw)).

## Loading the play-by-play

``` r

library(wehoop)
library(dplyr)
library(ggplot2)
# the logos also need sdvplotR: install.packages("sdvplotR")
```

``` r

pbp <- load_wbb_pbp(seasons = 2026) |>
  select(game_id, order_index, period_number, clock_display_value,
         home_team_name, away_team_name, home_team_id, away_team_id, home_score, away_score,
         home_win_prob, pregame_home_prob, text)

nrow(pbp)
#> [1] 2824090
length(unique(pbp$game_id))
#> [1] 6011
```

Each game’s outcome is its final score. Games that end tied in the data
(a data artifact, since basketball games cannot end tied) are excluded.

``` r

outcomes <- pbp |>
  group_by(game_id) |>
  summarise(final_home = max(home_score, na.rm = TRUE),
            final_away = max(away_score, na.rm = TRUE), .groups = "drop") |>
  filter(final_home != final_away) |>
  mutate(home_win = as.integer(final_home > final_away))

plays <- pbp |>
  inner_join(outcomes, by = "game_id") |>
  filter(!is.na(home_win_prob))

c(plays = nrow(plays), games = nrow(outcomes),
  home_win_rate = round(mean(outcomes$home_win), 3),
  mean_home_win_prob = round(mean(plays$home_win_prob), 3))
#>              plays              games      home_win_rate mean_home_win_prob 
#>        2824090.000           6011.000              0.625              0.636
```

The mean predicted probability sitting close to the realized home win
rate is the first, coarsest calibration check. Home-court advantage in
college basketball is large, and both numbers reflect it.

## How well calibrated is it?

### Brier score

The Brier score is the mean squared difference between the predicted
probability and the outcome (1 for a home win, 0 for a loss). Lower is
better. A model that always predicted the season’s home win rate is the
baseline to beat.

``` r

home_rate <- mean(plays$home_win)

plays |>
  summarise(
    brier_in_game = mean((home_win_prob - home_win)^2),
    brier_baseline = mean((home_rate - home_win)^2),
    brier_pregame_prior = mean((pregame_home_prob - home_win)^2, na.rm = TRUE)
  ) |>
  mutate(skill_vs_baseline = 1 - brier_in_game / brier_baseline)
#> # A tibble: 1 × 4
#>   brier_in_game brier_baseline brier_pregame_prior skill_vs_baseline
#>           <dbl>          <dbl>               <dbl>             <dbl>
#> 1        0.0982          0.234               0.151             0.580
```

As reported in the model card for the same season, the in-game Brier
score is 0.0989 against a baseline of 0.2342, and the pregame prior
alone scores 0.1516. The in-game model beating its own prior is the
value the play-by-play state adds.

### Reliability diagram

Group plays into 20 bins by predicted probability and compare each bin’s
average prediction with how often the home team actually won. A
calibrated model’s points fall on the diagonal.

``` r

calib <- plays |>
  mutate(bin = cut(home_win_prob, breaks = seq(0, 1, by = 0.05), include.lowest = TRUE)) |>
  group_by(bin) |>
  summarise(plays = n(), predicted = mean(home_win_prob),
            observed = mean(home_win), .groups = "drop")

# Mean absolute gap between predicted and observed across the 20 bins
mean(abs(calib$predicted - calib$observed))
#> [1] 0.01608705
```

``` r

ggplot(calib, aes(predicted, observed)) +
  geom_abline(linetype = "dashed", color = "grey60") +
  geom_line(color = "#221A4D") +
  geom_point(aes(size = plays), color = "#221A4D") +
  scale_size_area(max_size = 5, labels = scales::comma) +
  coord_equal() +
  labs(
    title = "Reliability: 2025-26 women's college basketball",
    x = "Predicted home win probability", y = "Observed home win frequency",
    size = "Plays",
    caption = "Data: wehoop::load_wbb_pbp(seasons = 2026)"
  ) +
  theme_minimal()
```

![Reliability diagram for 2025-26 NCAA women's in-game win probability:
20 bins of predicted probability against observed home win frequency,
close to the
diagonal.](womens-college-basketball-win-probability-model_files/figure-html/reliability-1.png)

### Does it get sharper as the game goes on?

Uncertainty should resolve as time runs out, so the Brier score should
fall period by period.

``` r

plays |>
  filter(period_number <= 4) |>
  group_by(period_number) |>
  summarise(plays = n(), brier = mean((home_win_prob - home_win)^2), .groups = "drop")
#> # A tibble: 4 × 3
#>   period_number  plays  brier
#>           <int>  <int>  <dbl>
#> 1             1 657110 0.138 
#> 2             2 695290 0.115 
#> 3             3 711492 0.0900
#> 4             4 740981 0.0533
```

### Does it work on an era it never saw?

As reported in the model card, the same model applied to the 2012-13
season, from the halves era and never seen in training, scores a Brier
of 0.0959 against a baseline of 0.2313 (58.5% better than the baseline,
against 57.8% in the 2025-26 season), with a 20-bin calibration error of
0.0156 against 0.0178. It works as well on halves as on quarters.

## A game, told by its win probability

The column tells the story of a comeback without any narrative input.
Here is the 2025-26 game in which the eventual winner’s win probability
fell lowest. To avoid showcasing a data glitch, keep only games whose
play-by-play runs to the end: the probability on the last play must
already agree with the result. ESPN writes some plays late, so read a
game in `order_index`, its corrected play order, rather than
`game_play_number`.

``` r

comeback <- plays |>
  arrange(game_id, order_index) |>
  group_by(game_id) |>
  summarise(
    winner_low = if_else(first(home_win) == 1, min(home_win_prob), min(1 - home_win_prob)),
    last_play_gap = abs(last(home_win_prob) - first(home_win)),
    home = first(home_team_name), away = first(away_team_name),
    home_id = first(home_team_id), away_id = first(away_team_id),
    final = paste(first(final_away), "-", first(final_home)),
    .groups = "drop"
  ) |>
  filter(last_play_gap < 0.05) |>
  arrange(winner_low) |>
  slice(1)

comeback
#> # A tibble: 1 × 8
#>     game_id winner_low last_play_gap home      away     home_id away_id final   
#>       <int>      <dbl>         <dbl> <chr>     <chr>      <int>   <int> <chr>   
#> 1 401825222   0.000992        0.0128 Minnesota Maryland     135     120 100 - 99
```

``` r

plays |>
  filter(game_id == comeback$game_id) |>
  arrange(order_index) |>
  ggplot(aes(order_index, home_win_prob)) +
  geom_hline(yintercept = 0.5, color = "grey70") +
  geom_step(color = "#221A4D") +
  # the home team at 100%, the away team at 0%
  sdvplotR::geom_sdv_logos(
    aes(x = 8, y = y, team = team),
    data = tibble(y = c(0.93, 0.07), team = as.character(c(comeback$home_id, comeback$away_id))),
    league = "wbb", id_system = "team_id", width = 0.08
  ) +
  scale_y_continuous(labels = scales::percent, limits = c(0, 1)) +
  labs(
    title = paste0(comeback$away, " at ", comeback$home, " (", comeback$final, ")"),
    subtitle = "Home team win probability, play by play",
    x = "Play number", y = "Home win probability",
    caption = "Data: wehoop::load_wbb_pbp(seasons = 2026)"
  ) +
  theme_minimal()
```

![Line chart of the home team's in-game win probability over the course
of the 2025-26 NCAA women's game with the biggest
comeback.](womens-college-basketball-win-probability-model_files/figure-html/trace-1.png)

## Which seasons have the columns?

Every published season. The publish step refuses to upload a
play-by-play file without them. For example, a season from the halves
era:

``` r

old <- load_wbb_pbp(seasons = 2015)
round(mean(is.finite(old$home_win_prob)), 3)
#> [1] 1
```

Seasons 2009 on were scored again on December 28, 2026, with the pregame
prior described above. As reported in the model card, the pregame Brier
score over those 55,335 games fell from 0.1680 to 0.1487. A file you
downloaded earlier has the older numbers.

## Limitations

- **Missing game state.** Foul counts, the bonus and timeouts remaining
  are not model inputs, so late-game probabilities in close games ignore
  them.
- **Three recent training seasons.** The model is fitted on 2022, 2023
  and 2025. The older-era test above bounds the error from applying it
  elsewhere, but does not remove it.
- **The prior is only results.** It knows nothing of injuries, transfers
  or lineups, and in the first weeks of a season it leans on last
  season.
- **Few betting lines.** Most women’s games have no spread in the
  play-by-play, so check `game_spread_available` before using one.

## Where to go next

- [Women’s college team
  ratings](https://wehoop.sportsdataverse.org/articles/womens-college-basketball-team-ratings-model.md):
  opponent-adjusted team strength.
- [Women’s college
  RAPM](https://wehoop.sportsdataverse.org/articles/womens-college-basketball-rapm-model.md)
  and [player
  value](https://wehoop.sportsdataverse.org/articles/womens-college-basketball-player-value-model.md):
  player-level models.
- [WBB
  Cookbook](https://wehoop.sportsdataverse.org/articles/wbb-cookbook.md):
  more recipes with the play-by-play.
- [Getting
  Started](https://wehoop.sportsdataverse.org/articles/getting-started-wehoop.md):
  the glossary of terms.
- The [women’s college release
  loaders](https://wehoop.sportsdataverse.org/reference/index.html#women-s-college-basketball-data-functions)
  in the function reference.

## Citation

``` bibtex
@misc{wehoop_wbb_win_probability,
  author = {Saiem Gilani},
  title = {Women's College Basketball Win Probability Model},
  url = {https://wehoop.sportsdataverse.org/articles/womens-college-basketball-win-probability-model.html},
  year = {2026}
}
```
