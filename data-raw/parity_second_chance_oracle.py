"""Re-capture wehoop's second-chance parity oracle from sdv-py.

Inputs are real released games, read with sdv-py's loaders (``load_wnba_*`` / ``load_wbb_*``: the wehoop data
releases), projected to the columns the second-chance count reads (plus ``season`` and ``season_type``) and
written next to the oracle so the R test replays them without sdv-py or a network. Groups (the plays of a group go to sdv-py in one call):

* ``wnba`` (2024): 401620350 and 401620226 (overtime), sdv-py's own fixtures; 401620263, the season's first game
  with a technical free throw by the offense inside a window (counted); 401620178, the first with a third chance.
* ``wbb`` (2025, no ``points_attempted`` column): 401724564, 401718040 and 401700493 (overtime), sdv-py's own
  fixtures; 401724048 (an and-one free throw logged before its layup: the running score dips); 401700527, the first
  game whose free throws are all marked non-shooting (counted by play type); 401708179, the first with
  ``sc_pts_unattributed`` non-zero; 401714945, the first with a window shot whose shooter is null; 401700473, the
  first with a third chance.
* ``wbb15`` (2015, two halves, ``points_attempted`` present): the season's first game.
* ``wnba25`` (2025): 401736153, Kelsey Plum's technical free throw before the third quarter's first play that
  names an offense, after a second quarter that ends on an offensive rebound (it belongs to no possession).
* ``wbb26`` (2025-26): 401824213, a stretch the feed wrote with the sides' scores swapped (put back first).

Cases (``pbp_<case>_<group>.parquet``): ``released`` (as above), ``no_points_attempted`` (the column dropped: the
text rule reads a three), ``legacy_xy`` (``x_legacy`` / ``y_legacy`` from sdv-py's ``shot_coordinates``, no
``points_attempted``: the arc rule), ``no_passer`` (``athlete_id_2`` dropped: the text credits an assist; the
player box raises), ``mid_game`` (each game cut at a play: a game in progress), ``shuffled`` (rows reversed and
``game_play_number`` as text: "10" must sort after "2"), ``reflagged`` (the flag columns already present, with
wrong values: recomputed), ``period_clock`` (the clock as ``start_period_seconds_remaining``), ``heave`` (a missed
and a made window shot retyped "Heave Jump Shot": the miss is no attempt), ``no_offense`` (one game's plays cut to
those that name no offense: no team rows, NA flags), ``nulls`` (a null running score, shot and rebound clock,
period number and rebound team in 401620226) and ``empty`` (no plays). An edit case keeps only the
games it needs.

Oracles (one parquet per frame, ``case`` and ``grp`` in front): ``sc_plays_oracle`` (``row``, 1-based, and the six
flag columns), ``sc_team_box_oracle``, ``sc_player_box_oracle`` (with the player box), ``sc_player_nobox_oracle``
(without), ``sc_team_season_oracle`` / ``sc_player_season_oracle`` (on ``season_*_input.parquet``: the released
boxes with ``season``, ``season_type`` and ``points`` joined on, plus ``one_game_no_points`` and ``no_points``).
``sc_cases.parquet`` lists every case and group with ``player_error`` (the player box raises).

Run: ``export SDV_PY_ROOT=<sdv-py checkout at the pinned commit>; uv run --project "$SDV_PY_ROOT" python
data-raw/parity_second_chance_oracle.py`` (``SC_CACHE=<dir>`` keeps the downloaded seasons between runs).
"""

import datetime
import os
import pathlib
import subprocess
import sys

SDV_PY = os.environ["SDV_PY_ROOT"]
# the oracle is sdv-py's #1430 merge (with #1431), unmodified: refuse another commit or a dirty checkout
PINNED = "b37de954ea1704eeff9eff2808b177f2a1e8925a"
_head = subprocess.check_output(["git", "-C", SDV_PY, "rev-parse", "HEAD"], text=True).strip()
_dirty = subprocess.check_output(["git", "-C", SDV_PY, "status", "--porcelain", "--", "sportsdataverse"], text=True)
if _head != PINNED or _dirty.strip():
    sys.exit(f"SDV_PY_ROOT must be a clean checkout of {PINNED} (HEAD {_head}, dirty: {bool(_dirty.strip())})")
