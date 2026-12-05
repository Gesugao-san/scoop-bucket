# System-Informer-Canary

| | |
|---|---|
| Manifest | [`bucket/System-Informer-Canary.json`](../../bucket/System-Informer-Canary.json) |
| Upstream | [winsiderss/si-builds](https://github.com/winsiderss/si-builds) (unstable pre-release builds of [System Informer](https://github.com/winsiderss/systeminformer), MIT) |
| Install | `scoop install gesu/System-Informer-Canary # canary; install one of the two` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=System-Informer-Canary) (`unigetui://package?manager=scoop&source=gesu&id=System-Informer-Canary`) |

[`System-Informer`](system-informer.md) on upstream's canary builds: unstable pre-releases, published every few days while development is active (4.0.26255.346 of 12 September 2026 is the newest; four more came out in the 17 days before it). Same commands as the stable package, so only one of the two can be installed; the shortcuts are *System Informer Canary* and *PE Viewer Canary (System Informer)*. Each build is three zips (`win64`, `win32`, `arm64`), all flat; they also carry `simcp.exe`, which the stable release does not have and which is not put on the `PATH`. The hashes match Scoop's Versions bucket (`systeminformer-nightly`); `checkver` follows si-builds' releases.

## Settings and driver

System Informer keeps its settings in `%APPDATA%\SystemInformer` (shared by both packages and by a copy from upstream's setup), so they survive updates and `scoop uninstall`. Its portable mode (`SystemInformer.exe.settings.json` next to the exe) is not used: System Informer saves that file by writing a temporary copy and renaming it over the old one, which would cut Scoop's hardlink to the persisted copy after the first save.

Run elevated, System Informer loads its kernel driver, KSystemInformer (`SystemInformer.sys`), from a temporary copy, so the driver never locks the app folder and updates go through. The 32-bit build has no driver.

## Conflicts and uninstalling

`System-Informer` and `System-Informer-Canary` add the same commands (`systeminformer`, `peview`), so each `pre_install` stops a fresh install while the other is installed (Scoop runs it after the download). A copy from upstream's setup is reported, not in the way: both run side by side and share the settings, but only one should run elevated at a time, since both load the same driver.

*Options > Replace Task Manager* sets the IFEO `Debugger` of `taskmgr.exe`, and *Start when I log on* adds a Run entry, both pointing at the exe it ran from (`current` from the shortcut). On `scoop uninstall`, the uninstaller removes those that point into the package ([`Remove-AppHooks.ps1`](../../scripts/common/Remove-AppHooks.ps1)); the Task Manager entry lives in HKLM and needs an elevated shell, otherwise it warns and prints the `reg delete` command.

[All packages](../../README.md#packages)
