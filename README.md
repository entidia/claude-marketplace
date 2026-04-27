# DeptAi Marketplace

This repository is a Claude plugin marketplace for DeptAi plus two small example plugins. It can be used as a GitHub marketplace repository and as a source for packaging individual plugins as ZIP files.

The structure is intentionally simple: no package manager, no framework, and no generated build layer. Each plugin is kept in its own folder under `plugins/`.

## Repository Structure

- `.claude-plugin/marketplace.json` defines the marketplace and points to installable plugins.
- `plugins/deptai/` contains the DeptAi virtual AI branch office plugin for Claude Code and Claude Cowork.
- `plugins/example-workflow/` contains a general workflow plugin with skills, commands, an agent, and an example MCP configuration.
- `plugins/example-code-extras/` contains a Claude Code oriented plugin with hooks, monitors, commands, and executable helper tools.
- `docs/` contains installation, development, and publishing notes.
- `scripts/` contains validation and ZIP packaging helpers.
- `dist/` is used for generated plugin ZIP files.

## Marketplace Installation

When this repository is available locally, add it as a Claude plugin marketplace:

```bash
claude plugin marketplace add ./claude-marketplace
claude plugin install deptai@entidia-marketplace
```

If you are already in the repository root, use:

```bash
claude plugin marketplace add .
claude plugin install deptai@entidia-marketplace
```

Marketplace installation reads `.claude-plugin/marketplace.json` and resolves each plugin from its `source` path.

For GitHub-based installation from Claude Code, register the GitHub marketplace repository:

```text
/plugin marketplace add entidia/claude-marketplace
/plugin install deptai@entidia-marketplace
```

## ZIP Installation

ZIP installation packages one plugin at a time. The ZIP must contain `.claude-plugin/plugin.json` at the top level of the archive. Do not ZIP the entire marketplace repository when a system expects a single plugin package.

Create plugin ZIP files with:

```bash
./scripts/package-plugin.sh deptai
./scripts/package-all.sh
```

Generated ZIP files are written to `dist/`.

## Local Development

Run a plugin directly from its folder while developing:

```bash
claude --plugin-dir ./plugins/deptai
```

Validate repository manifests with:

```bash
./scripts/validate.sh
```

## Self-Contained Plugins

Every plugin must be fully self-contained. Files outside a plugin folder are not reliably available after installation because plugins may run from a plugin cache or ZIP extraction directory.

Use `${CLAUDE_PLUGIN_ROOT}` for paths inside an installed plugin and `${CLAUDE_PLUGIN_DATA}` for persistent plugin data.

## Plugins

`deptai` is the main plugin. It sets up a German-language virtual AI branch office with onboarding, HR, research, inbox, project, and status workflows.

`example-workflow` is a general workflow plugin. It demonstrates a reusable review skill, project audit and summary commands, a reviewer agent, and an optional `.mcp.json` example.

`example-code-extras` is a Claude Code specific plugin. It demonstrates placeholder hooks and monitors, an inspection command, a helper executable in `bin/`, and a setup script.

See the `docs/` directory for installation, development, and publishing guidance.
