# 04 — Documentation & AI Workflow

Shows how `#` doc comments, `pleb doc --format json`, `pleb check --format json`, and `pleb init --ai` fit together.

- Attach `#` comments directly above a declaration (no blank line) so `pleb doc` captures them.
- Export structured API + law JSON for docs portals or coding agents:
  ```sh
  pleb doc --format json 04-docs-and-ai/pricing.pleb
  pleb test --format json 04-docs-and-ai/pricing.pleb
  ```
- Scaffold an AI-ready project with `AGENTS.md` (and optional `CLAUDE.md`):
  ```sh
  pleb init --ai --claude /tmp/my-pleb-app
  ```
