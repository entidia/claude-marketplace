#!/usr/bin/env bash
set -euo pipefail

for plugin_dir in plugins/*; do
  if [[ -d "$plugin_dir" ]]; then
    plugin_name="$(basename "$plugin_dir")"
    ./scripts/package-plugin.sh "$plugin_name"
  fi
done
