# scripts/

Numbered, runnable analysis steps. Each reads from `data/`, writes to `results/` (or
`data/interim`/`data/processed`), is deterministic (fixed seeds), and is safe to re-run.

Convention: `NN_verb_noun.py`

```
00_download_data.sh   # fetch public data by accession so data/ is reconstructable
01_qc.py
02_normalize.py
03_differential_expression.py
04_figures.py
```

Run inside the project env: `uv run python scripts/01_qc.py`
