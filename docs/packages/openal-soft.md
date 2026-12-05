# OpenAL-Soft

| | |
|---|---|
| Manifest | [`bucket/OpenAL-Soft.json`](../../bucket/OpenAL-Soft.json) |
| Upstream | [openal-soft.org](https://openal-soft.org) ([kcat/openal-soft](https://github.com/kcat/openal-soft), LGPL-2.0-or-later) |
| Install | `scoop install -g gesu/OpenAL-Soft          # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=OpenAL-Soft) (`unigetui://package?manager=scoop&source=gesu&id=OpenAL-Soft`) |

OpenAL Soft, the software implementation of the OpenAL 3D audio API: HRTF for headphones, surround output up to 7.1 and Ambisonics, and devices for every Windows audio endpoint. Upstream's `openal-soft-<version>-bin.zip` from the GitHub release, unpacked as it is; one archive for 32-bit and 64-bit Windows. No ARM64 build exists.

**Global install only** (`scoop install -g`, elevated shell), and it depends on [`OpenAL`](openal.md). Upstream's readme says to put `soft_oal.dll` next to the system `OpenAL32.dll` router, which then offers OpenAL Soft's devices to every program, so `post_install` copies `bin\Win64\soft_oal.dll` into `System32` and `bin\Win32\soft_oal.dll` into `SysWOW64` (on 32-bit Windows only the 32-bit one, into `System32`). Programs still open the router's default device unless they let you pick one, or `alsoft.ini` changes it.

**Uninstall and update.** `pre_uninstall` removes the two copies, but only while they are identical to the files in the app folder: a `soft_oal.dll` that something else put there later stays. If a running game has the DLL loaded, Scoop stops and asks to close it. `scoop update` goes through the same uninstall, then copies the new version.

**Conflicts.** `pre_install` stops if a `soft_oal.dll` not from Scoop is already in a system folder (a game's installer or a manual copy). `$env:GESU_ALLOW_EXISTING = '1'` lets this package overwrite it and own it from then on, so `scoop uninstall` removes it. As with any stop in `pre_install`, Scoop then counts the package as not installed correctly; the next `scoop install` or `scoop uninstall OpenAL-Soft` cleans that up.

**Tools.** `openal-info` (the 64-bit or 32-bit build, by architecture) is on the PATH: it lists the OpenAL devices, extensions and HRTFs, so it shows whether OpenAL Soft's devices are seen. The *OpenAL Soft* shortcut in Scoop Apps opens `OpenAL-Soft.cmd`, written at install time, which runs it and keeps the window open. *OpenAL Soft Configuration* starts `alsoft-config`, upstream's Qt settings app (64-bit only, so 64-bit Windows only); `makemhr`, for building HRTF data sets, stays in the app folder.

**Settings** live in `%APPDATA%\alsoft.ini`, per user, outside Scoop's `persist`: they survive updates and stay after `scoop uninstall`. A standalone copy has nothing to move.

**One game only.** Instead of the system-wide copy, a game can carry its own: copy `router\Win32\OpenAL32.dll` and `bin\Win32\soft_oal.dll` (`Win64` for 64-bit games) from `%ProgramData%\scoop\apps\OpenAL-Soft\current` next to its exe, or rename `soft_oal.dll` to `OpenAL32.dll` to skip the router. For building programs, the headers are in `include\AL` and the import libraries in `libs\Win32` and `libs\Win64`.

## Updates

`checkver` reads the latest GitHub release; autoupdate builds the URL from the version. Upstream publishes no hash, so Excavator computes it. The SHA256 of 1.25.2 matched the copy on [openal-soft.org](https://openal-soft.org/openal-binaries/), which is in [`mirrors.psd1`](../../mirrors.psd1). Release 1.25.0 has no binary archive: not every tag is a release with Windows binaries.

Not in Scoop's official buckets. `anderlli0053_DEV-tools` has an `OpenAL-Soft` too (see [Compared with other buckets](../compared.md)); with both buckets added, install this one by its full name, `gesu/OpenAL-Soft`, or Scoop may pick the other.

[All packages](../../README.md#packages)
