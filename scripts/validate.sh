#!/usr/bin/env bash
set -euo pipefail

ERRORS=0

check_file() {
  if [[ ! -f "$1" ]]; then
    echo "Missing file: $1"
    ERRORS=$((ERRORS + 1))
  fi
}

check_json() {
  local file="$1"

  if command -v jq >/dev/null 2>&1; then
    if ! jq empty "$file" >/dev/null 2>&1; then
      echo "Invalid JSON: $file"
      ERRORS=$((ERRORS + 1))
    fi
  else
    echo "Skipping JSON validation for $file because jq is not installed."
  fi
}

check_file ".claude-plugin/marketplace.json"

if [[ -f ".claude-plugin/marketplace.json" ]]; then
  check_json ".claude-plugin/marketplace.json"
fi

for plugin_dir in plugins/*; do
  if [[ -d "$plugin_dir" ]]; then
    manifest="$plugin_dir/.claude-plugin/plugin.json"
    check_file "$manifest"
    check_file "$plugin_dir/README.md"
    check_file "$plugin_dir/CHANGELOG.md"
    check_file "$plugin_dir/LICENSE"

    if [[ -f "$manifest" ]]; then
      check_json "$manifest"
    fi
  fi
done

while IFS= read -r json_file; do
  check_json "$json_file"
done < <(find . -name "*.json" -not -path "./.git/*" -not -path "./dist/*" | sort)

if [[ "$ERRORS" -gt 0 ]]; then
  echo "Validation failed with $ERRORS error(s)."
  exit 1
fi

echo "Validation successful."
