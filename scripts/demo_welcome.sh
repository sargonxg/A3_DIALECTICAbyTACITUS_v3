#!/usr/bin/env bash
# Doctor + welcome + golden fixture path for TACITUS / policy-engineer inspection.
# Usage: bash scripts/demo_welcome.sh
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

FIXTURE="${FIXTURE:-fixtures/golden-policy-capsule/expected-bundle}"

echo "=== DIALECTICA (A3) demo_welcome ==="
echo "repository: $ROOT"
echo "fixture: $FIXTURE"
echo

bash scripts/doctor.sh
echo

echo "CLI welcome (operator entry)…"
cargo run --locked -p dialectica-cli -- welcome
echo

echo "Scaffold doctor (capsule contract health)…"
cargo run --locked -p dialectica-cli -- doctor
echo

if [[ ! -d "$FIXTURE" ]]; then
  echo "FAIL: missing fixture directory: $FIXTURE"
  exit 1
fi

echo "Validate golden policy expected-bundle…"
cargo run --locked -p dialectica-cli -- validate "$FIXTURE"
echo

echo "Inspect bundle surface (layers / health)…"
cargo run --locked -p dialectica-cli -- inspect "$FIXTURE"
echo

echo "=== success receipt ==="
echo "ok=true"
echo "advantage=portable PRAXIS capsule: evidence + temporal ledger + review gates stay inspectable together"
echo "fixture=$FIXTURE"
echo "next: cargo run -p dialectica-cli -- source-pack-check fixtures/golden-policy-capsule/source-pack/source_pack.json"
exit 0
