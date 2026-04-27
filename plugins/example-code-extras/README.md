# Example Code Extras

`example-code-extras` is a Claude Code specific plugin for repository inspection helpers and code-workflow extensions.

## Claude Code Focus

This plugin demonstrates components that are especially useful in Claude Code environments, including hooks, monitors, commands, and executable helper tools.

## Components

- `hooks/hooks.json` is a placeholder hook configuration.
- `monitors/monitors.json` is a placeholder monitor configuration.
- `commands/inspect.md` provides a repository inspection prompt.
- `bin/example-tool` is an executable helper script.
- `scripts/setup.sh` is a setup script placeholder.

## Installation

Install through the marketplace from the repository root:

```bash
claude plugin marketplace add .
claude plugin install example-code-extras@entidia-marketplace
```

For local development, run the plugin directly:

```bash
claude --plugin-dir ./plugins/example-code-extras
```

Validate the plugin manifest with:

```bash
claude plugin validate ./plugins/example-code-extras
```

## ZIP Packaging

Create a standalone ZIP package from the repository root:

```bash
./scripts/package-plugin.sh example-code-extras
```

The generated `dist/example-code-extras.zip` contains this plugin's files directly at the archive root, including `.claude-plugin/plugin.json`.

## Self-Contained Files

All files required by this plugin must live inside `plugins/example-code-extras/`. Installed plugins may run from a plugin cache or ZIP extraction directory, where repository-level files are not available.

Use `${CLAUDE_PLUGIN_ROOT}` for paths inside the installed plugin and `${CLAUDE_PLUGIN_DATA}` for persistent plugin data.
