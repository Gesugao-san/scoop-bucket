# Dependencies

| | |
|---|---|
| Manifest | [`bucket/Dependencies.json`](../../bucket/Dependencies.json) |
| Upstream | [lucasg/Dependencies](https://github.com/lucasg/Dependencies) (MIT) |
| Install | `scoop install gesu/Dependencies` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Dependencies) (`unigetui://package?manager=scoop&source=gesu&id=Dependencies`) |

Dependencies: a rewrite of [Dependency Walker](dependency-walker.md) in C# for finding why a DLL or an exe does not load. It knows what Dependency Walker predates: API sets (`api-ms-win-*`), side-by-side manifests (WinSxS), known DLLs and .NET assemblies, so it does not flag them as missing on Windows 7 and later. GUI (**Dependencies** in *Scoop Apps*, command `DependenciesGui`) and a command-line tool (`Dependencies -chain <file>`, `-imports`, `-exports`, `-json`).

Downloads the x64 or x86 zip from the GitHub release. Upstream's last release is 1.11.1 from 2021; it still works on Windows 10 and 11. Needs .NET Framework 4.6.2 or later; the Visual C++ runtime it needs ships in the zip.

## Settings and data

The GUI keeps its few settings (recent files, tree options) with .NET's user settings under `%LOCALAPPDATA%\Dependencies`, outside `persist`, so they survive updates anyway. `scoop update` stops while the GUI from this package runs.

## Conflicts

A fresh install stops while another Scoop app owns the `Dependencies` or `DependenciesGui` commands (such as `extras/dependencies`), and warns about copies on the PATH installed without Scoop.

[All packages](../../README.md#packages)
