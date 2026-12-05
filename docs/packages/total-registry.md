# Total-Registry

| | |
|---|---|
| Manifest | [`bucket/Total-Registry.json`](../../bucket/Total-Registry.json) |
| Upstream | [zodiacon/TotalRegistry](https://github.com/zodiacon/TotalRegistry) (Pavel Yosifovich, MIT) |
| Install | `scoop install gesu/Total-Registry` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Total-Registry) (`unigetui://package?manager=scoop&source=gesu&id=Total-Registry`) |

Total Registry is a registry editor meant to replace Regedit. It can browse the real registry (`\REGISTRY`, with hives Regedit does not show) as well as the standard view, search everything at once (*Find All*, Ctrl+Shift+F), undo and redo, copy and paste keys and values, edit binary values in a hex editor, and show each key's last write time and the open handles to it. It also connects to a remote registry. It was called Registry Explorer (`RegExp`) until v0.95: the old repository `zodiacon/RegExp` redirects here, and the exe is still built from the `RegExp` project. The command is `TotalReg`. Upstream ships a single unsigned x64 `TotalReg.exe`, with no ARM64 or x86 build.

Total Registry starts without admin rights. *File > Run as Administrator* restarts it elevated, and that is needed to write to HKLM and for most of the real registry. The source tree has a kernel driver (`KRegExp`), but the release does not contain it and loading it is commented out, so nothing is installed into the system.

## Settings

`TotalReg.exe` reads its settings from `TotalReg.ini` next to the exe if that file exists, and otherwise from `HKCU\Software\ScorpioSoftware\TotalRegistry`. The settings cover the window, font, bookmarks, *Find All* options, *Locations* and *Replace RegEdit.exe*. The manifest persists `TotalReg.ini`, so the settings stay in `%USERPROFILE%\scoop\persist\Total-Registry` and survive updates.

The file cannot start empty. Upstream reads every missing number as 0, which would hide the toolbar, the address bar and the status bar and leave *Find All* with nothing to search in. On the first install, `pre_install` therefore writes upstream's defaults for those settings (`ViewAddressBar`, `ViewToolBar`, `ViewStatusBar`, and `Find=147`: keys, values, standard registry, selected key). The file is written as UTF-16 with a BOM, so that Windows keeps writing it as Unicode, which matters for key names with non-ASCII characters in `LastKey` and the bookmarks. Total Registry saves through Windows' profile API (`WritePrivateProfileString`), which should rewrite the file in place and so keep Scoop's hardlink. This is not yet confirmed on Windows: if settings stop surviving an update, check this first.

Settings of a copy used without Scoop stay in the registry and are not read. To carry them over, export `HKCU\Software\ScorpioSoftware\TotalRegistry` and copy the values into `TotalReg.ini` by hand, or delete the persisted `TotalReg.ini`: Total Registry then goes back to the registry until the next `scoop update`, which writes the file again.

## Replace RegEdit.exe

*Options > Replace RegEdit.exe* (elevated only) sets `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\regedit.exe` → `Debugger` to the path `TotalReg.exe` was started from. After that, every start of `regedit` opens Total Registry. From the *Scoop Apps* shortcut or the `TotalReg` command that path is `current`, which stays valid across updates. On `scoop uninstall`, the uninstaller ([`Remove-AppHooks.ps1`](../../scripts/common/Remove-AppHooks.ps1)) removes the entry if it points into this package's folder, because otherwise `regedit` would not start at all. Removing it needs admin rights: from a normal shell, `scoop uninstall` only warns and prints the command:

```cmd
reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\regedit.exe" /v Debugger /f
```

## Updates

`checkver` reads the latest GitHub release. Upstream's tags are inconsistent (`v0,6`, `v0.97.1` before `v0.9.7.2`), so a sort by tag would pick `v0.97.1`; the *Latest* release is `v0.9.8` of January 2025. The `master` branch has moved on since then (snapshot comparison and a registry monitor, October 2026) without a new release, so this package lags behind `master` until upstream publishes one. Upstream publishes no hashes, so Excavator computes them from the download. [Extras](https://github.com/ScoopInstaller/Extras) has it too, as [`total-registry`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/total-registry.json), without persisted settings (see [Compared with other buckets](../compared.md)). Scoop ignores case, so the two are the same app: `scoop uninstall total-registry` first, then `scoop install gesu/Total-Registry`.

Icon for UniGetUI: [`total-registry-alt.png`](../../icons/total-registry-alt.png), see [icons](../icons.md).

[All packages](../../README.md#packages)
