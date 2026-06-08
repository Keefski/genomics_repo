# Workflow & conventions

How work flows through this repo. Claude Code follows these; this is the human-readable version.

## Git

- **`main` stays clean and runnable.** Do real work on branches:
  `git checkout -b analysis/<short-name>`.
- **Commit logically and often.** A commit should be one coherent change. Write messages that say
  *why*, not just *what*.
- **Never commit:** data, secrets, `.env`, large binaries, model checkpoints, `.venv/`. The
  `.gitignore` already blocks the common offenders — don't override it without thinking.
- **Do commit:** code (`src/`, `scripts/`), `pyproject.toml` + `uv.lock`, docs, the papers *wiki*
  (not PDFs), small result tables, and figures only if you want them versioned (usually regenerate
  instead).
- **Pull requests / review:** even solo, opening a PR for a substantial analysis gives you a place to
  review your own diff and lets Claude run `/code-review`.
- **Destructive ops** (force-push, `reset --hard`, history rewrite): confirm first, every time.

## Analysis lifecycle

1. **Explore** in `notebooks/` — fast, messy, fine.
2. **Promote** anything that produces a real result into a numbered script in `scripts/`
   (`01_qc.py`, `02_normalize.py`, `03_de.py`, …). Scripts read from `data/`, write to
   `results/`, and are deterministic (fixed seeds).
3. **Refactor** reused logic into `src/analysis/` with a test in `tests/`.
4. **Record** non-obvious choices as an ADR in `docs/decisions/`.

## Reproducibility checklist (before you trust a result)

- [ ] Random seeds set and recorded.
- [ ] Environment captured (`uv.lock` committed; non-Python tool versions noted).
- [ ] Data provenance logged in `data/README.md` (source, accession, date, checksum).
- [ ] The result regenerates from `scripts/` with one command.
- [ ] Multiple-testing correction applied where relevant; effect sizes + CIs reported.
- [ ] Batch/confounders considered; assumptions checked.

## Naming

- Scripts: `NN_verb_noun.py` (zero-padded order).
- Branches: `analysis/…`, `fix/…`, `docs/…`.
- Decision records: `docs/decisions/NNNN-short-title.md`.
- Session logs: `docs/session_logs/session_log_<YYYY-MM-DD>_<topic>.md`.
