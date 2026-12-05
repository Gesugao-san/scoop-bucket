# opencode

| | |
|---|---|
| Manifest | [`bucket/opencode.json`](../../bucket/opencode.json) |
| Upstream | [anomalyco/opencode](https://github.com/anomalyco/opencode) ([opencode.ai](https://opencode.ai), MIT) |
| Install | `scoop install gesu/opencode` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=opencode) (`unigetui://package?manager=scoop&source=gesu&id=opencode`) |

[opencode](https://opencode.ai), an open source AI coding agent with a full-screen terminal interface. It reads and edits the project in the current folder and runs commands there, with models from many providers (Anthropic, OpenAI, Google, local models and others), and also has a headless server mode and IDE integrations.

Downloads the native Windows builds that upstream publishes on npm for its `@opencode/cli` package: `@opencode/cli-windows-x64`, `-windows-x64-baseline` and `-windows-arm64`, each a tarball with a single `opencode.exe`. For x64 both builds are downloaded: the regular one needs AVX2, the baseline one runs on any x64 CPU; `pre_install` asks Windows whether the CPU has AVX2 and unpacks the matching one with Windows' `tar.exe`. The downloads are saved as `.bin`: Scoop unpacks every name ending in `.tgz`, even with another extension after it, and both builds would land in the same folder. The hashes are the SHA-512 `integrity` values from the npm registry, which autoupdate also reads. Same files as Scoop's Main bucket ([`opencode`](https://github.com/ScoopInstaller/Main/blob/master/bucket/opencode.json), 2.4.5 as of December 2026), which uses only the AVX2 build on x64.

## Commands and shortcuts

- `opencode`: the terminal interface in the current folder; `opencode run "<prompt>"` for one task without the interface, `opencode serve` for the headless server.

*Scoop Apps* gets an **opencode** shortcut to `opencode-start.cmd`, written at install time: it starts opencode in your profile folder instead of the app folder, and keeps the window open if it exits with an error. For a project, open a console in its folder and run `opencode`.

## Updates

Update with `scoop update opencode`. opencode can check for updates and install them itself, which would replace the exe behind Scoop's back; to turn that off, set `"update": "disable"` in its global config (`%USERPROFILE%\.config\opencode\opencode.json`). The package does not write that file for you.

## Settings and data

Config, sessions, logs and the keys of model providers are kept in your profile (the global config in `%USERPROFILE%\.config\opencode`), not next to the exe: they survive updates without `persist`, and `scoop uninstall --purge` does not delete them. A machine-wide config can go to `%ProgramData%\opencode`.

## Conflicts

Scoop's Main bucket has [`opencode`](https://github.com/ScoopInstaller/Main/blob/master/bucket/opencode.json); Scoop treats it and `gesu/opencode` as the same app. On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) stops when another Scoop app owns an `opencode` shim and warns about copies outside Scoop (npm's `opencode-ai` or `@opencode/cli`, upstream's install script).

[All packages](../../README.md#packages)
