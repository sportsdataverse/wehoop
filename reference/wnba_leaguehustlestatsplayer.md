# **Get WNBA Stats API League Hustle Stats Player**

`wnba_leaguehustlestatsplayer()`,
`wnba_leaguehustlestatsplayerleaders()`, `wnba_leaguehustlestatsteam()`
and `wnba_leaguehustlestatsteamleaders()` are defunct since wehoop
3.0.0: the WNBA Stats endpoint no longer returns data, so they raise an
error. They stay exported for now and will be removed in a future
release (no earlier than 3.2.0).

## Usage

``` r
wnba_leaguehustlestatsplayer(
  college = "",
  conference = "",
  country = "",
  date_from = "",
  date_to = "",
  division = "",
  draft_pick = "",
  draft_year = "",
  height = "",
  last_n_games = 0,
  league_id = "10",
  location = "",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  po_round = "",
  per_mode = "Totals",
  player_experience = "",
  player_position = "",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  weight = "",
  ...
)

wnba_leaguehustlestatsplayerleaders(
  college = "",
  conference = "",
  country = "",
  date_from = "",
  date_to = "",
  division = "",
  draft_pick = "",
  draft_year = "",
  height = "",
  last_n_games = 0,
  league_id = "10",
  location = "",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  po_round = "",
  per_mode = "Totals",
  player_experience = "",
  player_position = "",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  weight = "",
  ...
)

wnba_leaguehustlestatsteam(
  college = "",
  conference = "",
  country = "",
  date_from = "",
  date_to = "",
  division = "",
  draft_pick = "",
  draft_year = "",
  height = "",
  last_n_games = 0,
  league_id = "10",
  location = "",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  po_round = "",
  per_mode = "Totals",
  player_experience = "",
  player_position = "",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  weight = "",
  ...
)

wnba_leaguehustlestatsteamleaders(
  college = "",
  conference = "",
  country = "",
  date_from = "",
  date_to = "",
  division = "",
  draft_pick = "",
  draft_year = "",
  height = "",
  last_n_games = 0,
  league_id = "10",
  location = "",
  month = 0,
  opponent_team_id = 0,
  outcome = "",
  po_round = "",
  per_mode = "Totals",
  player_experience = "",
  player_position = "",
  season = most_recent_wnba_season() - 1,
  season_segment = "",
  season_type = "Regular Season",
  team_id = "",
  vs_conference = "",
  vs_division = "",
  weight = "",
  ...
)
```

## Arguments

- college:

  college

- conference:

  conference

- country:

  country

- date_from:

  date_from

- date_to:

  date_to

- division:

  division

- draft_pick:

  draft_pick

- draft_year:

  draft_year

- height:

  height

- last_n_games:

  last_n_games

- league_id:

  league_id

- location:

  location

- month:

  month

- opponent_team_id:

  opponent_team_id

- outcome:

  outcome

- po_round:

  po_round

- per_mode:

  per_mode

- player_experience:

  player_experience

- player_position:

  player_position

- season:

  season

- season_segment:

  season_segment

- season_type:

  season_type

- team_id:

  team_id

- vs_conference:

  vs_conference

- vs_division:

  vs_division

- weight:

  weight

- ...:

  Additional arguments passed to an underlying function like httr.

## Value

Returns a named list of data frames: HustleStatsPlayer

**HustleStatsPlayer**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| AGE | character | Player age (in years). |
| G | character | Games played. |
| MIN | character | Minutes played. |
| CONTESTED_SHOTS | character | Defensively contested shots. |
| CONTESTED_SHOTS_2PT | character | Contested two-point shots. |
| CONTESTED_SHOTS_3PT | character | Contested three-point shots. |
| DEFLECTIONS | character | Defensive deflections. |
| CHARGES_DRAWN | character | Charges drawn. |
| SCREEN_ASSISTS | character | Screen assists (resulting in a basket). |
| SCREEN_AST_PTS | character | Points teammates scored off screen assists. |
| OFF_LOOSE_BALLS_RECOVERED | character | Loose balls recovered on offense. |
| DEF_LOOSE_BALLS_RECOVERED | character | Loose balls recovered on defense. |
| LOOSE_BALLS_RECOVERED | character | Loose balls recovered. |
| PCT_LOOSE_BALLS_RECOVERED_OFF | character | Share of loose balls recovered that came on offense (0-1). |
| PCT_LOOSE_BALLS_RECOVERED_DEF | character | Share of loose balls recovered that came on defense (0-1). |
| OFF_BOXOUTS | character | Box-outs on offense. |
| DEF_BOXOUTS | character | Box-outs on defense. |
| BOX_OUT_PLAYER_TEAM_REBS | character | Box-outs by the player that ended in a rebound for the team. |
| BOX_OUT_PLAYER_REBS | character | Box-outs by the player that ended in a rebound for the player boxing out. |
| BOX_OUTS | character | Box-outs executed. |
| PCT_BOX_OUTS_OFF | character | Share of box-outs that came on offense (0-1). |
| PCT_BOX_OUTS_DEF | character | Share of box-outs that came on defense (0-1). |
| PCT_BOX_OUTS_TEAM_REB | character | Share of box-outs that ended in a rebound for the team (0-1). |
| PCT_BOX_OUTS_REB | character | Share of box-outs that ended in a rebound for the player (0-1). |

