# Codex

| | |
|---|---|
| Manifest | [`bucket/Codex.json`](../../bucket/Codex.json) |
| Upstream | [openai/codex](https://github.com/openai/codex) (Apache-2.0) |
| Install | `scoop install gesu/Codex` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Codex` |

[Codex CLI](https://github.com/openai/codex), OpenAI's AI coding agent with a full-screen terminal interface: it reads and edits the project in the current folder and runs commands there, in a sandbox. Sign in with `codex login` (ChatGPT account) or set `OPENAI_API_KEY`. The desktop app is the separate package `Codex-Desktop` (planned, see [TODO](../../TODO.md)).

Downloads upstream's Windows package from GitHub Releases (`codex-package-<arch>-pc-windows-msvc.tar.gz`, x64 and ARM64): `bin\codex.exe` with its helpers, the Windows sandbox setup and command runner in `codex-resources`, and the `rg.exe` it searches with in `codex-path`. Hashes come from the release's `codex-package_SHA256SUMS`, which autoupdate also reads; `checkver` skips alpha, beta, rc and preview tags. Same files as Scoop's Main bucket ([`codex`](https://github.com/ScoopInstaller/Main/blob/master/bucket/codex.json)).

## Commands and shortcuts

- `codex`: the terminal interface in the current folder; `codex exec "<prompt>"` for one task without it.

*Scoop Apps* gets a **Codex** shortcut to `codex-start.cmd`, written at install time: it starts Codex in your profile folder instead of the app folder, and keeps the window open if it exits with an error.

## Settings and data

Config (`config.toml`), sessions, logs and credentials are in `%USERPROFILE%\.codex` (or where `CODEX_HOME` points), outside Scoop: they survive updates without `persist`, and `scoop uninstall --purge` does not delete them.

## Conflicts

On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) stops when another Scoop app owns a `codex` shim (`main/codex`) and warns about copies outside Scoop (npm's `@openai/codex`).

[All packages](../../README.md#packages)
