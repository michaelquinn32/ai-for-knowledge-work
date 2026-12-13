# Agent Instructions for ai-for-knowledge-work

This **public** repository renders [ai-for-knowledge-work.com](https://ai-for-knowledge-work.com) with [Quarto](https://quarto.org) and hosts the downloadable exercise files (`examples/`) and skills (`skills/`) for *AI for Knowledge Work*.

This is a personal, non-SOC project. Delphos worktree, Linear and commit-process rules do not apply here. Commits are not signed (see `~/personal/CLAUDE.md`).

## Generated versus hand-maintained files

`../everyday-ai-book/scripts/publish_site.py` generates and overwrites the book's published chapter and export files here:

- Chapter `.qmd` files (`introduction.qmd`, `key-concepts.qmd`, `software-engineering.qmd`, `not-just-a-chat-app.qmd`, `core-loop.qmd`, `writing-with-ai.qmd` and future chapter `.qmd` files)
- Clean agent-readable Markdown exports under `md/*.md` and `llms.txt`
- Book diagrams and screenshots under `figures/` and `images/`

**Do not hand-edit generated chapter files here.** Change `chapters/*/draft.md` or `scripts/publish_site.py` in `../everyday-ai-book`, then rerun `python3 scripts/publish_site.py`.

Hand-maintained files live directly in this repository:

- Site shell and theme: `index.qmd`, `404.qmd`, `README.md`, `_quarto.yml`, `callouts.lua`, `theme.scss`, `sidebar.html` and `social-meta.html`
- Reader downloads: `examples/chNN-*/` and `skills/*/`

## Exercise timeline isolation

Each `examples/chNN-*` folder holds only the files that exist at that chapter's point in the running example's timeline. Never place a later chapter's follow-up emails, notes or outputs inside an earlier chapter's `Sources/` folder, where `"Read everything in Sources"` prompts will ingest them early.

All sample data must remain fictional. Never commit client-derived material from `../everyday-ai-book/source/` here.

## Shipping updates

- When a new chapter, example folder or skill goes public, update `_quarto.yml`, `index.qmd` and `README.md` together, and ensure `publish_site.py` includes any new public section in `llms.txt`.
- Verify every site or chapter update with `mise exec -- quarto render` and check that rendered HTML produces sequential figure numbers (`Figure N.M`) and clean callouts before committing.