Returns a named list of data frames: PlayerChargesDrawnLeaders,
PlayerContestedShotsLeaders, PlayerDeflectionsLeaders,
PlayerLooseBallLeaders, PlayerScreenAssistLeaders, Table5

**PlayerContestedShotsLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| AGE | character | Player age (in years). |
| RANK | character | Whether to include statistical ranks in the returned table. |
| CONTESTED_SHOTS | character | Defensively contested shots. |

**PlayerChargesDrawnLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| AGE | character | Player age (in years). |
| RANK | character | Whether to include statistical ranks in the returned table. |
| CHARGES_DRAWN | character | Charges drawn. |

**PlayerDeflectionsLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| AGE | character | Player age (in years). |
| RANK | character | Whether to include statistical ranks in the returned table. |
| DEFLECTIONS | character | Defensive deflections. |

**PlayerLooseBallLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| AGE | character | Player age (in years). |
| RANK | character | Whether to include statistical ranks in the returned table. |
| LOOSE_BALLS_RECOVERED | character | Loose balls recovered. |

**PlayerScreenAssistLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| AGE | character | Player age (in years). |
| RANK | character | Whether to include statistical ranks in the returned table. |
| SCREEN_ASSISTS | character | Screen assists (resulting in a basket). |

**Table5**

|  |  |  |
|----|----|----|
| col_name | types | description |
| PLAYER_ID | character | Unique player identifier. |
| PLAYER_NAME | character | Player name. |
| TEAM_ID | character | Unique team identifier. |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| AGE | character | Player age (in years). |
| RANK | character | Whether to include statistical ranks in the returned table. |
| BOX_OUTS | character | Box-outs executed. |

Returns a named list of data frames: HustleStatsTeam

**HustleStatsTeam**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| MIN | character | Minutes played. |
| CONTESTED_SHOTS | character | Defensively contested shots. |
| CONTESTED_SHOTS_2PT | character | Contested two-point shots. |
| CONTESTED_SHOTS_3PT | character | Contested three-point shots. |
| DEFLECTIONS | character | Defensive deflections. |
| CHARGES_DRAWN | character | Charges drawn. |
| SCREEN_ASSISTS | character | Screen assists (resulting in a basket). |
| SCREEN_AST_PTS | character | Points teammates scored off screen assists. |
| OFF_LOOSE_BALLS_RECOVERED | character | Loose balls recovered on offense. |
| DEF_LOOSE_BALLS_RECOVERED | character | Loose balls recovered on defense. |
| LOOSE_BALLS_RECOVERED | character | Loose balls recovered. |
| PCT_LOOSE_BALLS_RECOVERED_OFF | character | Share of loose balls recovered that came on offense (0-1). |
| PCT_LOOSE_BALLS_RECOVERED_DEF | character | Share of loose balls recovered that came on defense (0-1). |
| OFF_BOXOUTS | character | Box-outs on offense. |
| DEF_BOXOUTS | character | Box-outs on defense. |
| BOX_OUTS | character | Box-outs executed. |
| PCT_BOX_OUTS_OFF | character | Share of box-outs that came on offense (0-1). |
| PCT_BOX_OUTS_DEF | character | Share of box-outs that came on defense (0-1). |

Returns a named list of data frames: Table5, Table6,
TeamChargesDrawnLeaders, TeamContestedShotsLeaders,
TeamDeflectionsLeaders, TeamLooseBallLeaders, TeamScreenAssistLeaders

**TeamContestedShotsLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| RANK | character | Whether to include statistical ranks in the returned table. |
| CONTESTED_SHOTS | character | Defensively contested shots. |

**TeamChargesDrawnLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| RANK | character | Whether to include statistical ranks in the returned table. |
| CHARGES_DRAWN | character | Charges drawn. |

**TeamDeflectionsLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| RANK | character | Whether to include statistical ranks in the returned table. |
| DEFLECTIONS | character | Defensive deflections. |

**TeamLooseBallLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| RANK | character | Whether to include statistical ranks in the returned table. |
| LOOSE_BALLS_RECOVERED | character | Loose balls recovered. |

**TeamScreenAssistLeaders**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| RANK | character | Whether to include statistical ranks in the returned table. |
| SCREEN_ASSISTS | character | Screen assists (resulting in a basket). |

**Table5**

|  |  |  |
|----|----|----|
| col_name | types | description |
| TEAM_ID | character | Unique team identifier. |
| TEAM_NAME | character | Full team display name (e.g. 'Las Vegas Aces'). |
| TEAM_ABBREVIATION | character | Short team abbreviation (e.g. 'LAS'). |
| RANK | character | Whether to include statistical ranks in the returned table. |
| BOX_OUTS | character | Box-outs executed. |

**Table6**

Same columns as the **Table5** table above.

## Details

     wnba_leaguehustlestatsplayer(league_id = '10')
     wnba_leaguehustlestatsplayer(league_id = '10', team_id = '1611661324')

      wnba_leaguehustlestatsplayerleaders(league_id = '10')

     wnba_leaguehustlestatsteam(league_id = '10')

      wnba_leaguehustlestatsteamleaders(league_id = '10')

## See also

Other WNBA Hustle Functions:
[`wnba_boxscoresummaryv2()`](https://wehoop.sportsdataverse.org/reference/wnba_boxscoreplayertrackv2.md)

## Author

Saiem Gilani
