#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
IBEX="$ROOT/upstream"
if [[ ! -d "$IBEX/.git" ]]; then
  echo "Missing upstream checkout. Run scripts/get_ibex.sh first." >&2
  exit 2
fi
echo "Ibex revision: $(git -C "$IBEX" rev-parse HEAD)"
echo "Tool versions:"
command -v fusesoc >/dev/null && fusesoc --version || echo "FuseSoC not found"
command -v verilator >/dev/null && verilator --version || echo "Verilator not found"
echo
echo "Consult the checked-out upstream README and CI configuration for supported targets."
echo "A typical FuseSoC target can be listed with:"
echo "  cd '$IBEX' && fusesoc core show lowrisc:ibex:ibex_top"
echo
echo "Do not assume target names or options are stable across revisions."
echo "Run the exact lint/simulation targets documented by this checkout."
