# Regshot

| | |
|---|---|
| Manifest | [`bucket/Regshot.json`](../../bucket/Regshot.json) |
| Upstream | [SourceForge: regshot](https://sourceforge.net/projects/regshot/) (The Regshot Team) |
| Install | `scoop install gesu/Regshot` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Regshot) (`unigetui://package?manager=scoop&source=gesu&id=Regshot`) |

Regshot takes a snapshot of the registry (and, optionally, of chosen folders), takes a second one after a change, and lists every key, value, file and folder that was added, removed or modified, as text or HTML. It fills the gap [`Total-Registry`](total-registry.md) leaves next to Registry Workshop: comparing the registry before and after an install. Run it elevated to see every change; without admin rights it misses what the current user cannot read.

## Version

Upstream has published nothing since 2015. The package uses **1.9.1-beta r321** (1 August 2015), the last build of all, rather than 1.9.0 (2 February 2013), the last one without a beta label. Each archive holds four builds: x64 and x86, ANSI and Unicode. The shortcut and the `regshot` command start the Unicode build for the machine; the ANSI builds are in the app folder too. There is no ARM64 build, so ARM64 gets the x64 one (Scoop's fallback, runs emulated). `checkver` reads SourceForge's file feed, in case a new build appears; the package is listed as EOL in [`update-tiers.json`](../../update-tiers.json), so it is checked monthly.

## License

The ReadMe grants the GNU GPL, version 2 or later, which the manifest gives. The `License.txt` shipped next to it is the text of the LGPL 2.1; the manifest follows the explicit grant.

## Settings

Regshot keeps its settings (output folder, folders to scan, keys and folders to skip, UI options) in `regshot.ini` next to the exe, written in place with `WritePrivateProfileString`. The manifest persists it, so it lives in `%USERPROFILE%\scoop\persist\Regshot` and survives updates. Snapshots saved with *Shot and save...* go wherever you save them.

Not in Scoop's official buckets.

[All packages](../../README.md#packages)
