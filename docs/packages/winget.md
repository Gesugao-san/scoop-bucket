# WinGet

| | |
|---|---|
| Manifest | [`bucket/WinGet.json`](../../bucket/WinGet.json) |
| Upstream | [microsoft/winget-cli](https://github.com/microsoft/winget-cli) ([learn.microsoft.com](https://learn.microsoft.com/windows/package-manager/), MIT) |
| Install | `scoop install gesu/WinGet` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=WinGet) (`unigetui://package?manager=scoop&source=gesu&id=WinGet`) |

WinGet, the Windows Package Manager CLI (`winget`). It comes with **App Installer**, a Microsoft Store package that Windows 10 (1809 and later) and 11 normally already have and the Store keeps updated. This package is for Windows without it or with an old one (LTSC, Server, a fresh install offline), and to have it in Scoop's list. UniGetUI's **WinGet** source uses it.

Downloads from the GitHub release the App Installer bundle (`Microsoft.DesktopAppInstaller_8wekyb3d8bbwe.msixbundle`) and its dependencies (`DesktopAppInstaller_Dependencies.zip`: VCLibs and the Windows App Runtime for x64, x86 and ARM64). Autoupdate takes the hashes from the `.txt` file next to each, which upstream publishes.

## How it installs

App Installer is an MSIX package, so it is installed the way Microsoft documents for offline machines: `Add-AppxPackage` with the dependencies for this CPU. That runs in Windows PowerShell, since the Appx module fails in PowerShell 7 on some systems.

- For your account only (MSIX packages are registered per user): install without `-g`. No admin rights needed.
- If App Installer of this version or newer is installed (it reports `1.29.380.0` for winget 1.29.380), nothing is installed and Scoop only records the package. This is the usual case: the Store updates it on its own.
- `scoop uninstall WinGet` leaves App Installer installed: Windows uses it to open `.msix` and `.appinstaller` files.
- The downloaded files are deleted after install; Scoop's cache keeps a copy.

*Scoop Apps* gets a **WinGet** shortcut to `WinGet.cmd`, a micro-launcher that shows the version and common commands. `winget` itself is an App execution alias in `%LOCALAPPDATA%\Microsoft\WindowsApps`, not a Scoop shim.

## Conflicts

Scoop's Main bucket has [`winget`](https://github.com/ScoopInstaller/Main/blob/master/bucket/winget.json), which unpacks `winget.exe` from the bundle into the Scoop folder and puts it on the `PATH` without registering App Installer; Scoop treats it and `gesu/WinGet` as the same app. Such an unpacked copy runs without package identity, so some features (the `msstore` source, configuration, COM API for other programs) may not work.

[All packages](../../README.md#packages)