sys.path.insert(0, SDV_PY)
import polars as pl  # noqa: E402
from sportsdataverse.nba.nba_game_page import shot_coordinates  # noqa: E402
from sportsdataverse.nba.nba_second_chance import (  # noqa: E402
    player_second_chance_box,
    player_second_chance_season,
    second_chance_plays,
    team_second_chance_box,
    team_second_chance_season,
)
from sportsdataverse.wbb import (
    load_wbb_pbp,
    load_wbb_player_boxscore,
    load_wbb_team_boxscore,
)  # noqa: E402
from sportsdataverse.wnba import (
    load_wnba_pbp,
    load_wnba_player_boxscore,
    load_wnba_team_boxscore,
)  # noqa: E402

OUT = (
    pathlib.Path(__file__).resolve().parents[1]
    / "tests"
    / "testthat"
    / "fixtures"
    / "second_chance"
)
OUT.mkdir(parents=True, exist_ok=True)
CACHE = pathlib.Path(os.environ["SC_CACHE"]) if os.environ.get("SC_CACHE") else None

PBP = [
    "game_id",
    "season",
    "season_type",
    "game_play_number",
    "period_number",
    "start_quarter_seconds_remaining",
    "team_id",
    "home_team_id",
    "away_team_id",
    "type_text",
    "text",
    "shooting_play",
    "scoring_play",
    "home_score",
    "away_score",
    "athlete_id_1",
    "athlete_id_2",
    "points_attempted",
    "coordinate_x_raw",
    "coordinate_y_raw",
]
BOX = ["game_id", "season", "season_type", "team_id", "athlete_id", "did_not_play"]
FLAGS = [
    "possession_number",
    "offense_team_id",
    "chance_number",
    "is_second_chance_possession",
    "is_second_chance_play",
    "sc_play_pts",
]
LOADERS = {
    "wnba": (load_wnba_pbp, load_wnba_team_boxscore, load_wnba_player_boxscore),
    "wbb": (load_wbb_pbp, load_wbb_team_boxscore, load_wbb_player_boxscore),
}
GROUPS = {
    "wnba": ("wnba", 2024, [401620350, 401620226, 401620263, 401620178]),
    "wbb": (
        "wbb",
        2025,
        [
            401724564,
            401718040,
            401700493,
            401724048,
            401700527,
            401708179,
            401714945,
            401700473,
        ],
    ),
    "wbb15": ("wbb", 2015, []),
    # sdv-py #1430 / #1431: a technical free throw before the third quarter's first play that names an offense,
    # after a second quarter that ends on an offensive rebound; a stretch the feed wrote with the scores swapped
    "wnba25": ("wnba", 2025, [401736153]),
    "wbb26": ("wbb", 2026, [401824213]),
}


def _season(league: str, season: int) -> list[pl.DataFrame]:
    """The season's plays, team box and player box (cached under ``SC_CACHE`` when set)."""
    out = []
    for kind, load in zip(("pbp", "team", "player"), LOADERS[league], strict=True):
        path = CACHE / f"{league}_{season}_{kind}.parquet" if CACHE else None
        if path is not None and path.exists():
            out.append(pl.read_parquet(path))
            continue
        frame = load([season])
        if path is not None:
            CACHE.mkdir(parents=True, exist_ok=True)
            frame.write_parquet(path)
        out.append(frame)
    return out


