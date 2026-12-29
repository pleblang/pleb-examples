#!/bin/sh
set -eu

PLEB_BIN="${PLEB_BIN:-pleb}"
PLEB_REPO="${1:-}"

echo "=== 01-hello-and-laws ==="
"$PLEB_BIN" test 01-hello-and-laws/clamp.pleb
"$PLEB_BIN" test 01-hello-and-laws/discount.pleb
"$PLEB_BIN" test 01-hello-and-laws/total_errors.pleb
"$PLEB_BIN" run  01-hello-and-laws/clamp.pleb

echo "=== 02-lean-replay ==="
"$PLEB_BIN" test 02-lean-replay/bounds.pleb
if "$PLEB_BIN" check --format json 02-lean-replay/broken_law.pleb > /tmp/pleb-broken.json 2>&1; then
    echo "ERROR: broken_law.pleb unexpectedly passed!" >&2
    exit 1
fi
grep -q 'E205' /tmp/pleb-broken.json
echo "   [ok] broken_law.pleb rejected with E205"
if [ -n "$PLEB_REPO" ] && command -v lean >/dev/null 2>&1; then
    PLEB_BIN="$PLEB_BIN" ./02-lean-replay/replay.sh "$PLEB_REPO"
fi

echo "=== 03-ownership-and-borrows ==="
for pair in "rejected_use_after_move.pleb:E038" "rejected_aliasing_borrow.pleb:E032" "rejected_borrow_temp.pleb:E035"; do
    file="${pair%%:*}"
    code="${pair#*:}"
    if "$PLEB_BIN" check --format json "03-ownership-and-borrows/$file" > /tmp/pleb-own.json 2>&1; then
        echo "ERROR: $file unexpectedly passed!" >&2
        exit 1
    fi
    grep -q "$code" /tmp/pleb-own.json
    echo "   [ok] $file rejected with $code"
done
"$PLEB_BIN" run 03-ownership-and-borrows/fixed_clone.pleb
"$PLEB_BIN" run 03-ownership-and-borrows/fixed_bind_before_push.pleb
"$PLEB_BIN" run 03-ownership-and-borrows/fixed_borrow_local.pleb

echo "=== 04-docs-and-ai ==="
"$PLEB_BIN" test --format json 04-docs-and-ai/pricing.pleb | tee /tmp/pleb-pricing.json
grep -q '"proved":2' /tmp/pleb-pricing.json
"$PLEB_BIN" doc --format json 04-docs-and-ai/pricing.pleb > /tmp/pleb-doc.json
grep -q 'clamp_qty' /tmp/pleb-doc.json
rm -rf /tmp/pleb-ai-smoke
"$PLEB_BIN" init --ai --claude /tmp/pleb-ai-smoke
test -f /tmp/pleb-ai-smoke/AGENTS.md
test -f /tmp/pleb-ai-smoke/CLAUDE.md
rm -rf /tmp/pleb-ai-smoke
echo "   [ok] pleb doc --format json & pleb init --ai --claude"

echo "=== 05-cli-and-io ==="
"$PLEB_BIN" test 05-cli-and-io/main.pleb
"$PLEB_BIN" run 05-cli-and-io/main.pleb --label alpha --value 75 | grep -q '"tier":"mid"'
echo "   [ok] CLI JSON output verified"

echo "=== 06-channels-and-http ==="
"$PLEB_BIN" run 06-channels-and-http/worker_pool.pleb | grep -q 'sum_of_squares=91'
"$PLEB_BIN" test 06-channels-and-http/server.pleb
echo "   [ok] worker_pool.pleb & server.pleb laws verified"

echo "=== 07-deterministic-vm ==="
"$PLEB_BIN" test --vm --seed 1337 07-deterministic-vm/orbital_sim.pleb | grep -q 'ENFORCED'
"$PLEB_BIN" test --vm --seed 1337 07-deterministic-vm/escrow_ledger.pleb | grep -q 'ENFORCED'
"$PLEB_BIN" run --vm --seed 1337 07-deterministic-vm/orbital_sim.pleb | grep -q 'ORBITAL_DIGEST'
"$PLEB_BIN" run --vm 07-deterministic-vm/escrow_ledger.pleb | grep -q 'ESCROW_SETTLED applied=3 total=1250'
echo "   [ok] deterministic VM orbital_sim & escrow_ledger verified"

rm -f /tmp/pleb-broken.json /tmp/pleb-own.json /tmp/pleb-pricing.json /tmp/pleb-doc.json
echo "=== ALL EXAMPLES GREEN ==="
