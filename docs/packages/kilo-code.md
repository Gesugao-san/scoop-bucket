# Kilo-Code

| | |
|---|---|
| Manifest | [`bucket/Kilo-Code.json`](../../bucket/Kilo-Code.json) |
| Upstream | [Kilo-Org/kilocode](https://github.com/Kilo-Org/kilocode) ([kilo.ai](https://kilo.ai), MIT) |
| Install | `scoop install gesu/Kilo-Code` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Kilo-Code` |

The **Kilo Code CLI**: the [Kilo Code](https://kilo.ai) AI coding agent in a full-screen terminal interface, plus a local web console, with models from many providers. Kilo Code is best known as a VS Code extension; that is the separate package `Kilo-Code-Extension` (planned, see [TODO](../../TODO.md)).

Downloads the native Windows builds that upstream publishes on npm for its `@kilocode/cli` package: `@kilocode/cli-windows-x64`, `-windows-x64-baseline` and `-windows-arm64`, each a tarball whose `bin` folder holds `kilo.exe`, the web console and tree-sitter grammars. For x64 both builds are downloaded: the regular one needs AVX2, the baseline one runs on any x64 CPU; `pre_install` asks Windows whether the CPU has AVX2 and unpacks the matching one with `tar.exe`. Hashes are the npm registry's SHA-512 `integrity` values; `checkver` follows `@kilocode/cli` on npm, which can be a few releases behind the GitHub tags.

## Commands and shortcuts

- `kilo` (also `kilocode`): the terminal interface in the current folder.

*Scoop Apps* gets a **Kilo Code** shortcut to `kilo-start.cmd`, which starts it in your profile folder and keeps the window open on an error.

## Settings and data

Config, sessions and provider keys are kept in your profile by the CLI, outside Scoop: they survive updates without `persist`.

## Conflicts

On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) stops when another Scoop app owns `kilo` or `kilocode` and warns about a copy outside Scoop (`npm install -g @kilocode/cli`). Not in Scoop's official buckets.

[All packages](../../README.md#packages)
