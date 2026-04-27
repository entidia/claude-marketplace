#!/usr/bin/env bash
set -euo pipefail

PLUGIN_NAME="${1:-}"

if [[ -z "$PLUGIN_NAME" ]]; then
  echo "Usage: $0 <plugin-name>"
  exit 1
fi

PLUGIN_DIR="plugins/${PLUGIN_NAME}"
DIST_DIR="dist"

if [[ ! -d "$PLUGIN_DIR" ]]; then
  echo "Plugin directory not found: $PLUGIN_DIR"
  exit 1
fi

if [[ ! -f "$PLUGIN_DIR/.claude-plugin/plugin.json" ]]; then
  echo "Missing plugin manifest: $PLUGIN_DIR/.claude-plugin/plugin.json"
  exit 1
fi

mkdir -p "$DIST_DIR"

OUTPUT="${DIST_DIR}/${PLUGIN_NAME}.zip"
rm -f "$OUTPUT"

(
  cd "$PLUGIN_DIR"
  zip -r "../../$OUTPUT" . \
    -x "*.DS_Store" \
    -x ".git/*" \
    -x "node_modules/*"
)

echo "Created $OUTPUT"
