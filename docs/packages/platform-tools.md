# platform-tools

| | |
|---|---|
| Manifest | [`bucket/platform-tools.json`](../../bucket/platform-tools.json) |
| Upstream | [developer.android.com](https://developer.android.com/tools/releases/platform-tools) (Google, proprietary) |
| Install | `scoop install gesu/platform-tools` |

Android SDK Platform-Tools, Google's official `adb` and `fastboot`: `adb` debugs a phone, installs and removes apps, opens a shell and copies files over USB or Wi-Fi; `fastboot` flashes it in bootloader mode. Commands: `adb`, `fastboot`, `etc1tool`, `hprof-conv`. The *Android SDK Platform-Tools* shortcut in Scoop Apps opens a micro-launcher, written at install time, that prints both versions and common commands and waits for a key: `adb` and `fastboot` themselves print help and exit at once. `sqlite3.exe`, `mke2fs.exe` and `make_f2fs*.exe` stay off the `PATH`: `fastboot` finds the formatting tools next to itself, and a `sqlite3` shim would collide with Main's `sqlite`. Needed by [`UAD-ng`](uad-ng.md), which calls `adb` from the `PATH`.

Downloads Google's `platform-tools_r<version>-win.zip` from `dl.google.com` (x64; it also runs on ARM64 Windows, emulated). The version and the hash come from Google's SDK repository index [`repository2-3.xml`](https://dl.google.com/android/repository/repository2-3.xml), which Android Studio's SDK Manager reads too: `checkver` takes the version from the Windows file name, and autoupdate takes the hash from the `<checksum>` next to it. Google publishes only SHA-1 there, so the manifest's hash is SHA-1 (`sha1:` prefix), checked against that index; for 37.0.3 the SHA-256 is `89d108360a3bf2924d3bea837239edaccc22fd6ff5befd3787c4348a9fe4f09d`, the same as in Main's `adb`. The index lists only the stable channel for `platform-tools`. No mirror: Google publishes only on `dl.google.com`.

`adb` keeps its RSA keys (`adbkey`, `adbkey.pub`) in `%USERPROFILE%\.android`, outside the Scoop folder, so paired phones stay authorised across updates and `scoop uninstall` leaves them. The USB driver is separate: [`Google-USB-Driver`](google-usb-driver.md) is suggested; phones from other makers usually need their maker's driver.

Only one `adb` server runs at a time (TCP port 5037). Another `adb` of a different version, from Android Studio or from a phone tool that bundles its own copy, kills this one's server and the reverse (*adb server version doesn't match this client; killing...*): run `adb kill-server` with the other copy first. The server keeps running after any `adb` command, and Scoop skips `scoop update` while a process runs from the app folder, so run `adb kill-server` before updating. `scoop uninstall` stops it by itself: Scoop runs `pre_uninstall` before its check on uninstall (on update the check comes first), and the hook stops only a server started from this package's folder.

The [Main](https://github.com/ScoopInstaller/Main) bucket has the same zip as `adb` (same file, same SHA-256 for 37.0.3), with `adb`, `fastboot`, `etc1tool` and `hprof-conv` on the `PATH` and no shortcut; its `checkver` reads the release notes page. Both put `adb` and `fastboot` on the `PATH`, so `pre_install` stops a fresh install while `adb` is installed through Scoop; `$env:GESU_ALLOW_EXISTING = '1'` lets both be installed, and the one installed last then owns the shims (see [Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)).

[All packages](../../README.md#packages)
