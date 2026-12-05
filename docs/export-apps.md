# Listing installed programs

Two scripts in [`bin/`](../bin/README.md) write every installed program of a Windows machine into one CSV file on its desktop: a list to plan which programs to move to Scoop and this bucket (see [Moving from a standalone install](migrating.md)), or to compare two machines. They only read; nothing is changed, and nothing is sent anywhere.

| Script | Windows | Lists |
|---|---|---|
| [`Export-InstalledApps.ps1`](../bin/Export-InstalledApps.ps1) | 10, 11, Server 2016 and later; 7, 8.1 and Server 2008 R2 to 2012 R2 with WMF 5.1 | Desktop programs (machine-wide 64- and 32-bit, and the current user's), Microsoft Store apps, and Scoop, Chocolatey and winget packages |
| [`Export-InstalledApps-Legacy.cmd`](../bin/Export-InstalledApps-Legacy.cmd) with [`.vbs`](../bin/Export-InstalledApps-Legacy.vbs) | XP, Vista, 7, 8, 8.1, 10, 11 and their Server versions | Desktop programs (machine-wide 64- and 32-bit, and the current user's) |

Both read the same registry keys as *Add or Remove Programs* and Bulk Crap Uninstaller (`SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall`, in both registry views on 64-bit Windows, and in `HKCU`), and leave out what that list hides: system components, updates and entries without a name. `-IncludeHidden` (PowerShell) or `/all` (legacy) lists those too.

## Running them on someone else's computer

Download the files from GitHub (*Raw*, then save) onto that computer, or put them on a USB stick:

- Windows 10, 11, Server 2016 and later: [`Export-InstalledApps.ps1`](https://raw.githubusercontent.com/Gesugao-san/scoop-bucket/main/bin/Export-InstalledApps.ps1). Open *Windows PowerShell* (not PowerShell 7: the Appx module that lists Store apps fails there on some systems) in the folder with the file and run:

  ```powershell
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Export-InstalledApps.ps1
  ```

- Any Windows from XP on: [`Export-InstalledApps-Legacy.cmd`](https://raw.githubusercontent.com/Gesugao-san/scoop-bucket/main/bin/Export-InstalledApps-Legacy.cmd) and [`Export-InstalledApps-Legacy.vbs`](https://raw.githubusercontent.com/Gesugao-san/scoop-bucket/main/bin/Export-InstalledApps-Legacy.vbs) into the same folder; double-click the `.cmd`. On 64-bit Windows it starts the 64-bit `cscript`, so both registry views are read.

Run them as the user whose programs you want: per-user programs and Store apps are those of the account that runs the script. No elevated shell is needed. Windows 11 may come without VBScript in later releases (Microsoft is phasing it out); use the PowerShell script there.

## The file

`Installed-Apps-<computer>-<date>.csv` on the desktop, separator `;`, UTF-8 with BOM, so Excel splits the columns and shows Cyrillic names. Columns:

| Column | Holds |
|---|---|
| `Source` | `OS` for the first row, which describes Windows itself; then `Registry`, `Store`, `Scoop`, `Chocolatey` or `winget` |
| `Name`, `Version`, `Publisher`, `InstallDate` | As the uninstall entry or the package manager gives them (`InstallDate` as `yyyymmdd` where the installer wrote one) |
| `Scope` | `Machine` (all users) or `User` |
| `Arch` | `64-bit` or `32-bit` for desktop programs (the registry view they were found in), the package's architecture for Store apps and Scoop |
| `InstallLocation`, `UninstallString` | Where the program says it lives, and how it is removed |
| `Id` | The uninstall key name (a product code for MSI), the package family name, or the package ID |
| `Hidden` | `True` for hidden entries listed with `-IncludeHidden` or `/all` |

The `OS` row holds the edition (`Name`, such as *Microsoft Windows 11 Pro* or *Microsoft® Windows Vista™ Home Premium*), the version with build (`Version`; the PowerShell script adds the update revision, as in `10.0.26100.4652`), the architecture, the install date, the Windows folder, and in `Id` the edition ID, the release (`24H2`) or service pack (`Service Pack 2`) and the language code. Both scripts also print it.

A program installed by Chocolatey or winget shows up twice: as its package and as the uninstall entry its installer wrote. Scoop packages have no uninstall entry.

## Scoop on old Windows

Scoop itself needs Windows 7 SP1 or later with PowerShell 5.1 and .NET Framework 4.5; it does not run on XP or Vista. A list from such a machine is still useful to choose portable programs for it, but the bucket's packages cannot be installed there.

[Back to the docs](README.md)
