#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DIST_DIR="$ROOT_DIR/dist"

rm -rf "$DIST_DIR"
mkdir -p "$DIST_DIR"

cp "$ROOT_DIR/index.html" "$DIST_DIR/index.html"
cp "$ROOT_DIR/styles.css" "$DIST_DIR/styles.css"

if [[ -f "$ROOT_DIR/script.js" ]]; then
  cp "$ROOT_DIR/script.js" "$DIST_DIR/script.js"
fi

echo "Built static site into $DIST_DIR"
