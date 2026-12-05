# Explorer-Suite

| | |
|---|---|
| Manifest | [`bucket/Explorer-Suite.json`](../../bucket/Explorer-Suite.json) |
| Upstream | [ntcore.com](https://ntcore.com/explorer-suite/) (Daniel Pistelli, freeware) |
| Install | `scoop install gesu/Explorer-Suite` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Explorer-Suite) (`unigetui://package?manager=scoop&source=gesu&id=Explorer-Suite`) |

NTCore's Explorer Suite, version III: tools for looking inside Windows executables.

- **CFF Explorer**: PE editor that also understands .NET metadata: headers, sections, imports and exports, resources, .NET tables; hex editor, signature scanner, UPX, a scripting language and extensions.
- **PE Detective**: identifies the compiler or packer of a PE file by signatures.
- **Signature Explorer**: edits the signature database.
- **Task Explorer** (x64 and x86; only x86 on 32-bit Windows): process viewer showing loaded modules and memory, with a PE view of each module.
- **Driver List**: lists the loaded drivers.

All shortcuts go into *Scoop Apps\Explorer Suite*. There are no commands on the PATH: these are GUI tools.

## Downloads

NTCore publishes two files, with SHA-256 hashes on the download page: `ExplorerSuite.exe` (Inno Setup, x64 and x86 builds in one) and `CFF_Explorer.zip` (CFF Explorer alone). The package takes both. `pre_install` unpacks the setup with innounp, keeps the build for this machine (innounp names the copies `<name>,1` for x64 and `<name>,2` for x86, as Scoop's Extras bucket also relies on), and moves the signature database (`Signatures`) from the zip next to the exe, because the setup would put it into Public Documents (`Explorer Suite Signatures`). 32-bit Windows gets the x86 builds and no *Task Explorer (x64)*. The setup itself never runs.

The suite has not changed since 18 November 2012; the version is that date. `checkver` reads the date from the download page, and autoupdate takes the hashes from it.

## Settings and data

CFF Explorer keeps its settings in `HKCU\Software\NTCore\CFFExplorer`, outside `persist`, so they survive updates and are shared with an installed copy. Nothing is written next to the exes.

[All packages](../../README.md#packages)