raw: dict[str, tuple[pl.DataFrame, pl.DataFrame, pl.DataFrame]] = {}
for grp, (league, season, ids) in GROUPS.items():
    pbp, tb, pb = _season(league, season)
    ids = list(ids) or [
        sorted(set(pbp["game_id"].to_list()) & set(tb["game_id"].to_list()))[0]
    ]
    keep = pl.col("game_id").cast(pl.Int64).is_in(ids)
    pbp = pbp.filter(keep).sort("game_id", "game_play_number")
    assert pbp["game_id"].n_unique() == len(ids), (grp, ids)
    raw[grp] = (
        pbp.select([c for c in PBP if c in pbp.columns]),
        tb.filter(keep).select(
            "game_id",
            "team_id",
            "season",
            "season_type",
            pl.col("team_score").alias("points"),
        ),
        pb.filter(keep).select(BOX),
    )
    print(grp, "games", sorted(set(pbp["game_id"].to_list())), "rows", pbp.height)


def _legacy_xy(pbp: pl.DataFrame) -> pl.DataFrame:
    """sdv-py's legacy shot coordinates on the plays, without ``points_attempted``."""
    xy = shot_coordinates(pbp).select("x_legacy", "y_legacy")
    return pl.concat([pbp.drop("points_attempted", strict=False), xy], how="horizontal")


def _window_shots(pbp: pl.DataFrame, league: str, game: int) -> tuple[int, int]:
    """The play numbers of the game's first missed and first made window shot by the offense."""
    flags = second_chance_plays(pbp, league=league).filter(
        (pl.col("game_id") == game)
        & (pl.col("is_second_chance_play") == True)
        & (pl.col("team_id") == pl.col("offense_team_id"))
        & (pl.col("shooting_play") == True)
        & ~pl.col("type_text").str.contains("(?i)free ?throw")
    )
    miss = flags.filter(pl.col("scoring_play") == False)["game_play_number"][0]
    make = flags.filter(pl.col("scoring_play") == True)["game_play_number"][0]
    return miss, make


def _games(pbp: pl.DataFrame, *ids: int) -> pl.DataFrame:
    """The plays of these games only (an edit case needs no more)."""
    return pbp.filter(pl.col("game_id").is_in(list(ids)))


def _nulls(pbp: pl.DataFrame) -> pl.DataFrame:
    """Nulls where they change the count (sdv-py reads each by its null rules), on one game's plays:

    * the clock of the game's first offensive rebound (``clock > 0`` is null: it opens no window),
    * ``home_score`` on the home side's first scoring play inside a window (the running high moves to the next
      row), and on the play after it,
    * ``period_number`` on the first play of the game's 20th possession (the next play by that offense starts
      a new possession),
    * the team of a later rebound (it names no offense) and the clock of a later shot.
    """
    gpn = pl.col("game_play_number")
    tt = pl.col("type_text").fill_null("")
    flags = second_chance_plays(pbp, league="wnba")
    home = int(pbp["home_team_id"][0])
    nxt = pl.col("chance_number").shift(-1)
    oreb = flags.filter(
        tt.str.contains("(?i)rebound")
        & (pl.col("possession_number").shift(-1) == pl.col("possession_number"))
        & (nxt > pl.col("chance_number"))
    )["game_play_number"][0]
    score = flags.filter(
        (pl.col("is_second_chance_play") == True)
        & (pl.col("offense_team_id") == home)
        & (pl.col("sc_play_pts") > 0)
        & (pl.col("team_id") == home)
    )["game_play_number"]
    new20 = flags.filter(
        (pl.col("possession_number") == 20) & (pl.col("team_id") == pl.col("offense_team_id"))
    )["game_play_number"][0]
    shot = pbp.filter((gpn > oreb + 40) & (pl.col("shooting_play") == True))["game_play_number"][0]
    reb = pbp.filter((gpn > oreb + 40) & tt.str.contains("(?i)rebound"))["game_play_number"][3]
    return pbp.with_columns(
        pl.when(gpn.is_in([score[0], score[0] + 1])).then(None).otherwise(pl.col("home_score")).alias("home_score"),
        pl.when(gpn.is_in([oreb, shot]))
        .then(None)
        .otherwise(pl.col("start_quarter_seconds_remaining"))
        .alias("start_quarter_seconds_remaining"),
        pl.when(gpn == new20).then(None).otherwise(pl.col("period_number")).alias("period_number"),
        pl.when(gpn == reb).then(None).otherwise(pl.col("team_id")).alias("team_id"),
    )


