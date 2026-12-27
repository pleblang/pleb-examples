# 03 — Ownership & Borrowing (Before / After)

Every example pairs a **rejected** program (with its exact compiler error code) alongside the **accepted** version.

| Pair | Error Caught | Lesson |
| --- | --- | --- |
| `rejected_use_after_move.pleb` vs. `fixed_clone.pleb` | `E038` | Move-by-default; use `.clone()` when you still need the original |
| `rejected_aliasing_borrow.pleb` vs. `fixed_bind_before_push.pleb` | `E032` | Cannot hold `&mut xs` and `&xs` simultaneously |
| `rejected_borrow_temp.pleb` vs. `fixed_borrow_local.pleb` | `E035` | Temporaries cannot be borrowed; bind to a local first |

```sh
pleb check --format json 03-ownership-and-borrows/rejected_use_after_move.pleb
pleb run 03-ownership-and-borrows/fixed_clone.pleb
```
