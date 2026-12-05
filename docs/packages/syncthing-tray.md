# Syncthing-Tray

| | |
|---|---|
| Manifest | [`bucket/Syncthing-Tray.json`](../../bucket/Syncthing-Tray.json) |
| Upstream | [Martchus/syncthingtray](https://github.com/Martchus/syncthingtray) (GPL-2.0-or-later) |
| Install | `scoop install gesu/Syncthing-Tray` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Syncthing-Tray) (`unigetui://package?manager=scoop&source=gesu&id=Syncthing-Tray`) |

Syncthing Tray: a tray icon for [Syncthing](https://syncthing.net/) that shows its status and transfers, sends notifications, opens the web UI and edits the connection settings. It can also run Syncthing itself: the Windows builds carry a built-in Syncthing (*Use built-in Syncthing library* in its settings), so no separate Syncthing is needed. Command-line tool `syncthingtray-cli`; *Scoop Apps* gets **Syncthing Tray**.

Downloads the zip from the GitHub release: Qt 6 builds for x64 and ARM64, and the Qt 5 build for x86 (upstream's only 32-bit build), whose `-qt5` file names `pre_install` renames so the shortcut and command are the same everywhere. The zips carry upstream's signatures (`.sig`) too. Upstream publishes no SHA-256.

## Settings and data

Syncthing Tray is portable when `syncthingtray.ini` sits next to its exe, which `pre_install` arranges. Qt saves that file by replacing it, which would cut a persist link, so the package moves the file instead: `pre_install` brings it in from `%USERPROFILE%\scoop\persist\Syncthing-Tray`, `pre_uninstall` (which also runs on every update) moves it back. Settings of a copy that kept them in `%APPDATA%\syncthingtray.ini` are not used; copy that file into the persist folder to keep them.

Syncthing's own configuration and database stay where Syncthing keeps them (by default `%LOCALAPPDATA%\Syncthing`), outside Scoop, whether you use the built-in Syncthing or a separate one.

`scoop update` and `scoop uninstall` stop while Syncthing Tray from this package runs: quit it from its tray icon first. If you let it start with Windows, it is started from the `current` folder, which follows updates.

## Conflicts

A fresh install stops while another Scoop app owns the `syncthingtray-cli` command (such as `extras/syncthingtray`), and warns about a copy on the PATH installed without Scoop.

[All packages](../../README.md#packages)