def _cases() -> list[tuple[str, str, pl.DataFrame]]:
    """Every (case, group, plays) the oracle replays; only legacy_xy keeps the raw coordinates' result."""
    wnba, wbb, wbb15 = raw["wnba"][0], raw["wbb"][0], raw["wbb15"][0]
    gpn = pl.col("game_play_number")
    cut = ((pl.col("game_id") == 401620350) & (gpn <= 200)) | ((pl.col("game_id") == 401620226) & (gpn <= 75))
    miss, make = _window_shots(wnba, "wnba", 401620226)
    heave = (pl.col("game_id") == 401620226) & gpn.is_in([miss, make])
    names_offense = pl.col("shooting_play").fill_null(False) | pl.col("type_text").fill_null("").str.contains(
        "(?i)turnover|rebound|traveling|free ?throw"
    )
    reflag = [
        pl.lit(-1, dtype=pl.Int64).alias("possession_number"),
        pl.lit(0, dtype=pl.Int32).alias("offense_team_id"),
        pl.lit(9, dtype=pl.Int64).alias("chance_number"),
        pl.lit(True).alias("is_second_chance_possession"),
        pl.lit(True).alias("is_second_chance_play"),
        pl.lit(7, dtype=pl.Int64).alias("sc_play_pts"),
    ]
    clock = {"start_quarter_seconds_remaining": "start_period_seconds_remaining"}
    return [
        ("released", "wnba", wnba),
        ("released", "wbb", wbb),
        ("released", "wbb15", wbb15),
        ("released", "wnba25", raw["wnba25"][0]),
        ("released", "wbb26", raw["wbb26"][0]),
        ("no_points_attempted", "wnba", wnba.drop("points_attempted")),
        ("no_points_attempted", "wbb15", wbb15.drop("points_attempted")),
        ("legacy_xy", "wnba", _legacy_xy(wnba)),
        ("legacy_xy", "wbb", _legacy_xy(wbb)),
        ("no_passer", "wbb", _games(wbb, 401724564, 401718040).drop("athlete_id_2")),
        ("mid_game", "wnba", _games(wnba, 401620350, 401620226).filter(cut)),
        ("mid_game", "wbb", _games(wbb, 401724564).filter(gpn <= 150)),
        ("shuffled", "wnba", _games(wnba, 401620350, 401620226).reverse().with_columns(gpn.cast(pl.String))),
        ("shuffled", "wbb", _games(wbb, 401724564, 401724048).reverse().with_columns(gpn.cast(pl.String))),
        ("reflagged", "wbb", _games(wbb, 401724564).with_columns(reflag)),
        ("period_clock", "wbb", _games(wbb, 401718040).rename(clock)),
        (
            "heave",
            "wnba",
            _games(wnba, 401620226).with_columns(
                pl.when(heave).then(pl.lit("Heave Jump Shot")).otherwise("type_text").alias("type_text")
            ),
        ),
        ("no_offense", "wnba", _games(wnba, 401620350, 401620178).filter((pl.col("game_id") != 401620350) | ~names_offense)),
        ("nulls", "wnba", _nulls(_games(wnba, 401620226))),
        ("empty", "wbb", wbb.clear()),
    ]


def _tag(frame: pl.DataFrame, case: str, grp: str) -> pl.DataFrame:
    return frame.with_columns(
        pl.lit(case).alias("case"), pl.lit(grp).alias("grp")
    ).select("case", "grp", pl.exclude("case", "grp"))


