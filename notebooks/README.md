# notebooks/

Exploratory analysis only — fast and messy is fine here. The moment a notebook produces a result
that matters for a finding or a paper, **promote it into a numbered script in `scripts/`** so it's
reproducible and reviewable.

Tips:
- Start a notebook kernel from the project env: `uv run jupyter lab`.
- Notebook outputs/checkpoints are gitignored; commit the `.ipynb` source if it's worth keeping.
- Keep heavy, slow steps in scripts; use notebooks to visualize and iterate.
