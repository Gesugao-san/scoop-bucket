# TinyWall

| | |
|---|---|
| Manifest | [`bucket/TinyWall.json`](../../bucket/TinyWall.json) |
| Upstream | [tinywall.pados.hu](https://tinywall.pados.hu/) ([pylorak/TinyWall](https://github.com/pylorak/TinyWall), Károly Pados, GPL-3.0) |
| Install | `scoop install -g gesu/TinyWall` (elevated shell) |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=TinyWall) (`unigetui://package?manager=scoop&source=gesu&id=TinyWall`) |

TinyWall is a small firewall that blocks every program you have not allowed. It filters through the Windows Filtering Platform (WFP) from its own service, without a kernel driver, and has no pop-ups: exceptions are added from the tray icon (by window, process or service, also for a limited time), and modes switch between *Normal*, *Block all*, *Allow outgoing* and *Disable*. It also has a hosts-file blocklist, a connection list, and a password lock for its settings.

## Unpacked, run as a service

The package unpacks upstream's MSI instead of running it. That MSI only copies the files, puts the application database and the blocklist into `%ProgramData%\TinyWall`, and runs `TinyWall.exe /install` (and `/uninstall` on removal), so the manifest does the same:

- `post_install` copies `profiles.json` (the database that knows Windows' own services and common programs) and `hosts.custom` from the package into `%ProgramData%\TinyWall`, replacing them as upstream's installer does on every upgrade, then runs `TinyWall.exe /install`. That registers the service `TinyWall` (as SYSTEM, start *Automatic*, restart on failure) pointing to `%ProgramData%\scoop\apps\TinyWall\current\TinyWall.exe`, so it survives updates, and the scheduled task *TinyWall Controller*, which starts the tray icon at logon.
- On a first install it also starts the tray icon with `/autowhitelist`, as upstream's installer does: TinyWall offers exceptions for the programs it finds. Until a program has an exception, its connections are blocked.
- **Global install only** (`-g`, elevated shell): the service runs as SYSTEM, so its files must not be replaceable by a non-admin program. `post_install` restricts the app folder to Administrators and SYSTEM (`icacls`, by SID), as for [`NetTime`](nettime.md); new version folders inherit that.
- The *TinyWall* shortcut in *Scoop Apps* starts the tray icon. Upstream's *Dev Helper* and FAQ shortcuts are not made; the FAQ is in `doc\faq.html` in the app folder and on [the website](https://tinywall.pados.hu/faq.php).

## Updates

Before `scoop update -g TinyWall`, stop TinyWall from an elevated shell: Scoop refuses to update a program whose processes run from its folder, and checks that before any manifest script runs ([#2952](https://github.com/ScoopInstaller/Scoop/issues/2952)).

```powershell
Stop-Service TinyWall; Stop-Process -Name TinyWall -Force
scoop update -g TinyWall
```

The new version's `post_install` starts the service again; the tray icon comes back at the next logon, or start it from *Scoop Apps*.

TinyWall checks for updates itself (setting *Automatically check for updates*) and offers to download and run the new MSI. Decline: that installer adds a second copy in `%ProgramFiles%\TinyWall` and points the service at it. Its checks for new versions of the application database and the hosts blocklist are separate and do no harm.

`checkver` reads the version on the [download page](https://tinywall.pados.hu/download.php). The MSI files have no version in their names (`files/TinyWall_x86.msi`, `files/TinyWall_arm64.msi`), so between a release and Excavator's next run a fresh install fails its hash check; wait a few hours or update the bucket. The hashes come from TinyWall's own update descriptor (`updates/UpdVer7/update.json`, `DownloadHash` per component), and for 3.6.1 they match the downloaded files. The MSIs and `TinyWall.exe` carry an Authenticode signature of *Open Source Developer Károly Dávid Pados* (Certum); the chain was not verified where the manifest was written.

## Builds

Upstream ships an `x86` MSI (for 32- and 64-bit Windows) and an `arm64` MSI. TinyWall needs Windows 10 21H2 (build 19044) or newer and .NET Framework 4.8; the MSI checks both, the unpacked package does not. The GitHub repository has only source code and tags (`rel-3.6.1`); the builds are only on the website, so no mirror is listed.

## Settings and uninstall

Settings and exceptions (`config`), the password (`pwd`), logs and the downloaded database live in `%ProgramData%\TinyWall`, outside Scoop's folders, so they survive updates and uninstalls; delete that folder by hand to reset TinyWall.

`scoop uninstall -g TinyWall` runs `TinyWall.exe /uninstall` in `pre_uninstall`: it asks *did you initiate the uninstall* (and the password, if the lock is set), stops the service and the tray icon, removes TinyWall's WFP filters, the logon task and the service, and puts back the original hosts file. If you answer *No* or cancel the password, the uninstall stops and nothing is removed.

## Other copies

A fresh install stops when TinyWall is installed with upstream's MSI (its entry in *Settings > Apps*) or the service `TinyWall` points somewhere else: both copies would share one service. There is no override. Uninstall that copy first; its settings in `%ProgramData%\TinyWall` stay (the MSI removes only the database and the blocklist, which this package puts back), and this copy uses them ([Moving from a standalone install](../migrating.md)).

A fresh install warns (it does not stop) when simplewall, Fort Firewall or Portmaster is found ([`Find-OtherFirewall.ps1`](../../scripts/common/Find-OtherFirewall.ps1)): their rules stack up. Keep one.

TinyWall is not in Scoop's Main, Extras or Nonportable buckets.

[All packages](../../README.md#packages)
