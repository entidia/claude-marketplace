# Claude Code Installation

This repository can be used as a local Claude plugin marketplace during development.

## Add the Local Marketplace

From the repository root:

```bash
claude plugin marketplace add .
```

Then install a plugin by name:

```bash
claude plugin install deptai@entidia-marketplace
```

For external marketplace repositories, Claude Code can use a GitHub repository or Git path as the marketplace source. Keep plugin `source` values valid relative to the marketplace repository.

For the GitHub marketplace release:

```text
/plugin marketplace add entidia/claude-marketplace
/plugin install deptai@entidia-marketplace
```

## Test a Plugin Locally

Run a plugin directly from its folder:

```bash
claude --plugin-dir ./plugins/deptai
```

This is useful while editing skills, commands, agents, hooks, or helper scripts.

## Validate a Plugin

Use Claude Code validation for a plugin folder:

```bash
claude plugin validate ./plugins/deptai
```

Use the repository validation script for marketplace and plugin JSON checks:

```bash
./scripts/validate.sh
```

## Example Commands

```bash
claude plugin marketplace add .
claude plugin install deptai@entidia-marketplace
claude --plugin-dir ./plugins/deptai
claude plugin validate ./plugins/deptai
```
