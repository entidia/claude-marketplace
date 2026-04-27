# AGENTS.md

## Repository purpose

This repository contains Claude plugin marketplace definitions and one or more installable Claude plugins.

## Repository expectations

- Keep each plugin self-contained.
- Do not reference files outside the plugin directory from plugin code or configuration.
- Use `${CLAUDE_PLUGIN_ROOT}` for paths inside installed plugins.
- Use `${CLAUDE_PLUGIN_DATA}` for persistent plugin data.
- Keep `marketplace.json` and every `plugin.json` valid JSON.
- Run `./scripts/validate.sh` before committing changes.
- Run `./scripts/package-all.sh` before preparing ZIP releases.

## Style

- Prefer simple, explicit folder structures.
- Keep examples minimal but functional.
- Do not add unnecessary build tooling.
