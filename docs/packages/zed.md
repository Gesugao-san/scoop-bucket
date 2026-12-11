# Zed

| | |
|---|---|
| Manifest | [`bucket/Zed.json`](../../bucket/Zed.json) |
| Upstream | [zed-industries/zed](https://github.com/zed-industries/zed) ([zed.dev](https://zed.dev/), GPL-3.0-or-later; server parts AGPL-3.0, GPUI Apache-2.0) |
| Install | `scoop install gesu/Zed` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Zed` |

[Zed](https://zed.dev/), a fast code editor written in Rust: multi-buffer editing, built-in language servers and debugger, real-time collaboration, and an agent panel that works with external agents (Claude Code, Codex, opencode and others over the Agent Client Protocol) or models directly.

Downloads upstream's Inno Setup installer from GitHub Releases (`Zed-x86_64.exe`, `Zed-aarch64.exe`) and unpacks its `{app}` part with innounp instead of running it, so no Uninstall entry, file associations or context menu are written. `zed` (the CLI, `bin\zed.exe`) goes on the `PATH`; *Zed* goes into Scoop Apps. Upstream publishes no checksums, so the hashes were computed from the downloads (same as Scoop's Extras bucket).

## Updates

Zed updates itself by default, and its updater would install a second copy with the official installer. Turn it off with `"auto_update": false` in `%APPDATA%\Zed\settings.json` and update with `scoop update Zed`. The package does not write that file for you.

## Settings and data

Settings, keymaps and themes are in `%APPDATA%\Zed`; extensions, language servers, logs and the database in `%LOCALAPPDATA%\Zed`. Both are outside Scoop: they survive updates without `persist`, and a copy installed with Zed's installer uses the same folders, so moving over keeps everything.

## Conflicts

A fresh install stops if Zed is installed with its own installer (an Uninstall entry named *Zed* outside Scoop). Uninstall it first (*Settings > Apps*, or [Bulk-Crap-Uninstaller](bulk-crap-uninstaller.md), see [Moving from a standalone install](../migrating.md)); the settings stay. `$env:GESU_ALLOW_EXISTING = '1'` keeps both side by side; it does not take the old copy over.

Scoop's Extras bucket has [`zed`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/zed.json).

[All packages](../../README.md#packages)
