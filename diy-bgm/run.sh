#!/usr/bin/env bash
# One-click batch BGM generation. Run from anywhere.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd)"
cd "$ROOT"

PYTHON="${PYTHON:-python3}"
if [ ! -x "$(command -v "$PYTHON")" ]; then
  echo "[run] python3 not found. Set PYTHON=/path/to/python and retry." >&2
  exit 1
fi

echo "[run] using $PYTHON"
exec "$PYTHON" "$HERE/batch_generate.py" "$@"
