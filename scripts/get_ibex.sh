#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="$ROOT/upstream"
if [[ -d "$DEST/.git" ]]; then
  echo "Ibex checkout already exists: $DEST"
  echo "Update it manually after reviewing upstream changes."
  exit 0
fi
git clone https://github.com/lowRISC/ibex.git "$DEST"
echo
echo "Fetched upstream Ibex. Record the exact revision with:"
git -C "$DEST" rev-parse HEAD
echo "Next: read upstream/README.md and upstream/doc/ before running tools."
