# platform-tools

| | |
|---|---|
| Manifest | [`bucket/platform-tools.json`](../../bucket/platform-tools.json) |
| Upstream | [developer.android.com](https://developer.android.com/tools/releases/platform-tools) (Google, proprietary) |
| Install | `scoop install gesu/platform-tools` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=platform-tools) (`unigetui://package?manager=scoop&source=gesu&id=platform-tools`) |

Android SDK Platform-Tools, Google's official `adb` and `fastboot`: `adb` debugs a phone, installs and removes apps, opens a shell and copies files over USB or Wi-Fi; `fastboot` flashes it in bootloader mode. Commands: `adb`, `fastboot`, `etc1tool`, `hprof-conv`. The *Android SDK Platform-Tools* shortcut in Scoop Apps opens a micro-launcher, written at install time, that prints both versions and common commands and waits for a key: `adb` and `fastboot` themselves print help and exit at once. `sqlite3.exe`, `mke2fs.exe` and `make_f2fs*.exe` stay off the `PATH`: `fastboot` finds the formatting tools next to itself, and a `sqlite3` shim would collide with Main's `sqlite`. Needed by [`UAD-ng`](uad-ng.md), which calls `adb` from the `PATH`.

What the tools of 37.0.3 (November 2026) print, run on 2026-11-30, without the `Installed as` and `Running on` lines, which show the local path and Windows version. The release itself is `Pkg.Revision=37.0.3` in `source.properties`. `etc1tool` and `hprof-conv` have no version flag. Autoupdate does not refresh this block: after a new version, run the same commands.

```
> adb --version
Android Debug Bridge version 1.0.41
Version 37.0.3-16887417

> fastboot --version
fastboot version 37.0.3-16887417

> make_f2fs -V
mkfs.f2fs 1.16.0 (2023-04-11)

> make_f2fs_casefold -V
mkfs.f2fs 1.16.0 (2023-04-11)

> mke2fs -V
mke2fs 1.47.2 (1-Jan-2025)
        Using EXT2FS Library version android-platform-15.0.0_r5-314-ga1f793f6b

> sqlite3 --version
3.53.4 2026-07-24 19:02:57 bf7c7f30031888f4e796e429ab3978879485813aaca6f641c7b33e4e09459bcc (32-bit)
```

Two of these can be checked outside the zip: the hash in `sqlite3`'s output is its source ID, and `bf7c7f3003` is the check-in of SQLite 3.53.4 in [SQLite's release history](https://sqlite.org/chronology.html); the e2fsprogs library version ends in commit [`a1f793f6b`](https://android.googlesource.com/platform/external/e2fsprogs/+/a1f793f6b1d0d063c7252704e11c475d3040ce85) of AOSP's e2fsprogs (*Android: define SIZEOF_TIME_T*, 2025-02-12). Both show where the code came from, not that the binary was built from it unchanged. The `sqlite3` here is Google's 32-bit build of 3.53.4, older than SQLite's own releases of 2026-11-30 (3.54.1, and 3.53.6 on the 3.53 branch); Main's `sqlite` packages SQLite's own builds.

Downloads Google's `platform-tools_r<version>-win.zip` from `dl.google.com`. Every binary in it is 32-bit x86: it runs on x64 Windows and, emulated, on ARM64. The version and the hash come from Google's SDK repository index [`repository2-3.xml`](https://dl.google.com/android/repository/repository2-3.xml), which Android Studio's SDK Manager reads too: `checkver` takes the version from the Windows file name, and autoupdate takes the hash from the `<checksum>` next to it. Google publishes only SHA-1 there, so the manifest's hash is SHA-1 (`sha1:` prefix), checked against that index; for 37.0.3 the SHA-256 is `89d108360a3bf2924d3bea837239edaccc22fd6ff5befd3787c4348a9fe4f09d`, the same as in Main's `adb`. The index lists only the stable channel for `platform-tools`. No mirror: Google publishes only on `dl.google.com`.

Google sometimes replaces the zip of a released version under the same name: the history of Main's `adb` shows it for 34.0.1, 34.0.4, 36.0.0 and 37.0.0 (the files in today's 37.0.0 zip are dated 2026-04-15, after the release). Where the build number could be checked (36.0.0 and 37.0.0), it stayed the same, so the table above still holds; only the hash changes. Since the hash comes from Google's index, Excavator re-hashes this package on every run, so a replaced zip gets its new hash within one run (see [Checking hashes](../automation.md#checking-hashes)); until then `scoop install` stops with *Hash check failed*.

`adb` keeps its RSA keys (`adbkey`, `adbkey.pub`) in `%USERPROFILE%\.android`, outside the Scoop folder, so paired phones stay authorised across updates and `scoop uninstall` leaves them. The USB driver is separate: [`Google-USB-Driver`](google-usb-driver.md) is suggested; phones from other makers usually need their maker's driver.

Only one `adb` server runs at a time (TCP port 5037). Another `adb` of a different version, from Android Studio or from a phone tool that bundles its own copy, kills this one's server and the reverse (*adb server version doesn't match this client; killing...*): run `adb kill-server` with the other copy first. The server keeps running after any `adb` command, and Scoop skips `scoop update` while a process runs from the app folder, so run `adb kill-server` before updating. `scoop uninstall` stops it by itself: Scoop runs `pre_uninstall` before its check on uninstall (on update the check comes first), and the hook stops only a server started from this package's folder.

The [Main](https://github.com/ScoopInstaller/Main) bucket has the same zip as `adb` (same file, same SHA-256 for 37.0.3), with `adb`, `fastboot`, `etc1tool` and `hprof-conv` on the `PATH` and no shortcut; its `checkver` reads the release notes page. Both put `adb` and `fastboot` on the `PATH`, so `pre_install` stops a fresh install while `adb` is installed through Scoop; `$env:GESU_ALLOW_EXISTING = '1'` lets both be installed, and the one installed last then owns the shims (see [Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)).

[All packages](../../README.md#packages)
