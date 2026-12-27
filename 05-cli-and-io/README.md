# 05 — CLI Tool & JSON Output

A small self-contained CLI tool combining `std/flag`, `std/os`, `std/json`, `std/io`, and a `law`-verified core scorer.

```sh
pleb test 05-cli-and-io/main.pleb
pleb build -O2 05-cli-and-io/main.pleb -o /tmp/score-cli && /tmp/score-cli --label "alpha" --value 75
pleb build -O2 05-cli-and-io/main.pleb -o /tmp/score-cli
```
