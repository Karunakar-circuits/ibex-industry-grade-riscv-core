#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
IBEX="$ROOT/upstream"
OUT="$ROOT/results/upstream_revision.txt"
if [[ ! -d "$IBEX/.git" ]]; then
  echo "No upstream checkout found. Run scripts/get_ibex.sh." >&2
  exit 2
fi
{
  echo "Ibex repository: https://github.com/lowRISC/ibex"
  echo "Commit: $(git -C "$IBEX" rev-parse HEAD)"
  echo "Branch: $(git -C "$IBEX" branch --show-current || true)"
  echo "Captured: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
} | tee "$OUT"
