# Cursor

| | |
|---|---|
| Manifest | [`bucket/Cursor.json`](../../bucket/Cursor.json) |
| Upstream | [cursor.com](https://cursor.com/) (Anysphere, proprietary) |
| Install | `scoop install gesu/Cursor` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Cursor` |

[Cursor](https://cursor.com/), an AI code editor built on VS Code: agents that edit across the project, tab completion, chat, and the VS Code extension ecosystem. An account is needed for the AI features.

Downloads upstream's per-user Inno Setup installer (`CursorUserSetup-x64-<version>.exe`, `-arm64-`) and unpacks it with innounp instead of running it. `checkver` asks Cursor's download API for the stable release; the API now names the same file `GrokBuildUserSetup-…` (same hash), so autoupdate keeps the `CursorUserSetup` name. Hashes were computed from both downloads. *Cursor* goes into Scoop Apps and `cursor` on the `PATH`.

## Portable mode and data

The package turns on VS Code's portable mode: `post_install` removes `"target": "user"` from `resources\app\product.json`, so Cursor keeps everything in the `data` folder next to it, which is in `persist` (`%USERPROFILE%\scoop\persist\Cursor\data`): `user-data` (settings, keybindings, state), `extensions` and `argv.json`. On the first install it copies them in from a standard copy (`%APPDATA%\Cursor`, `%USERPROFILE%\.cursor\extensions`, `%USERPROFILE%\.cursor\argv.json`) and fixes the extension paths. Cursor's own updater does not run in portable mode: update with `scoop update Cursor`. The method is the one of Scoop's Extras bucket ([`cursor`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/cursor.json)), whose `post_install` this package uses unchanged.

## Conflicts

A fresh install stops if Cursor is installed with its own installer (an Uninstall entry *Cursor* or *Cursor (User)* outside Scoop): uninstall it first (*Settings > Apps*, or [Bulk-Crap-Uninstaller](bulk-crap-uninstaller.md), see [Moving from a standalone install](../migrating.md)); its settings and extensions stay in your profile and are copied in. `$env:GESU_ALLOW_EXISTING = '1'` keeps both side by side; it does not take the old copy over.

[All packages](../../README.md#packages)
