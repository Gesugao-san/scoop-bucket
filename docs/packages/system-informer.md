# System-Informer

| | |
|---|---|
| Manifest | [`bucket/System-Informer.json`](../../bucket/System-Informer.json) |
| Upstream | [winsiderss/systeminformer](https://github.com/winsiderss/systeminformer) (Winsider Seminars & Solutions, MIT) |
| Install | `scoop install gesu/System-Informer        # stable; install one of the two` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=System-Informer) (`unigetui://package?manager=scoop&source=gesu&id=System-Informer`) |

System Informer, formerly Process Hacker, is a FLOSS alternative to Process Explorer: processes, services, network connections, disk and GPU use, handles, modules, memory and threads, with tools to find hidden processes and malware. `peview` (PE Viewer) inspects executables. Both have shortcuts in Scoop Apps.

Stable releases only: 4.0.26241.138 (29 August 2026), before that 3.2.25011.2103. For the canary builds, which come out every few days while development is active, use [`System-Informer-Canary`](system-informer-canary.md). The release's `-bin.zip` holds `amd64`, `i386` and `arm64` builds; Scoop takes the one for the machine. Its hash matches Scoop's Extras (`systeminformer`); `checkver` follows GitHub releases.

## Settings and driver

System Informer keeps its settings in `%APPDATA%\SystemInformer` (shared by both packages and by a copy from upstream's setup), so they survive updates and `scoop uninstall`. Its portable mode (`SystemInformer.exe.settings.json` next to the exe) is not used: System Informer saves that file by writing a temporary copy and renaming it over the old one, which would cut Scoop's hardlink to the persisted copy after the first save.

Run elevated, System Informer loads its kernel driver, KSystemInformer (`SystemInformer.sys`), from a temporary copy, so the driver never locks the app folder and updates go through. The 32-bit build has no driver.

## Conflicts and uninstalling

`System-Informer` and `System-Informer-Canary` add the same commands (`systeminformer`, `peview`), so each `pre_install` stops a fresh install while the other is installed (Scoop runs it after the download). A copy from upstream's setup is reported, not in the way: both run side by side and share the settings, but only one should run elevated at a time, since both load the same driver.

*Options > Replace Task Manager* sets the IFEO `Debugger` of `taskmgr.exe`, and *Start when I log on* adds a Run entry, both pointing at the exe it ran from (`current` from the shortcut). On `scoop uninstall`, the uninstaller removes those that point into the package ([`Remove-AppHooks.ps1`](../../scripts/common/Remove-AppHooks.ps1)); the Task Manager entry lives in HKLM and needs an elevated shell, otherwise it warns and prints the `reg delete` command.

[All packages](../../README.md#packages)
