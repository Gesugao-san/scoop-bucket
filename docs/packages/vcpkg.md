# vcpkg

| | |
|---|---|
| Manifest | [`bucket/vcpkg.json`](../../bucket/vcpkg.json) |
| Upstream | [microsoft/vcpkg](https://github.com/microsoft/vcpkg) ([vcpkg.io](https://vcpkg.io), MIT) |
| Install | `scoop install gesu/vcpkg` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=vcpkg) (`unigetui://package?manager=scoop&source=gesu&id=vcpkg`) |

Microsoft's C and C++ library manager: it builds libraries from source (ports) for a target triplet (`x64-windows`, `x64-windows-static`, `arm64-windows` and others) and makes them available to Visual Studio, MSBuild and CMake. UniGetUI's **vcpkg** source uses it.

Downloads the source archive of the registry's monthly tag (`microsoft/vcpkg`, `<yyyy.mm.dd>.zip`) and runs `bootstrap-vcpkg.bat -disableMetrics`, which downloads the matching `vcpkg.exe` from the [vcpkg-tool](https://github.com/microsoft/vcpkg-tool) release; so installing needs internet access, and metrics are off. GitHub does not promise a stable hash for archives it generates on the fly: if a download ever fails the hash check, Excavator's next run fixes the manifest. No autoupdate hash: GitHub publishes none for these archives.

## Git

The ports and their version database are in the registry's Git history, and manifest mode (`vcpkg.json` with `builtin-baseline`, version constraints) needs it. With Git on the `PATH`, `pre_install` turns the folder into a checkout of the tag, with the history in `persist\.git`, so it is fetched once and then only updated. Without Git a warning is printed and classic mode (`vcpkg install <port>`) still works. Install Git (`scoop install git`) and reinstall vcpkg to get manifest mode.

## Commands and shortcuts

- `vcpkg`. *Scoop Apps* gets a **vcpkg** shortcut to `vcpkg.cmd`, a micro-launcher written at install time that shows the version and common commands.

`VCPKG_ROOT` is set to the `current` folder for your account. `post_install` runs `vcpkg integrate install`, which makes MSBuild projects of your account find vcpkg automatically; `scoop uninstall vcpkg` runs `vcpkg integrate remove`.

## Settings and data

`installed`, `packages`, `buildtrees` and `downloads` (classic-mode libraries, build trees and source downloads) are in `persist` and survive updates. Binary caches are in `%LOCALAPPDATA%\vcpkg\archives`, outside Scoop.

## Conflicts

Scoop's Main bucket has [`vcpkg`](https://github.com/ScoopInstaller/Main/blob/master/bucket/vcpkg.json), with the same layout; Scoop treats it and `gesu/vcpkg` as the same app. Visual Studio 2022 and later ship their own vcpkg, which the *Developer* consoles put first on the `PATH` with their own `VCPKG_ROOT`; in other consoles this one answers. On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) checks for other `vcpkg` shims and copies on the `PATH`.

[All packages](../../README.md#packages)
