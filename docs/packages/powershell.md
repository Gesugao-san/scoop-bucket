# PowerShell

| | |
|---|---|
| Manifest | [`bucket/PowerShell.json`](../../bucket/PowerShell.json) |
| Upstream | [PowerShell/PowerShell](https://github.com/PowerShell/PowerShell) (Microsoft, MIT) |
| Install | `scoop install gesu/PowerShell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=PowerShell) (`unigetui://package?manager=scoop&source=gesu&id=PowerShell`) |

[PowerShell](https://learn.microsoft.com/powershell/) 7, the cross-platform shell and scripting language built on .NET (it carries its own .NET runtime). It installs side by side with Windows PowerShell 5.1 (`powershell.exe`), which is part of Windows and stays. UniGetUI's **PowerShell 7.x** source uses it for modules from the PowerShell Gallery.

Downloads the official zips from the GitHub release (`PowerShell-<version>-win-x64.zip`, `-win-x86.zip`, `-win-arm64.zip`). Autoupdate takes the hashes from the release's `hashes.sha256`. Same files and hashes as Scoop's Main bucket ([`pwsh`](https://github.com/ScoopInstaller/Main/blob/master/bucket/pwsh.json), 7.7.0 as of December 2026).

## Commands and shortcuts

- `pwsh`: the shell.

*Scoop Apps* gets **PowerShell 7**, which starts `pwsh` in your profile folder (`-WorkingDirectory ~`). Windows Terminal gets a **PowerShell 7 (Scoop)** profile: `pre_install` writes a [settings fragment](https://learn.microsoft.com/windows/terminal/json-fragment-extensions) (`%LOCALAPPDATA%\Microsoft\Windows Terminal\Fragments\Scoop PowerShell\pwsh.json`, under `%ProgramData%` for a global install) that starts `current\pwsh.exe`, and `scoop uninstall` removes it. Terminal's own detection looks for Scoop's pwsh only as `%USERPROFILE%\scoop\shims\pwsh.exe` and in practice often shows no profile for it (or keeps an old *PowerShell 7* profile as *Profile no longer detected*, which can be deleted). Restart Windows Terminal after installing.

## Updates

Scoop can itself run in `pwsh`, and Windows keeps a running `pwsh.exe` and its DLLs locked, so `pre_install` stops an update while any `pwsh` from this package runs, the one running Scoop included. Close those windows and update from Windows PowerShell or cmd:

```cmd
powershell.exe -NoProfile -Command "scoop update PowerShell"
```

`pwsh` itself also tells you about new versions at start; ignore that, or set `POWERSHELL_UPDATECHECK=Off`.

## Settings and data

Your profile (`$PROFILE`, `Documents\PowerShell\Microsoft.PowerShell_profile.ps1`), modules from `Install-PSResource` (`Documents\PowerShell\Modules`) and the history (`%APPDATA%\Microsoft\Windows\PowerShell\PSReadLine`) are outside the Scoop folder: they survive updates and `scoop uninstall --purge`. The all-users profiles next to `pwsh.exe` (`profile.ps1`, `Microsoft.PowerShell_profile.ps1`, that is `$PROFILE.AllUsersAllHosts` and `.AllUsersCurrentHost`) are in `persist`; `pre_install` creates them empty on first install, because Scoop would otherwise create folders of those names.

## Conflicts

Scoop's Main bucket has [`pwsh`](https://github.com/ScoopInstaller/Main/blob/master/bucket/pwsh.json), under another name. On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) stops while `main/pwsh` (or another Scoop app) owns the `pwsh` shim, and warns about a copy outside Scoop on the `PATH`: the MSI or winget install in `%ProgramFiles%\PowerShell\7` is on the system `PATH`, which comes before Scoop's shims, so that copy answers `pwsh`; the Microsoft Store copy is an App execution alias in `%LOCALAPPDATA%\Microsoft\WindowsApps`. Main's package also offers Explorer context-menu entries (*Open here with PowerShell 7*) as `.reg` files; this one does not.

[All packages](../../README.md#packages)
