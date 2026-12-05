# OpenAL

| | |
|---|---|
| Manifest | [`bucket/OpenAL.json`](../../bucket/OpenAL.json) |
| Upstream | [openal.org](https://www.openal.org/downloads/) (Creative Labs, freeware) |
| Install | `scoop install -g gesu/OpenAL               # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=OpenAL) (`unigetui://package?manager=scoop&source=gesu&id=OpenAL`) |

Creative's *OpenAL 1.1 Windows Installer* (`oalinst.exe` 2.0.7.0, from 2009 and still the file openal.org offers): the system `OpenAL32.dll` router and Creative's `wrap_oal.dll`, in `System32` (and `SysWOW64` on 64-bit Windows). Games built for OpenAL that do not ship their own copy fail without it, typically with *OpenAL32.dll was not found*. The router also lets other implementations, such as [`OpenAL-Soft`](openal-soft.md), offer their devices to every program.

**Global install only** (`scoop install -g`, elevated shell), like the `VCRedist-*` packages: OpenAL is installed for the whole machine. On ARM64 Windows it serves the x86 and x64 games running emulated.

The installer script checks for `OpenAL32.dll` in the folder of 32-bit system DLLs (`SysWOW64` on 64-bit Windows, `System32` on 32-bit). If it is there, from this installer, an older one or a game's own setup, Scoop installs nothing and only records the package; otherwise it runs `oalinst.exe /s`. The installer is deleted from the app folder afterwards; Scoop's cache keeps a copy. The *OpenAL* shortcut in Scoop Apps opens a micro-launcher that lists the OpenAL files in the system folders.

`scoop uninstall` leaves OpenAL in place, because games use it. It appears in *Settings > Apps > Installed apps* as *OpenAL* and can be removed there.

## Updates

None: Creative has published no newer installer since 2009, so the manifest has no `checkver` or `autoupdate`. The download is `oalinst.zip` from openal.org; the hash was computed from it, and the version read from `oalinst.exe` inside. The silent switch `/s` and the files it installs could not be checked outside Windows.

Not in Scoop's official buckets.

[All packages](../../README.md#packages)
