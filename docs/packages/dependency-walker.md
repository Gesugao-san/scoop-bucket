# Dependency-Walker

| | |
|---|---|
| Manifest | [`bucket/Dependency-Walker.json`](../../bucket/Dependency-Walker.json) |
| Upstream | [dependencywalker.com](https://www.dependencywalker.com/) (Steve P. Miller, freeware) |
| Install | `scoop install gesu/Dependency-Walker` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Dependency-Walker) (`unigetui://package?manager=scoop&source=gesu&id=Dependency-Walker`) |

Dependency Walker (`depends.exe`): the classic tool that shows the tree of DLLs an exe or DLL loads, with the functions each one imports and exports, and can profile a program to see what it loads at run time. Command `depends`; *Scoop Apps* gets **Dependency Walker**. Help is in `depends.chm` next to the exe.

Downloads the x64 or x86 zip from dependencywalker.com (the IA-64 build is left out: Scoop has no such architecture). Upstream publishes no hash. Version 2.2.6000 is from 2006 and is the last one; the license lets anyone use and pass it on free of charge, but not sell it or bundle it with another product.

## Old Windows only, really

Dependency Walker predates API sets (`api-ms-win-*`, `ext-ms-*`), side-by-side assemblies and delay-load changes of later Windows, so on Windows 7 and later it reports many DLLs as missing or with errors although the program loads fine. It is still right on XP and Vista. On newer Windows use [`Dependencies`](dependencies.md), its modern rewrite, which the manifest suggests.

## Settings and data

Its settings (window layout, search paths) are kept in the registry under `HKCU`, outside `persist`; they survive updates. Saved sessions (`.dwi`) go wherever you save them.

## Conflicts

A fresh install stops while another Scoop app owns the `depends` command, and warns about a `depends.exe` on the PATH installed without Scoop (some Visual Studio and Windows SDK versions shipped one).

[All packages](../../README.md#packages)
