# NetFx-3.5

| | |
|---|---|
| Manifest | [`bucket/NetFx-3.5.json`](../../bucket/NetFx-3.5.json) |
| Upstream | [Microsoft](https://learn.microsoft.com/dotnet/framework/install/dotnet-35-windows) (proprietary) |
| Install | `scoop install -g gesu/NetFx-3.5           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=NetFx-3.5) (`unigetui://package?manager=scoop&source=gesu&id=NetFx-3.5`) |

.NET Framework 3.5 SP1, which includes 2.0 and 3.0, for programs built for those versions. Microsoft also points 1.1 programs to it, since 1.1 itself cannot be installed on Windows 8 and later ([research](../research/netfx-1.1.md)). Unlike 4.x ([`NetFx-4`](netfx-4.md)), 3.5 is not a download but an optional Windows feature, `NetFx3`, off by default. [`NetFx-3`](netfx-3.md) is an alias of this package, named like `NetFx-4`.

The installer script reads `Install` under `HKLM\SOFTWARE\Microsoft\NET Framework Setup\NDP\v3.5`, which the feature sets to 1 when it is on (`Get-WindowsOptionalFeature` fails in PowerShell 7 on some systems with *Class not registered*). If it is on, Scoop installs nothing and only records the package; otherwise it runs `dism /Online /Enable-Feature /FeatureName:NetFx3 /All /NoRestart /Quiet`, which fetches the files from Windows Update (about 100 MB, a few minutes). Without internet, or where WSUS or a group policy blocks it, DISM fails with 0x800F0906 or 0x800F081F: turn it on in *Turn Windows features on or off*, or run DISM with `/Source` pointing to the `sources\sxs` folder of matching Windows media. Exit code 3010 asks for a restart; DISM's log is `%WINDIR%\Logs\DISM\dism.log`.

**Global install only** (`scoop install -g`, elevated shell). Scoop installs nothing without a download, so the package downloads the bucket's `LICENSE`, pinned to a commit. `scoop uninstall` leaves the feature on, because other programs use it; turn it off in *Turn Windows features on or off*. No `checkver`: 3.5 SP1 is final and Windows Update services it.

[All packages](../../README.md#packages)
