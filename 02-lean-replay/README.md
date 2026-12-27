# 02 — Lean `4.34.0` Certificate Replay

Don't trust the compiler's word alone. Every accepted `law` exports a plain-text proof certificate that `KernelCheck.lean` in **Lean `4.34.0`** replays from scratch using only standard axioms (`[propext, Classical.choice, Quot.sound]`).

## Files

- `bounds.pleb` — a pure bounds-checking module with 3 laws (including an explicit `case` proof and auto-proved laws).
- `broken_law.pleb` — a deliberately false claim that Pleb rejects with `E205`.
- `replay.sh` — emits `bounds.cert` via `pleb check --certificates` and replays it with Lean `4.34.0` against `pleblang/pleb`'s `hardening/proofs/KernelCheck.lean`.

## Run

```sh
pleb test 02-lean-replay/bounds.pleb
pleb check --format json 02-lean-replay/broken_law.pleb   # exits 1 with E205
./02-lean-replay/replay.sh /path/to/pleb-repo
```
