# Plugin Development

Create new plugins under:

```text
plugins/<plugin-name>/
```

Use lowercase names with hyphens, such as `project-review-tools`.

## Self-Contained Plugin Folders

Each plugin folder must be complete on its own. Do not reference files outside the plugin directory from plugin code, commands, configuration, hooks, monitors, scripts, or MCP settings.

Installed plugins may run from a cache directory or a ZIP extraction directory, so repository-level files are not reliably available.

## Runtime Paths

Use `${CLAUDE_PLUGIN_ROOT}` for paths inside an installed plugin:

```json
{
  "args": ["${CLAUDE_PLUGIN_ROOT}/scripts/server.js"]
}
```

Use `${CLAUDE_PLUGIN_DATA}` for persistent plugin data:

```json
{
  "env": {
    "PLUGIN_DATA": "${CLAUDE_PLUGIN_DATA}"
  }
}
```

## Versioning

Use SemVer for plugin versions. Update each plugin's `.claude-plugin/plugin.json` and the marketplace entry in `.claude-plugin/marketplace.json` together.

## Workflow vs Claude Code Plugins

General workflow plugins, like `example-workflow`, are useful for reusable skills, commands, agents, and cross-environment workflows.

Claude Code specific plugins, like `example-code-extras`, are better for code-environment features such as hooks, monitors, executable helpers, and repository inspection commands.

Keep these concerns separate when it makes installation and maintenance clearer.

## Validation

Keep every `plugin.json` and the root `marketplace.json` valid JSON.

Run:

```bash
./scripts/validate.sh
```

Before publishing ZIP releases, run:

```bash
./scripts/package-all.sh
```
