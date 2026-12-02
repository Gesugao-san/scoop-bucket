# Deno

| | |
|---|---|
| Manifest | [`bucket/Deno.json`](../../bucket/Deno.json) |
| Upstream | [denoland/deno](https://github.com/denoland/deno) ([deno.com](https://deno.com), MIT) |
| Install | `scoop install gesu/Deno` |

Runtime for JavaScript and TypeScript, built on V8 and Rust, that runs code without access to files, the network or the environment until it is allowed (`--allow-read`, `--allow-net` and so on, or a prompt). It comes with its own formatter (`deno fmt`), linter (`deno lint`), test runner (`deno test`), task runner and a compiler to a single exe (`deno compile`), and runs most npm packages.

In this bucket it is mainly here for [`yt-dlp`](yt-dlp.md) and [`yt-dlp-nightly`](yt-dlp-nightly.md), which depend on it: YouTube hides its video URLs behind JavaScript challenges, and yt-dlp solves them with its [EJS](https://github.com/yt-dlp/yt-dlp/wiki/EJS) scripts run by an external JavaScript runtime. yt-dlp prefers Deno and only enables Deno by default, since Deno runs the scripts in its sandbox; it finds `deno` on the `PATH`, where Scoop's shim puts it.

Downloads the official zips from the GitHub release: `deno-x86_64-pc-windows-msvc.zip` and `deno-aarch64-pc-windows-msvc.zip`, each a single `deno.exe`. Upstream ships no 32-bit Windows build, so the package has none (and neither do the yt-dlp packages, which depend on it). Autoupdate takes the hashes from the `.sha256sum` file next to each zip (output of PowerShell's `Get-FileHash`). Same files and hashes as Scoop's Main bucket ([`deno`](https://github.com/ScoopInstaller/Main/blob/master/bucket/deno.json), 2.9.8 as of December 2026).

Mirror: deno.land serves the same zips at `https://dl.deno.land/release/v<version>/<file>`; SourceForge has a copy of the releases (project `deno.mirror`). Neither is in [`mirrors.psd1`](../../mirrors.psd1) yet: when this package was added, dl.deno.land was not reachable from the environment it was written in, and the SourceForge download did not finish in time to compare its hash.

## Commands and shortcuts

- `deno`: the runtime and all its tools (`deno run`, `deno repl`, `deno fmt`, `deno lint`, `deno test`, `deno task`, `deno compile`, ...).

*Scoop Apps* gets a **Deno** shortcut. `deno.exe` without arguments opens its interactive shell, so the shortcut opens `Deno.cmd`, a micro-launcher written at install time that shows the version and common commands and waits for a key.

## Updates

Update with `scoop update Deno`. `deno upgrade` downloads the new version and replaces `deno.exe` in place, inside the Scoop folder, behind Scoop's back: Scoop still reports the old version, and its next update replaces the file again.

## Settings and data

Deno writes nothing next to its exe. Its cache (remote modules, npm packages, type-checked and compiled code) is `%LOCALAPPDATA%\deno`, or the folder in `DENO_DIR`; programs installed with `deno install -g` go to `%USERPROFILE%\.deno\bin`. Both are outside the Scoop folder, so they survive updates without `persist`, and `scoop uninstall --purge` does not delete them; `deno clean` empties the cache.

## Conflicts

Scoop's Main bucket has [`deno`](https://github.com/ScoopInstaller/Main/blob/master/bucket/deno.json) too. Scoop treats `main/deno` and `gesu/Deno` as the same app: while one is installed, installing the other says it is already installed. Run `scoop uninstall deno` first, then install the other one. A yt-dlp package from this bucket is satisfied by either: Scoop checks dependencies by name.

On a fresh install, `pre_install` runs [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1):

- If another Scoop app owns a `deno` shim, the install stops: Scoop overwrites the shim with the app installed last, and uninstalling either one deletes it.
- A `deno.exe` installed without Scoop and found on the `PATH` (deno.land's install script in `%USERPROFILE%\.deno\bin`, winget, Chocolatey, Cargo) only gets a warning. Deno registers nothing, so both copies work, and whichever folder comes first on the `PATH` answers `deno`.

[All packages](../../README.md#packages)
