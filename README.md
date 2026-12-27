# Pleb Examples

Runnable, progressive examples for [Pleb](https://github.com/pleblang/pleb) — a self-hosted systems language with ownership and borrowing without GC (S1), test-like laws replayed in **Lean `4.34.0`** (S2), decidable checking (S3), and a total `err` channel (S4).

Every example in this repository is checked, formatted, tested, and verified in CI against the latest published `pleb` release — including **real Lean `4.34.0` certificate replay** on `02-lean-replay/`.

## Install Pleb

**Linux & macOS:**
```sh
curl -fsSL https://raw.githubusercontent.com/pleblang/pleb/main/install.sh | sh
```

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/pleblang/pleb/main/install.ps1 | iex
```

## Examples

| Folder | What It Shows |
| --- | --- |
| [`01-hello-and-laws/`](01-hello-and-laws/) | Auto-proved `law` blocks, explicit `case` splits, unified `pleb test`, and total `(value, err)` handling |
| [`02-lean-replay/`](02-lean-replay/) | Exporting certificates with `pleb check --certificates` and independently replaying them in **Lean `4.34.0`** (plus a rejected `broken_law.pleb`) |
| [`03-ownership-and-borrows/`](03-ownership-and-borrows/) | Side-by-side rejected vs. accepted ownership & borrow programs (`E038`, `E032`, `E035`) |
| [`04-docs-and-ai/`](04-docs-and-ai/) | `#` doc comments, `pleb doc --format json`, `--format json` diagnostics, and `pleb init --ai` agent workflow |
| [`05-cli-and-io/`](05-cli-and-io/) | Small JSON summary CLI using `std/flag`, `std/encoding/json`, `std/io`, and `law`-verified core logic |
| [`06-channels-and-http/`](06-channels-and-http/) | Typed worker pool over `std/sync` channels and a minimal HTTP/JSON server with a `FROM scratch` `Dockerfile` |

## Run Everything Locally

```sh
./verify.sh
```

## Links

- Compiler & docs source: https://github.com/pleblang/pleb
- Online Docs & `/pkg/`: https://pleblang.github.io/pleb/
- Quickstart Guide: https://pleblang.github.io/pleb/docs/quickstart/
- Laws & Proofs Guide: https://pleblang.github.io/pleb/docs/laws/
- Interactive Playground: https://github.com/pleblang/pleb-playground
- Official MCP Server & Skill: https://github.com/pleblang/pleb-mcp
- LLM Brief (`<= 1,500` tokens): https://pleblang.github.io/pleb/llm/lang-brief.md
