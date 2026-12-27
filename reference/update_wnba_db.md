# **Build/update wehoop WNBA play-by-play database**

update_wnba_db() updates or creates a database with `wehoop` play by
play data of all completed and available games since 2002.

## Usage

``` r
update_wnba_db(
  dbdir = tools::R_user_dir("wehoop", "data"),
  dbname = "wehoop_db",
  tblname = "wehoop_wnba_pbp",
  force_rebuild = FALSE,
  db_connection = NULL,
  datasets = NULL,
  seasons = TRUE
)
```

## Arguments

- dbdir:

  Directory in which the database is or shall be located. Defaults to
  the per-user data directory `tools::R_user_dir("wehoop", "data")`, so
  nothing is written to the working directory unless you ask for it
  (`dbdir = "."`).

- dbname:

  File name of an existing or desired SQLite database within `dbdir`

- tblname:

  The name of the play by play data table within the database

- force_rebuild:

  Hybrid parameter (logical or numeric) to rebuild parts of or the
  complete play by play data table within the database (please see
  details for further information)

- db_connection:

  A `DBIConnection` object, as returned by
  [`DBI::dbConnect()`](https://dbi.r-dbi.org/reference/dbConnect.html)
  (please see details for further information)

- datasets:

  Optional character vector of dataset shortnames. When `NULL` (the
  default) the legacy behavior is preserved: the play-by-play table
  `tblname` is created/updated. When supplied, only the requested
  datasets are written (one table per dataset, named `wnba_<dataset>` –
  e.g. `wnba_rosters`, `wnba_player_stats`). Valid values: `"pbp"`,
  `"team_box"`, `"player_box"`, `"schedule"`, `"rosters"`,
  `"player_stats"`, `"team_stats"`, `"standings"`, `"draft"`, `"shots"`,
  `"game_rosters"`, `"officials"`.

- seasons:

  Optional integer vector of seasons. Forwarded to the dataset loaders
  only when `datasets` is supplied. Defaults to all available seasons
  for the dataset (`seasons = TRUE`).

## Value

Logical TRUE/FALSE

## Details

This function creates and updates a data table with the name `tblname`
within a SQLite database (other drivers via `db_connection`) located in
`dbdir` and named `dbname`. The data table combines all play by play
data for every available game back to the 2002 season and adds the most
recent completed games as soon as they are available for `wehoop`.

A new table downloads every published season (about 0.1 GB; the table
takes about 1.2 GB), and writes one season at a time. On an existing
table, each season that lacks a published game is downloaded again and
replaced; a season whose download fails keeps its rows, with a warning.

The argument `force_rebuild` is of hybrid type. It can rebuild the play
by play data table either for the whole wehoop era (with
`force_rebuild = TRUE`) or just for specified seasons (e.g.
`force_rebuild = c(2019, 2020)`). Please note the following behavior:

- `force_rebuild = TRUE`: The data table with the name `tblname` will be
  removed completely and rebuilt from scratch. This is helpful when new
  columns are added during the Off-Season.

- `force_rebuild = c(2019, 2020)`: The data table with the name
  `tblname` will be preserved and only rows from the 2019 and 2020
  seasons will be deleted and re-added. This is intended to be used for
  ongoing seasons because ESPN's data provider can make changes to the
  underlying data during the week.

The parameter `db_connection` is intended for advanced users who want to
use other DBI drivers, such as MariaDB, Postgres or odbc. Please note
that the arguments `dbdir` and `dbname` are dropped in case a
`db_connection` is provided but the argument `tblname` will still be
used to write the data table into the database.