oracle: dict[str, list[pl.DataFrame]] = {}
manifest = []
for case, grp, pbp in _cases():
    league = GROUPS[grp][0]
    box = raw[grp][2]
    pbp = pbp.drop("coordinate_x_raw", "coordinate_y_raw", strict=False)
    pbp.write_parquet(OUT / f"pbp_{case}_{grp}.parquet")
    flags = second_chance_plays(pbp, league=league)
    assert flags.height == pbp.height
    plays = flags.with_row_index("row", offset=1).select(
        pl.col("row").cast(pl.Int64), *FLAGS
    )
    oracle.setdefault("plays", []).append(_tag(plays, case, grp))
    oracle.setdefault("team_box", []).append(
        _tag(team_second_chance_box(pbp, league=league), case, grp)
    )
    try:
        with_box = player_second_chance_box(pbp, box, league=league)
        no_box = player_second_chance_box(pbp, league=league)
        player_error = False
    except pl.exceptions.ColumnNotFoundError:
        player_error = True
    else:
        oracle.setdefault("player_box", []).append(_tag(with_box, case, grp))
        oracle.setdefault("player_nobox", []).append(_tag(no_box, case, grp))
    manifest.append({"case": case, "grp": grp, "player_error": player_error})

for grp, (_, tb, box) in raw.items():
    box.write_parquet(OUT / f"player_box_{grp}.parquet")

# the seasons: every group's released boxes with season, season_type and points joined on
teams = pl.concat(
    [
        team_second_chance_box(raw[g][0], league=GROUPS[g][0]).join(
            raw[g][1], on=["game_id", "team_id"], how="left"
        )
        for g in raw
    ],
    how="vertical_relaxed",
)
players = pl.concat(
    [
        player_second_chance_box(raw[g][0], raw[g][2], league=GROUPS[g][0]).join(
            raw[g][2]
            .select("game_id", "athlete_id", "team_id", "season", "season_type")
            .unique(),
            on=["game_id", "athlete_id", "team_id"],
            how="left",
        )
        for g in raw
    ],
    how="vertical_relaxed",
)
season_inputs = {
    "released": teams,
    # one game without its points: that team-season's share is NA, not over its other games
    "one_game_no_points": teams.with_columns(
        pl.when(pl.col("game_id") == 401724564)
        .then(None)
        .otherwise(pl.col("points"))
        .alias("points")
    ),
    "no_points": teams.drop("points"),
    # a row without its season: its own group, sorted first
    "season_na": teams.with_columns(
        pl.when(pl.col("game_id") == 401620350).then(None).otherwise(pl.col("season")).alias("season")
    ),
}
for case, frame in season_inputs.items():
    frame.write_parquet(OUT / f"season_team_{case}_input.parquet")
    oracle.setdefault("team_season", []).append(
        _tag(team_second_chance_season(frame), case, "all")
    )
players.write_parquet(OUT / "season_player_released_input.parquet")
oracle.setdefault("player_season", []).append(
    _tag(player_second_chance_season(players), "released", "all")
)

for name, parts in oracle.items():
    out = pl.concat(parts, how="vertical_relaxed")
    out.write_parquet(OUT / f"sc_{name}_oracle.parquet")
    print(name, out.height)
pl.DataFrame(manifest).write_parquet(OUT / "sc_cases.parquet")


def _one(name: str, case: str) -> pl.DataFrame:
    frame = pl.concat(oracle[name], how="vertical_relaxed").filter((pl.col("case") == case) & (pl.col("grp") == "wnba"))
    return frame.filter(pl.col("game_id") == 401620226) if "game_id" in frame.columns else frame


# the nulls case must keep testing something: its flags and team box differ from the released game's
_released = pl.read_parquet(OUT / "pbp_released_wnba.parquet").with_row_index("row", offset=1)
_rows = _released.filter(pl.col("game_id") == 401620226)["row"]
_flag_r = _one("plays", "released").filter(pl.col("row").is_in(_rows.implode()))
_flag_n = _one("plays", "nulls")
for _col in ("offense_team_id", "chance_number", "possession_number"):
    assert not _flag_r[_col].equals(_flag_n[_col], null_equal=True), _col
for _col in ("sc_pts", "sc_poss"):
    assert not _one("team_box", "released")[_col].equals(_one("team_box", "nulls")[_col]), _col
# the README records the capture: the sdv-py commit and the date
print("sdv-py", _head, "captured", datetime.date.today().isoformat())
