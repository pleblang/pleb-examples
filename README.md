# Pleb Examples

Runnable, progressive examples for [Pleb](https://github.com/pleblang/pleb) — a self-hosted compiled systems language with ownership and borrowing without GC, test-like `law`s replayed in **Lean `4.34.0`**, decidable checking, and a single total `err` channel.

Every example in this repository is checked, formatted, tested, and verified in CI against the latest published `pleb` release — including **real Lean `4.34.0` certificate replay** on `02-lean-replay/`.

## Install Pleb

**Linux & macOS:**
```sh
curl -fsSL https://pleblang.org/install.sh | sh
```

**Windows (PowerShell):**
```powershell
irm https://pleblang.org/install.ps1 | iex
```

Or try snippets directly in your browser at **https://play.pleblang.org**.

## Examples

| Folder | What It Shows |
| --- | --- |
| [`01-hello-and-laws/`](01-hello-and-laws/) | Auto-proved `law` blocks, explicit `case` splits, unified `pleb test`, and total `(value, err)` handling |
| [`02-lean-replay/`](02-lean-replay/) | Exporting certificates with `pleb check --certificates` and independently replaying them in **Lean `4.34.0`** (plus a rejected `broken_law.pleb`) |
| [`03-ownership-and-borrows/`](03-ownership-and-borrows/) | Side-by-side rejected vs. accepted ownership & borrow programs (`E038`, `E032`, `E035`) |
| [`04-docs-and-ai/`](04-docs-and-ai/) | `#` doc comments, `pleb doc --format json`, `--format json` diagnostics, and `pleb init --ai` agent workflow |
| [`05-cli-and-io/`](05-cli-and-io/) | Small JSON summary CLI using `std/flag`, `std/encoding/json`, `std/io`, and `law`-verified core logic |
| [`06-channels-and-http/`](06-channels-and-http/) | Typed worker pool over `std/sync` channels and a minimal HTTP/JSON server with a `FROM scratch` `Dockerfile` |
| [`07-deterministic-vm/`](07-deterministic-vm/) | Deterministic IR VM (`--vm`), loop `invariant`s, float/map `check law`s (`ENFORCED`), and two-tier orbital & escrow demos |

## Run Everything Locally

```sh
./verify.sh
```

## Links

- Interactive Playground: https://play.pleblang.org
- Online Docs & `/pkg/`: https://pleblang.org/
- Quickstart Guide: https://pleblang.org/docs/quickstart/
- Laws & Proofs Guide: https://pleblang.org/docs/laws/
- Compiler & docs source: https://github.com/pleblang/pleb
- Official MCP Server & Skill: https://github.com/pleblang/pleb-mcp
- VS Code / Cursor Extension: https://github.com/pleblang/pleb-vscode
- LLM Brief (`<= 1,500` tokens): https://pleblang.org/llm/lang-brief.md
