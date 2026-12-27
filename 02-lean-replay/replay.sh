#!/bin/sh
set -eu

PLEB_BIN="${PLEB_BIN:-pleb}"
PLEB_REPO="${1:-}"
SCRIPT_DIR=$(CDPATH="" cd -- "$(dirname -- "$0")" && pwd -P)

if [ -z "$PLEB_REPO" ]; then
    echo "usage: $0 <path-to-pleb-repo-with-hardening/proofs>" >&2
    exit 2
fi

SCRATCH=$(mktemp -d "${TMPDIR:-/tmp}/pleb-lean-replay.XXXXXXXX")
trap 'rm -rf -- "$SCRATCH"' EXIT

echo "1. Emitting certificate from 02-lean-replay/bounds.pleb..."
"$PLEB_BIN" check --certificates "$SCRIPT_DIR/bounds.pleb" > "$SCRATCH/bounds.cert"
grep -c '^certificate law ' "$SCRATCH/bounds.cert" | xargs -I{} echo "   Emitted {} law certificate(s)"

echo "2. Compiling KernelRules.lean and replaying in Lean 4.34.0..."
PROOFS_DIR=$(CDPATH="" cd -- "$PLEB_REPO/hardening/proofs" && pwd -P)
cd "$PROOFS_DIR"
lean --version
lean -j 1 -o "$SCRATCH/KernelRules.olean" KernelRules.lean
LEAN_PATH="$SCRATCH" lean -j 1 --run KernelCheck.lean "$SCRATCH/bounds.cert" | tee "$SCRATCH/replay.log"

grep -q "'KernelRules.checkLaws_sound' depends on axioms: \[propext, Classical.choice, Quot.sound\]" "$SCRATCH/replay.log"
echo "3. Lean 4.34.0 replay verified within standard axioms only!"
