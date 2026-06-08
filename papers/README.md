# Papers — literature workflow

- `pdfs/` — drop literature PDFs here. **Gitignored** (large + copyright).
- `wiki/` — a token-efficient markdown wiki built from those PDFs. **Committed** so it's searchable
  and travels with the repo.

## Build / refresh the wiki

In Claude Code, invoke the **`tyler`** skill (or just say *"build a wiki from the PDFs in
`papers/pdfs/`"*). It produces an index plus one markdown file per paper that you and Claude can
grep instead of re-reading PDFs every time.

## Grounding claims in the literature

Use the **PubMed** connector to search, fetch metadata, find related work, and pull full text. When
writing up results, ask Claude to ground claims in citations and to flag anything it can't support.

## References

Keep `.bib` files and citation keys in `../references/`.
