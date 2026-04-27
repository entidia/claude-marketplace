# Example Workflow

`example-workflow` is a general workflow plugin for reusable project review and summarization workflows.

## Components

- `skills/review-project/` provides a project review skill and a supporting checklist reference.
- `commands/audit.md` runs a structured project audit prompt.
- `commands/summarize.md` summarizes project context and next steps.
- `agents/reviewer.md` defines a concise technical reviewer agent.
- `.mcp.json` shows an optional MCP server configuration pattern.

## Installation

Install through the marketplace from the repository root:

```bash
claude plugin marketplace add .
claude plugin install example-workflow@entidia-marketplace
```

For local development, run the plugin directly:

```bash
claude --plugin-dir ./plugins/example-workflow
```

Validate the plugin manifest with:

```bash
claude plugin validate ./plugins/example-workflow
```

## ZIP Packaging

Create a standalone ZIP package from the repository root:

```bash
./scripts/package-plugin.sh example-workflow
```

The generated `dist/example-workflow.zip` contains this plugin's files directly at the archive root, including `.claude-plugin/plugin.json`.

## Self-Contained Files

All files required by this plugin must live inside `plugins/example-workflow/`. Installed plugins may run from a plugin cache or ZIP extraction directory, where repository-level files are not available.

Use `${CLAUDE_PLUGIN_ROOT}` for paths inside the installed plugin and `${CLAUDE_PLUGIN_DATA}` for persistent plugin data.

## MCP Example

The included `.mcp.json` is only an example. It references `${CLAUDE_PLUGIN_ROOT}/scripts/server.js`, but that file is not implemented in this template. Implement `scripts/server.js` before enabling the MCP server, or remove `.mcp.json` if the plugin does not need MCP.
