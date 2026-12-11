# OpenCode-Desktop

| | |
|---|---|
| Manifest | [`bucket/OpenCode-Desktop.json`](../../bucket/OpenCode-Desktop.json) |
| Upstream | [anomalyco/opencode](https://github.com/anomalyco/opencode) ([opencode.ai](https://opencode.ai), MIT) |
| Install | `scoop install gesu/OpenCode-Desktop` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=OpenCode-Desktop` |

The desktop app of [opencode](https://opencode.ai), the open source AI coding agent: projects, sessions and diffs in a window instead of the terminal, with the same models and providers. The terminal version is [`opencode`](opencode.md); the two can be installed side by side and share the global config.

Downloads upstream's electron-builder NSIS installer from GitHub Releases (`opencode-desktop-win-x64.exe`, `-arm64.exe`) and unpacks the program (`$PLUGINSDIR\app-*.7z`) instead of running the installer, so no Uninstall entry is written. The app folder gets read access for *ALL APPLICATION PACKAGES*, as an installed copy has, which the app's sandboxed child processes need. *OpenCode Desktop* goes into Scoop Apps. Hashes come from the release's `SHA256SUMS`; `checkver` follows the npm package `@opencode/cli`, released together with the desktop app. Same files as Scoop's Extras bucket ([`opencode-desktop`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/opencode-desktop.json)).

## Settings and data

Config (`%USERPROFILE%\.config\opencode`, shared with the terminal version), sessions and the app's own data are kept in your profile, outside Scoop: they survive updates without `persist`. OpenCode 2 cannot read OpenCode 1 settings; see upstream's [migration guide](https://opencode.ai/docs/migrate-v1/).

[All packages](../../README.md#packages)
