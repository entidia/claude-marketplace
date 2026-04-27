# Claude Cowork Installation

Claude Cowork installations commonly use one ZIP file per plugin. Package the plugin itself, not the full marketplace repository.

## Create a Plugin ZIP

From the repository root:

```bash
./scripts/package-plugin.sh deptai
```

This creates:

```text
dist/deptai.zip
```

The ZIP contains the plugin root directly. Its top level includes `.claude-plugin/plugin.json`. If your Cowork upload flow expects a `.plugin` extension, use the same archive content with the expected extension.

## Important ZIP Layout

Do not ZIP the entire marketplace repository for a single plugin upload. A valid plugin ZIP should have this shape:

```text
.claude-plugin/plugin.json
README.md
commands/
skills/
```

The exact folders depend on the plugin.

## Admin Upload and Sync

Upload the generated plugin ZIP through the available Cowork admin flow for your organization. Admin upload, organization management, and plugin distribution options may vary by plan and admin permissions.

Some Cowork setups may support GitHub synchronization. Internal or private GitHub repositories can be relevant for organization-level sync and controlled plugin distribution.

When using GitHub sync, keep every plugin self-contained and ensure the marketplace or sync configuration points to the intended plugin folder.
