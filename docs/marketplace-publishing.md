# Marketplace Publishing

The root `.claude-plugin/marketplace.json` describes the marketplace and lists every installable plugin.

Each plugin entry needs its own `source` value:

```json
{
  "name": "deptai",
  "source": "./plugins/deptai"
}
```

For Git-based marketplace usage, relative paths are resolved from the marketplace repository. This makes a GitHub repository a good distribution format for a marketplace with multiple plugins.

Be careful when linking directly to a standalone `marketplace.json` URL. Relative plugin sources can become ambiguous or unusable if Claude cannot resolve them relative to the repository layout.

## Recommended Distribution

Publish the marketplace as a GitHub repository or another Git repository. Keep plugin sources as relative paths under `plugins/`.

Maintain versions carefully:

- Update each plugin's `.claude-plugin/plugin.json`.
- Update the matching entry in `.claude-plugin/marketplace.json`.
- Keep plugin `CHANGELOG.md` files current.
- Package ZIP releases from plugin roots, not from the marketplace root.

For a GitHub release of version 1.0.3, publish the repository at `entidia/claude-marketplace`, tag the release as `v1.0.3`, and attach the generated plugin ZIPs from `dist/` as release assets.
