# simplewall

| | |
|---|---|
| Manifest | [`bucket/simplewall.json`](../../bucket/simplewall.json) |
| Upstream | [henrypp/simplewall](https://github.com/henrypp/simplewall) (Henry++, GPL-3.0) |
| Install | `scoop install gesu/simplewall` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=simplewall) (`unigetui://package?manager=scoop&source=gesu&id=simplewall`) |

simplewall is a small firewall that writes its rules straight into the Windows Filtering Platform (WFP), the layer Windows Defender Firewall itself sits on, without a driver or service of its own. It blocks or allows programs, services and Store apps, asks about new programs, and has a blocklist for Windows telemetry. It is not a front end for Windows Defender Firewall and does not touch its rules. It runs elevated (UAC prompt).

The release's `simplewall-<version>-bin.7z` holds `32`, `64` and `ARM64` builds; Scoop takes the one for the machine. The hash comes from upstream's `simplewall-<version>.sha256`; the upstream installer (`-setup.exe`) is not used.

## Stable and beta releases

The package follows the latest **stable** release, 3.8.7, as Scoop's Extras and winget do. Upstream also publishes 3.9.x builds, but its own history marks them *Beta* (3.9.2.1, 21 November 2026), and GitHub's *latest release* stays on 3.8.7, which is what `checkver` reads. The 3.9 betas drop the 32-bit build; when a 3.9 stable release comes out without it, the manifest's `32bit` entry has to go. The betas are packaged separately as [`simplewall-beta`](simplewall-beta.md); only one of the two can be installed.

## Settings

simplewall runs in portable mode when `simplewall.ini` is next to the exe; otherwise it uses `%APPDATA%\Henry++\simplewall`. The manifest persists `simplewall.ini` (settings) and `profile.xml` (rules), so both live in `%USERPROFILE%\scoop\persist\simplewall` and survive updates. On the first install, `pre_install` creates both as empty files, because Scoop would make a folder for a persisted file that is missing. This follows Extras' `simplewall`.

To bring over the settings of a copy used without Scoop, close simplewall and copy them:

```cmd
copy "%APPDATA%\Henry++\simplewall\*" "%USERPROFILE%\scoop\persist\simplewall"
```

```powershell
Copy-Item "$env:APPDATA\Henry++\simplewall\*" "$env:USERPROFILE\scoop\persist\simplewall"
```

## Filters outlive the program

Once filtering is enabled, the filters live in Windows: they keep blocking after simplewall is closed and, as *permanent* rules, after a restart. Upstream's own uninstaller leaves them behind; they are removed with *Disable filters* or `simplewall -uninstall`.

`scoop update` keeps them. `scoop uninstall simplewall` runs `simplewall -uninstall` before the files go (a UAC prompt if the shell is not elevated), so nothing keeps blocking with no simplewall left to change it; if that fails, it warns with the command to run. It also removes the scheduled task that *Load on system startup* creates, if that task starts simplewall from this package (removing it needs an elevated shell; otherwise it prints the `schtasks` command).

## Other firewalls

A fresh install warns (it does not stop) when another firewall is found: Fort Firewall, TinyWall or Portmaster, installed or, for simplewall, running or installed with Scoop from another bucket ([`Find-OtherFirewall.ps1`](../../scripts/common/Find-OtherFirewall.ps1)). Their rules stack up: a connection one allows can still be blocked by the other. Keep one.

## Other buckets

Scoop's Extras has `simplewall` with the same archive and the same persisted files, but it leaves the filters and the startup task behind on uninstall.

[All packages](../../README.md#packages)
