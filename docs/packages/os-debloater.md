# OS-Debloater

| | |
|---|---|
| Manifest | [`bucket/OS-Debloater.json`](../../bucket/OS-Debloater.json) |
| Upstream | This bucket: [`scripts/os-debloater/`](../../scripts/os-debloater) |
| Install | `scoop install gesu/OS-Debloater` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=OS-Debloater) (`unigetui://package?manager=scoop&source=gesu&id=OS-Debloater`) |

Removes optional Windows system apps that nothing else depends on: Xbox Game UI, Take a Test, Windows Barcode Preview, Eye Control, Narrator QuickStart, Microsoft Family Safety and Assigned Access Lock app. They live in `%SystemRoot%\SystemApps`, and Windows refuses to uninstall them with `0x80073CFA` ("This app is part of Windows and cannot be uninstalled on a per-user basis"); [Bulk-Crap-Uninstaller](bulk-crap-uninstaller.md) gets the same refusal, shown as `0x80131620`.

The `os-debloater` command ([`Remove-OptionalSystemApps.ps1`](../../scripts/os-debloater/Remove-OptionalSystemApps.ps1), downloaded from a pinned commit) creates an `EndOfLife` key for every user profile and for SYSTEM and a `Deprovisioned` key, so new profiles do not get the app back, then removes the package: for all users at once, or, when Windows refuses that with `0x80070032` (as on 10.0.26100.9974), for each user that has it. SYSTEM keeps its staged copy. Windows deletes a user's `EndOfLife` key after the removal; the script deletes the rest, since a leftover key blocks installing that version again.

It also removes known unwanted desktop programs that come bundled with other installers. Now on the list: *Music* 1.0.0.0 by *MusicPlug* (OcySoftware), whose `HardwareMonitor` helper ships the [WinRing0](https://enwp.org/WinRing0) driver renamed to `OpenHardwareMonitorServer.sys`, a known vulnerable kernel driver. The script checks the uninstall key and its Publisher, stops the processes, stops and deletes services and drivers whose image is in the program folder, runs the silent uninstaller, then removes scheduled tasks and `Run` entries pointing into the folder, the folder and the key. `-Undo` can not bring these back.

| Command | Does |
|---|---|
| `os-debloater -WhatIf` | Dry run |
| `os-debloater` | Asks before each package |
| `os-debloater -Confirm:$false` | Asks nothing |
| `os-debloater -Only Microsoft.ECApp` | Only the named packages |
| `os-debloater -Only MusicPlug` | Only the MusicPlug program |
| `os-debloater -Undo` | Removes the `Deprovisioned` keys and registers the packages again from `SystemApps` |

Needs an elevated prompt; the *OS Debloater* shortcut in Scoop Apps ([`Remove-OptionalSystemApps.cmd`](../../scripts/os-debloater/Remove-OptionalSystemApps.cmd)) asks for admin rights itself. Not supported by Microsoft; a cumulative update can bring the packages back. `scoop uninstall OS-Debloater` restores nothing: run `os-debloater -Undo` first.

[All packages](../../README.md#packages)
