# 07 — Deterministic IR VM & Two-Tier Laws (`v0.9.2-rc`)

Demonstrates Pleb's deterministic IR VM (`--vm`), inline `for`-loop `invariant { ... }` checks, and the strict two-tier S2 trust boundary:

- **Tier 1 (`law` -> `PROVED`)**: Compile-time, loop-free, Lean `4.34.0`-replayed proofs.
- **Tier 2 (`check law` & `invariant { ... }` -> `ENFORCED`)**: Runtime/VM-checked laws supporting `for` loops, IEEE-754 `float` (canonical NaN, no FMA), and insertion-ordered `map`s.

## Files

- `orbital_sim.pleb`: 2D orbital & collision simulation with `std/math`, loop `invariant`s, static `law`, and float edge-case `check law`.
- `escrow_ledger.pleb`: Double-entry escrow ledger combining `PROVED` state-machine laws with VM-enforced conservation over `map<str, int>` and `for`-loop batch settlements.

## Run

```sh
pleb run --vm --seed 1337 07-deterministic-vm/orbital_sim.pleb
pleb build --vm --seed 1337 07-deterministic-vm/orbital_sim.pleb -o /tmp/orbital-vm
pleb test --vm --seed 1337 07-deterministic-vm/orbital_sim.pleb
pleb test --vm --seed 1337 07-deterministic-vm/escrow_ledger.pleb
pleb run --vm 07-deterministic-vm/escrow_ledger.pleb
```
