# Genomics Research Workspace (Claude Code template)

A clean, reproducible starting point for computational genomics/bioinformatics research, designed to
be driven with **[Claude Code](https://claude.com/claude-code)**. It gives you sane project
structure, good data hygiene, a reproducible Python environment (via `uv`), a literature workflow,
and a `CLAUDE.md` that teaches Claude Code how to be a rigorous research collaborator for *your*
data.

> **New here?** Read **[GETTING_STARTED.md](GETTING_STARTED.md)** first — it walks you through
> installing the few tools you need, cloning this, and letting Claude Code onboard you.

## What you get

- **Reproducible structure** — separation of `data/` (never committed), `src/` (reusable code),
  `scripts/` (numbered, runnable steps), `notebooks/` (exploration), `results/`, and `docs/`.
- **`CLAUDE.md`** — a standing brief that makes Claude Code work the way a careful researcher would:
  reproducible, statistically rigorous, literature-grounded, and well-organized. It even interviews
  you about your data on first run and proposes side-paper ideas.
- **`uv` environment** — fast, lockfile-based, reproducible Python.
- **Literature workflow** — drop PDFs in `papers/pdfs/`, build a searchable wiki, ground claims in
  PubMed.
- **Good git hygiene** — a `.gitignore` tuned for genomics so you never accidentally commit a 2 GB
  BAM or a secret.

## The 30-second mental model

1. Your **data** lives in `data/` and is **never** committed to git — only the *code that processes
   it* and small results are.
2. **Exploration** happens in `notebooks/`; once something matters, it's **promoted** into a
   numbered `scripts/` step so it's reproducible.
3. **Claude Code reads `CLAUDE.md`** every session and follows it — that's where the "how we work"
   lives. Edit `CLAUDE.md` to change how Claude behaves.

## Quick start (after reading GETTING_STARTED.md)

```bash
uv sync                          # build the Python environment from the lockfile
claude                           # launch Claude Code in this folder
# then, in Claude Code, just say:
#   "Read CLAUDE.md in full and onboard me."
```

## Layout

| Path | What lives here |
|------|-----------------|
| `CLAUDE.md` | Claude Code's operating brief (start here to customize behavior) |
| `data/` | Raw/interim/processed/external data — **gitignored** |
| `src/analysis/` | Reusable, importable, tested code |
| `scripts/` | Numbered runnable analysis steps (`01_…`, `02_…`) |
| `notebooks/` | Exploratory analysis only |
| `results/` | Generated figures and tables |
| `papers/` | Literature PDFs (gitignored) + a committed markdown wiki |
| `docs/` | Project profile, idea backlog, decision records, session logs |
| `tests/` | Tests for `src/` |

See `WORKFLOW.md` for git and analysis conventions.
