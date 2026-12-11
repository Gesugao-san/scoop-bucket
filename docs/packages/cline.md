# Cline

| | |
|---|---|
| Manifest | [`bucket/Cline.json`](../../bucket/Cline.json) |
| Upstream | [cline/cline](https://github.com/cline/cline) ([cline.bot](https://cline.bot), Apache-2.0) |
| Install | `scoop install gesu/Cline` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Cline` |

The **Cline CLI**: the [Cline](https://cline.bot) AI coding agent in a full-screen terminal interface, with models from many providers. It reads and edits the project in the current folder and runs commands there, asking before it acts. Cline is best known as a VS Code extension; that is the separate package `Cline-Extension` (planned, see [TODO](../../TODO.md)).

Downloads the native Windows build that upstream publishes on npm for its `cline` package (`@cline/cli-windows-x64`, `-windows-arm64`, each a tarball with one `cline.exe`) and unpacks it with Windows' `tar.exe`. The downloads are saved as `.bin`, since Scoop unpacks every name ending in `.tgz`. The hashes are the SHA-512 `integrity` values from the npm registry, which autoupdate also reads; `checkver` follows `cline` on npm.

## Commands and shortcuts

- `cline`: the terminal interface in the current folder.

*Scoop Apps* gets a **Cline** shortcut to `cline-start.cmd`, written at install time: it starts Cline in your profile folder, and keeps the window open if it exits with an error.

## Settings and data

Config, sessions, provider keys and the data of its background hub are in `%USERPROFILE%\.cline` (or `CLINE_DIR`), outside Scoop: they survive updates without `persist`.

## Conflicts

On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) stops when another Scoop app owns a `cline` shim and warns about a copy outside Scoop (`npm install -g cline`). Not in Scoop's official buckets.

[All packages](../../README.md#packages)
