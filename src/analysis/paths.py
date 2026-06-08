"""Canonical project paths, resolved relative to the repo root.

Import these instead of hard-coding paths so scripts and notebooks agree on where data lives.

    from analysis.paths import RAW, PROCESSED, RESULTS
    df = pd.read_csv(RAW / "counts.csv")
"""

from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]

DATA = ROOT / "data"
RAW = DATA / "raw"
INTERIM = DATA / "interim"
PROCESSED = DATA / "processed"
EXTERNAL = DATA / "external"

RESULTS = ROOT / "results"
FIGURES = RESULTS / "figures"
TABLES = RESULTS / "tables"
