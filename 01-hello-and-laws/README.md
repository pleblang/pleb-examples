# 01 — Hello, Laws, and Total Errors

Three small programs introducing Pleb's core loop:

1. `clamp.pleb` — a pure function with a zero-`proof` auto-proved `law`, a runtime `test_*()` function, and `main()`.
2. `discount.pleb` — business-rule invariants with explicit `case` splits.
3. `total_errors.pleb` — S4 total `(value, err)` handling and statically guarded division (`E014`).

```sh
pleb test 01-hello-and-laws/clamp.pleb
pleb test 01-hello-and-laws/discount.pleb
pleb test 01-hello-and-laws/total_errors.pleb
pleb run  01-hello-and-laws/clamp.pleb
```
