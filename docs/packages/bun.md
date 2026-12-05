# Bun

| | |
|---|---|
| Manifest | [`bucket/Bun.json`](../../bucket/Bun.json) |
| Upstream | [oven-sh/bun](https://github.com/oven-sh/bun) ([bun.sh](https://bun.sh), MIT) |
| Install | `scoop install gesu/Bun` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Bun) (`unigetui://package?manager=scoop&source=gesu&id=Bun`) |

JavaScript and TypeScript runtime with its own package manager (`bun install`, which also reads `package.json` and `node_modules` like npm), bundler (`bun build`) and test runner (`bun test`), all in one `bun.exe`. UniGetUI lists Bun as a package manager: it uses `bun` for global packages.

Downloads the official zips from the GitHub release. For x64 upstream ships two builds: `bun-windows-x64.zip` needs a CPU with AVX2, `bun-windows-x64-baseline.zip` runs on any x64 CPU. Both are downloaded; `pre_install` asks Windows whether the CPU has AVX2 (`IsProcessorFeaturePresent(40)`) and keeps the matching `bun.exe`. ARM64 gets `bun-windows-aarch64.zip`; there is no 32-bit build. Autoupdate takes the hashes from the release's `SHASUMS256.txt`. Same files and hashes as Scoop's Main bucket ([`bun`](https://github.com/ScoopInstaller/Main/blob/master/bucket/bun.json), 1.4.5 as of December 2026).

## Commands and shortcuts

- `bun`: runtime, package manager, bundler, test runner.
- `bunx`: runs a package without installing it (`bun x`).

*Scoop Apps* gets a **Bun** shortcut to `Bun.cmd`, a micro-launcher written at install time that shows the version and common commands and waits for a key.

## Updates

Update with `scoop update Bun`. `bun upgrade` replaces `bun.exe` in place, inside the Scoop folder, behind Scoop's back.

## Settings and data

Bun writes nothing next to its exe. Global packages (`bun add -g`) and their commands go to `%USERPROFILE%\.bun\install\global` and `%USERPROFILE%\.bun\bin`, and the package cache to `%USERPROFILE%\.bun\install\cache`, exactly where Bun's own install script puts them: they survive updates without `persist`, are shared with any other copy of Bun, and `scoop uninstall --purge` does not delete them. `post_install` adds `%USERPROFILE%\.bun\bin` to the user `PATH`, as the install script does, so the commands of global packages work; it stays there after uninstalling.

## Conflicts

Scoop's Main bucket has [`bun`](https://github.com/ScoopInstaller/Main/blob/master/bucket/bun.json) too; Scoop treats `main/bun` and `gesu/Bun` as the same app, so run `scoop uninstall bun` before switching. Main keeps global packages in its `persist` folder instead (it sets `BUN_INSTALL`), and moves an existing `%USERPROFILE%\.bun` there on install.

On a fresh install, `pre_install` runs [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) for `bun` and `bunx`: another Scoop app owning those shims stops the install; a copy installed without Scoop (Bun's install script puts `bun.exe` into `%USERPROFILE%\.bun\bin`, also npm, winget) only gets a warning, and whichever comes first on the `PATH` answers. Scoop's shims come first: Scoop's shim folder is earlier in the user `PATH` than `%USERPROFILE%\.bun\bin`, which this package appends at the end.

[All packages](../../README.md#packages)
