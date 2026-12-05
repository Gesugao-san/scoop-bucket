# TurboWarp

| | |
|---|---|
| Manifest | [`bucket/TurboWarp.json`](../../bucket/TurboWarp.json) |
| Upstream | [TurboWarp/desktop](https://github.com/TurboWarp/desktop) ([desktop.turbowarp.org](https://desktop.turbowarp.org), GPL-3.0) |
| Install | `scoop install gesu/TurboWarp` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=TurboWarp) (`unigetui://package?manager=scoop&source=gesu&id=TurboWarp`) |

TurboWarp is a modified Scratch 3 editor: it runs projects much faster (a compiler instead of Scratch's interpreter), has a dark theme, addons (most of Scratch Addons), custom extensions, interpolation and a high-quality pen, and packages projects as HTML or an executable. It opens and saves the same `.sb3` files as [`Scratch`](scratch.md) and works offline. This is the desktop app, the Electron build of [turbowarp.org](https://turbowarp.org).

**Portable.** Upstream ships electron-builder NSIS setups per architecture (x64, x86, ARM64); Scoop unpacks the setup, then the app archive inside it, so the setup never runs: no registry entries, no *Settings > Apps* entry, no admin rights, and `.sb3` files are not associated with it (open them from *File > Load from your computer* or drag them onto the window). `checkver` follows the GitHub releases.

**Updates.** TurboWarp checks `desktop.turbowarp.org/version.json` by itself and only shows a window with a link when there is a newer version (it never downloads or installs anything); update with `scoop update TurboWarp`. The check can be turned off in *Desktop Settings*.

**Your data.** Settings, addon settings, custom userscripts and styles and the project-recovery cache live in Electron's folder, `%APPDATA%\turbowarp-desktop`, not in the app folder, so they survive updates and `scoop uninstall` and nothing is persisted. Projects are saved wherever you choose.

A copy from upstream's installer or the Microsoft Store can stay; the install warns about one registered in *Settings > Apps*, and both share `%APPDATA%\turbowarp-desktop`. `scoop update` and `scoop uninstall` stop while TurboWarp is running ([`Test-AppBusy.ps1`](../../scripts/common/Test-AppBusy.ps1)). Not in Scoop's official buckets.

[All packages](../../README.md#packages)
