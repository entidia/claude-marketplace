# DeptAi Marketplace v1.0.2

## Highlights

- Adds `deptai`, a German-language virtual AI branch office plugin for Claude Code and Claude Cowork.
- Includes onboarding, hiring, firing, inbox processing, project creation, status reporting, HR, and research workflows.
- Registers the marketplace as `claude-marketplace` for GitHub-based installation.

## Installation

From Claude Code:

```text
/plugin marketplace add entidia/claude-marketplace
/plugin install deptai@claude-marketplace
```

For local testing from this repository:

```bash
claude plugin marketplace add .
claude plugin install deptai@claude-marketplace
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
./scripts/package-plugin.sh deptai
zipinfo -1 dist/deptai.zip
```
