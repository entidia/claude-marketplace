# DeptAi Marketplace v1.0.3

## Highlights

- Fixes DeptAi activation in Claude Code by correcting the plugin hook configuration format.
- Resolves the `Hook load failed` error caused by `SessionStart` being defined at the root of `hooks/hooks.json`.
- Keeps the DeptAi onboarding, HR, research, inbox, project, and status workflows unchanged.

## Installation

From Claude Code:

```text
/plugin marketplace add entidia/claude-marketplace
/plugin install deptai@entidia-marketplace
```

For local testing from this repository:

```bash
claude plugin marketplace add .
claude plugin install deptai@entidia-marketplace
claude --plugin-dir ./plugins/deptai
```

## Release Assets

Generate plugin packages with:

```bash
./scripts/package-plugin.sh deptai
./scripts/package-all.sh
```

The DeptAi package is written to `dist/deptai.zip`.

## Validation

Before publishing:

```bash
./scripts/validate.sh
claude plugin validate ./plugins/deptai
./scripts/package-plugin.sh deptai
zipinfo -1 dist/deptai.zip
```
