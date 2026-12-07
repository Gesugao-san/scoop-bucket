# Win11-Toggle-Rounded-Corners

| | |
|---|---|
| Manifest | [`bucket/Win11-Toggle-Rounded-Corners.json`](../../bucket/Win11-Toggle-Rounded-Corners.json) |
| Upstream | [rich-ayr/win11-toggle-rounded-corners](https://github.com/rich-ayr/win11-toggle-rounded-corners) (MIT) |
| Install | `scoop install gesu/Win11-Toggle-Rounded-Corners   # one UAC prompt for the logon task` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Win11-Toggle-Rounded-Corners` |

Disables rounded window corners on Windows 11 (x64 only) by patching `dwm.exe` in memory; `--small` keeps a small rounding, `--enable` restores the default, no argument toggles. The exe asks for administrator rights itself. Next to the exe, install writes three mode launchers: `Square-Corners.cmd` (`--disable`), `Small-Corners.cmd` (`--small`) and `Round-Corners.cmd` (`--enable`), for a double click in `%USERPROFILE%\scoop\apps\Win11-Toggle-Rounded-Corners\current`. Some antivirus and EDR products block access to `dwm.exe`.

The package installs upstream's portable exe. Since the patch is lost whenever `dwm.exe` restarts (logoff, reboot, crash), install does what the upstream installer's "Just me" option does: it registers the scheduled task `gesu Win11-Toggle-Rounded-Corners`, which runs the exe with `--disable` at every logon of the installing user with highest privileges, and runs it once right away. The task points to the package's `current` folder, so updates keep it working. Registering it needs administrator rights, so [`Set-LogonTask.ps1`](../../scripts/win11-toggle-rounded-corners/Set-LogonTask.ps1) starts itself elevated when the shell is not (one UAC prompt); if the prompt is declined, install only warns, and `Autostart-Square.cmd` tries again. Only a fresh install creates the task; updates leave it as it is. Three more launchers next to the exe change the task with one UAC prompt each, through a copy of `Set-LogonTask.ps1` kept there: `Autostart-Square.cmd` (`--disable` at logon), `Autostart-Small.cmd` (`--small` at logon) and `Autostart-Off.cmd` (removes the task; corners stay as they are until the next logon). A reinstall (`scoop uninstall` and `scoop install`) sets it back to `--disable`.

`scoop uninstall Win11-Toggle-Rounded-Corners` removes the task and runs `--enable`, so rounded corners come back at once (one UAC prompt). The program keeps no settings, so there is nothing in `persist`.

A fresh install stops if the upstream installer's copy is present (its Uninstall key `{5B8824C9-B4BE-4B1C-AA9F-BA8362C44B96}_is1`, or its task `Run win11-toggle-rounded-corners as admin on logon`): its own task would keep patching, and uninstalling it from Settings would not touch this package's task. Uninstall it first (Settings > Apps, or [Bulk-Crap-Uninstaller](bulk-crap-uninstaller.md), see [Moving from a standalone install](../migrating.md)). `$env:GESU_ALLOW_EXISTING = '1'` lets both copies exist side by side; it does not take the old one over.

Not in Main or Extras (checked on 7 Dec 2026).

[All packages](../../README.md#packages)
