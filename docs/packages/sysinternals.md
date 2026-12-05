# Sysinternals

| | |
|---|---|
| Manifest | [`bucket/Sysinternals.json`](../../bucket/Sysinternals.json) |
| Upstream | [Sysinternals Suite](https://learn.microsoft.com/sysinternals/downloads/sysinternals-suite) (Microsoft, [freeware](https://learn.microsoft.com/sysinternals/license-terms)) |
| Install | `scoop install gesu/Sysinternals` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Sysinternals) (`unigetui://package?manager=scoop&source=gesu&id=Sysinternals`) |

The whole Sysinternals Suite in one package: Process Explorer, Process Monitor, Autoruns, the PsTools, TCPView, Sysmon, ZoomIt, RDCMan and about 70 other tools. x64 machines get `SysinternalsSuite.zip` (375 MB: x64 and x86 builds of every tool), ARM64 machines get `SysinternalsSuite-ARM64.zip` (79 MB: ARM64 builds only). Every exe in both zips carries a valid Microsoft signature (checked on 2026-11-30, see [`sysinternals-info.txt`](../../scripts/sysinternals/sysinternals-info.txt)). The suite is free but not open source.

## Commands and shortcuts

Every tool is on the `PATH` under its plain name (`procexp`, `psexec`, `handle`) and under its file name too (`procexp64`, `PsExec64`; `procexp64a` on ARM64), so scripts that call either work. On x64, tools that only exist as x86 builds keep their names (`regjump`, `efsdump`, `ldmdump`, `ctrl2cap`, `AccessEnum`, `ShellRunas`, `portmon`).

`du`, `strings`, `sync` and `whois` are the exception: they are on the `PATH` only as `du64`, `strings64`, `sync64` and `whois64` (`du64a`, … on ARM64), because GNU coreutils, binutils and whois clients from other packages use the plain names.

GUI tools have shortcuts in *Scoop Apps > Sysinternals*. The shortcuts pass `/accepteula`, so the license prompt does not appear, except for Autoruns (which does not take it, as in Scoop's Extras), RDCMan (no Sysinternals license prompt) and CPU Stress (not known to take it). ShellRunas has no shortcut, since it does nothing without arguments. *Sysinternals console tools* opens a micro-launcher that lists the console tools on the `PATH` with a line on each, then waits for a key. Console tools ask to accept the license on their first run; add `-accepteula` to accept it up front.

The launcher is `Sysinternals-x64.cmd` or `Sysinternals-arm64.cmd` from [`scripts/sysinternals/`](../../scripts/sysinternals), copied into the app folder as `Sysinternals.cmd` by `post_install`. The bucket has to be installed as `gesu` for that (`scoop install gesu/Sysinternals`); installed from a file or URL, the package warns and the launcher shortcut does not open.

ARM64 has no build of AccessEnum, BGInfo, CacheSet, CPU Stress, Desktops, DiskMon, Portmon, RDCMan, ShareEnum, ShellRunas, ctrl2cap, efsdump, ldmdump, livekd, ListDLLs, ntfsinfo, PsLoggedon, PsShutdown, RegJump, Testlimit and VolumeID, so those are missing there.

## Settings and uninstalling

The tools keep their settings, and the record of each accepted license, in `HKCU\Software\Sysinternals`, outside Scoop: they survive updates and also `scoop uninstall`. Nothing needs `persist`.

Some tools change the system outside their folder. On `scoop uninstall` (not on updates, since entries that point at `current` stay valid), the uninstaller cleans up what would point at deleted files, through the shared [`Remove-AppHooks.ps1`](../../scripts/common/Remove-AppHooks.ps1):

- Process Explorer's *Options > Replace Task Manager* sets `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\taskmgr.exe` → `Debugger`. If it points into this package, the uninstaller removes it, since otherwise Task Manager would not start at all. This needs an elevated shell; from a normal one the uninstaller warns and prints the `reg delete` command.
- Autostart entries in `HKCU` and `HKLM` `...\CurrentVersion\Run` (ZoomIt's and Desktops' *Run at logon*, BGInfo when set up that way) that point into this package are removed; those in `HKLM` need an elevated shell, as above.

Drivers and services that tools install are not touched: Sysmon (`sysmon -i`) copies itself into `%SystemRoot%` and runs from there (remove it with `sysmon -u`), and Process Monitor's driver lives in `%SystemRoot%\System32\drivers`.

## Conflicts

Scoop's Extras has the same suite as `sysinternals`. Scoop app names are case-insensitive, so Scoop itself refuses to install one while the other is installed: run `scoop uninstall sysinternals` first. Compared with it, this package adds ARM64, the tools Extras' lists miss (CoreinfoEx, CPU Stress, DebugView CLI, ctrl2cap), x64 builds where Extras links x86 ones (AD Explorer, Autologon, DebugView and others), the launcher, the conflict-free `PATH` names and the cleanup on uninstall.

## Updates

The suite has no version number, and the download URLs never change. The version is the date the x64 zip was last changed (its `Last-Modified` header, UTC), which `checkver` reads with a `HEAD` request. Scoop's Extras reads the `ms.date` of the suite's documentation page instead, which can change without a new zip. Excavator then hashes both zips again. Between Microsoft's upload and Excavator's next run, the URLs serve a zip that no longer matches the manifest's hash, and installs fail with a hash error. `Sysinternals` is therefore listed in `keepInExcavator` in [`update-tiers.json`](../../update-tiers.json), so it is checked every 4 hours however long it goes without an update.

When Microsoft adds, renames or drops a tool, the lists in the manifest do not follow by themselves. Run [`Get-SysinternalsInfo.ps1`](../../scripts/sysinternals/Get-SysinternalsInfo.ps1) on Windows, save its report as `scripts/sysinternals/sysinternals-info.txt` and run [`make_lists.py`](../../scripts/sysinternals/make_lists.py): it rebuilds `bin`, `shortcuts` and both launchers, and stops if a new GUI tool needs a shortcut name.

The suite has no mirror that serves the zips (`live.sysinternals.com` serves the tools one by one).

Icon for UniGetUI: already in its database as `sysinternals`, see [icons](../icons.md).

[All packages](../../README.md#packages)
