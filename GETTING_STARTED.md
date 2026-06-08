# Getting started

This is a one-time setup. It assumes you're on macOS, Linux, or Windows. If anything here is unclear,
that's fine — once Claude Code is running, you can ask it to walk you through any step.

---

## 1. Get the tools (≈ 10 minutes)

### a. Claude Code
Claude Code is Anthropic's terminal-based AI coding agent. Install it and sign in:

- Follow the official install instructions: <https://docs.claude.com/en/docs/claude-code/overview>
- After installing, run `claude` in any terminal and complete the login once.

### b. `uv` (Python environment manager)
`uv` manages your Python version, virtual environment, and packages — fast and reproducibly.

- macOS / Linux: `curl -LsSf https://astral.sh/uv/install.sh | sh`
- Windows (PowerShell): `powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"`
- Docs: <https://docs.astral.sh/uv/>

### c. git
You almost certainly have it. Check with `git --version`. If not: <https://git-scm.com/downloads>.

---

## 2. Get this repository

This repo is a **GitHub template**. The cleanest path is to make *your own* copy:

1. On the GitHub page for this template, click **"Use this template" → "Create a new repository"**.
   Name it for your project (e.g. `my-rnaseq-project`), keep it **private**, and create it.
2. Clone *your* new repo:
   ```bash
   git clone https://github.com/<your-username>/<your-repo>.git
   cd <your-repo>
   ```

(If you'd rather just clone this template directly to try it out:
`git clone https://github.com/dkawjr/genomics-research-template.git` — but make your own copy before
doing real work so your history is yours.)

---

## 3. Build the Python environment

From inside the project folder:

```bash
uv sync
```

This reads `pyproject.toml` + `uv.lock` and creates a `.venv` with the pinned dependencies. Run any
Python command inside it with `uv run …`, e.g. `uv run python` or `uv run pytest`.

To add a package later: `uv add scanpy` (this updates the lockfile — commit it).

---

## 4. Launch Claude Code and let it onboard you

```bash
claude
```

Then, as your very first message, paste:

> **Read `CLAUDE.md` in full and onboard me.**

Claude Code will interview you about your data, your compute setup, your goals, and your literature,
then write a `docs/PROJECT_PROFILE.md` and propose concrete analysis/side-paper ideas in
`docs/IDEAS_BACKLOG.md`. From then on it works the way `CLAUDE.md` describes.

---

## 5. (Optional but recommended) Turn on connectors

In Claude Code, run `/mcp` (or use the connectors UI) to enable the integrations that make this
workflow powerful — especially:

- **PubMed** — literature search + full text grounding.
- **Context7** — current docs for libraries/tools (scanpy, DESeq2, PLINK, …).
- **Google Drive / Gmail / Calendar** — if your data, drafts, or deadlines live there.

`CLAUDE.md` tells Claude when to use each.

---

## 6. Day-to-day loop

- Put data in `data/raw/` (it won't be committed).
- Explore in `notebooks/`; promote anything that matters into numbered `scripts/`.
- Ask Claude to keep results reproducible (fixed seeds, recorded provenance, decision records).
- When wrapping up a session, just say **"hand this off"** — Claude will write a session log and a
  resume prompt so you (or a fresh session) can pick up exactly where you left off.

Welcome aboard. When in doubt, ask Claude Code — it has `CLAUDE.md` as its guide.
