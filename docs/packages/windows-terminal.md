# Windows-Terminal

| | |
|---|---|
| Manifest | [`bucket/Windows-Terminal.json`](../../bucket/Windows-Terminal.json) |
| Upstream | [microsoft/terminal](https://github.com/microsoft/terminal) (MIT) |
| Install | `scoop install gesu/Windows-Terminal` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Windows-Terminal) (`unigetui://package?manager=scoop&source=gesu&id=Windows-Terminal`) |

Windows Terminal: Microsoft's terminal for PowerShell, cmd, WSL, SSH and anything else with a console, with tabs, split panes, profiles, themes, a GPU text renderer and the Cascadia fonts. Commands `wt` and `WindowsTerminal`; *Scoop Apps* gets **Windows Terminal**.

Downloads the portable zip of the stable release from GitHub (x64, x86, ARM64); autoupdate reads the SHA-256 from the release page (GitHub's digests of the assets), as Scoop's Extras bucket does. Releases whose tags belong to the preview line (1.26 at the time of writing) are not marked *Latest* and are skipped. Needs Windows 10 version 2004 (build 19041) or later, and the Visual C++ 2015-2026 runtime, which the Store version brings along but the zip does not: [`VCRedist-14`](vcredist-14.md) (suggested).

## Settings and data

An empty `.portable` file next to the exe turns on portable mode: Windows Terminal then keeps `settings.json`, `state.json` and its other settings in the `settings` folder next to it, which is persisted in `%USERPROFILE%\scoop\persist\Windows-Terminal\settings`. The Windows Terminal that comes with Windows 11 or the Store keeps its settings in `%LOCALAPPDATA%\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState`; to take them along, copy `settings.json` from there into the persist folder while both are closed. `scoop update` stops while Windows Terminal from this package runs.

Setting this copy as Windows' *default terminal application* needs the Store/system version; the portable one cannot register for that.

## Explorer menu

`pre_install` writes `install-context.reg` and `uninstall-context.reg` into the app folder: *Open in Windows Terminal* on folders and folder backgrounds, pointing at the `current` folder (HKCU; HKLM for a global install). Import the first once:

```cmd
reg import "%USERPROFILE%\scoop\apps\Windows-Terminal\current\install-context.reg"
```

In PowerShell:

```powershell
reg import "$env:USERPROFILE\scoop\apps\Windows-Terminal\current\install-context.reg"
```

`scoop uninstall Windows-Terminal` imports `uninstall-context.reg`.

## Conflicts

A fresh install stops while another Scoop app owns `wt` or `WindowsTerminal` (such as `extras/windows-terminal`), and warns about copies on the PATH installed without Scoop. On Windows 11 that warning names Windows' own `wt.exe` alias (`%LOCALAPPDATA%\Microsoft\WindowsApps`): both work, and whichever comes first on the PATH answers `wt`.

[All packages](../../README.md#packages)
