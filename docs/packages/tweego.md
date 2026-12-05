# Tweego

| | |
|---|---|
| Manifest | [`bucket/Tweego.json`](../../bucket/Tweego.json) |
| Upstream | [motoslave.net/tweego](https://www.motoslave.net/tweego/) ([tmedwards/tweego](https://github.com/tmedwards/tweego), Thomas Michael Edwards, BSD-2-Clause) |
| Install | `scoop install gesu/Tweego` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Tweego) (`unigetui://package?manager=scoop&source=gesu&id=Tweego`) |

Command-line compiler for [Twine](https://en.wikipedia.org/wiki/Twine_(software)) stories written in Twee, Twine's plain-text notation: it turns Twee, CSS and JavaScript files into a single playable HTML story, with any Twine 1 or Twine 2 story format. It reads [Twee 3](https://github.com/iftechfoundation/twine-specs/blob/master/twee-3-specification.md) and Twee 1 sources (and Twee2 sources with `--twee2-compat`), watches sources and recompiles on change (`-w`), and decompiles a story published by Twine back into Twee (`-d`). Written in Go by the author of the SugarCube story format, as an alternative to editing stories in Twine itself, for example under version control.

Downloads the official zips from the GitHub release: `tweego-2.1.1-windows-x64.zip` and `tweego-2.1.1-windows-x86.zip`. Upstream ships no ARM64 build; on ARM64 Windows Scoop falls back to the x64 one, which runs emulated. Upstream publishes no checksums, so autoupdate hashes the download itself. 2.1.1 (February 2020) is the latest release, and the repository has had no commits since 2021. The same zips are on the author's site, motoslave.net, but it was not reachable while this manifest was written, so it is not in [`mirrors.psd1`](../../mirrors.psd1) yet.

## Commands and shortcuts

- `tweego`: the compiler. `tweego -o story.html src` compiles everything in the `src` folder; `-f <id>` picks a story format (default: `sugarcube-2`); `--list-formats` lists the formats it found.

*Scoop Apps* gets a **Tweego** shortcut. `tweego.exe` without arguments prints its help and exits at once, so the shortcut opens `Tweego.cmd`, a micro-launcher written at install time that shows the version, the story formats found, and examples, and waits for a key.

## Story formats

The zip bundles the story formats current in 2019, in `storyformats` next to `tweego.exe`:

| Folder (format ID) | Version |
|---|---|
| `sugarcube-2` | 2.30.0 |
| `sugarcube-1` | 1.0.35 |
| `harlowe-3` | 3.1.0 |
| `harlowe-2` | 2.1.0 |
| `harlowe-1` | 1.2.4 |
| `snowman-2` | 2.0.2 |
| `snowman-1` | 1.4.0 |
| `chapbook-1` | 1.0.0 |
| `paperthin-1` | 1.0.0 (proofing) |

They are older than the formats in current Twine 2. For newer ones, unpack each format into its own folder in `%USERPROFILE%\scoop\persist\Tweego\storyformats-user` (for example `storyformats-user\sugarcube-2\format.js`). The manifest puts that folder on `TWEEGO_PATH` (`env_set`), and keeps it in `persist`, so it survives updates; `scoop uninstall --purge` deletes it.

Tweego looks for formats in this order ([`config.go`](https://github.com/tmedwards/tweego/blob/v2.1.1/config.go), [`formats.go`](https://github.com/tmedwards/tweego/blob/v2.1.1/formats.go)): `storyformats` next to `tweego.exe`, then `storyformats` (or `.storyformats`) in the user's home folder and in the current folder, then each folder on `TWEEGO_PATH`. A format found later replaces one with the same folder name found earlier, so a format in `storyformats-user` wins over the bundled one. `TWEEGO_PATH` is set for the user and takes effect in consoles opened after the install.

## Conflicts

Scoop's official buckets have no Tweego (checked Main, Extras, Games, Versions, Nonportable and Java on 4 December 2026).

When installing, the manifest checks for other copies of the `tweego` command (through [`scripts/common/Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1)): a shim of the same name owned by another Scoop app stops the install, since installing or removing either app breaks the other; a copy installed without Scoop that is on the PATH only gets a warning, since both work and whichever comes first on the PATH answers.

[All packages](../../README.md#packages)
