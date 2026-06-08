# Data — provenance log

**Nothing in `data/` is committed to git** (except this file and `.gitkeep` placeholders). This is
the single source of truth for *what data exists, where it came from, and how to get it back.*

Layout:
- `raw/` — immutable source data. Never edit, never overwrite.
- `interim/` — intermediate transforms.
- `processed/` — analysis-ready data.
- `external/` — downloaded public datasets (GEO/TCGA/GTEx/etc.).

## Provenance table

Add one row per dataset. Keep it current — your future self and reviewers depend on it.

| Dataset | Location (subdir) | Source / accession + URL | Date obtained | Size / n | Checksum | Notes |
|---------|-------------------|--------------------------|---------------|----------|----------|-------|
| _example: GTEx v8 lung TPM_ | `external/gtex_v8/` | GTEx portal, file `...gct.gz` (URL) | 2026-01-15 | 1.2 GB / 578 | `sha256:…` | normal tissue reference |
|  |  |  |  |  |  |  |

## How to regenerate

Where possible, prefer a script that re-downloads public data by accession (e.g.
`scripts/00_download_data.sh`) so `raw/`/`external/` can be rebuilt from scratch. Record the exact
commands here too.
