# VCRedist-12

| | |
|---|---|
| Manifest | [`bucket/VCRedist-12.json`](../../bucket/VCRedist-12.json) |
| Upstream | [Microsoft](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist) (proprietary) |
| Install | `scoop install -g gesu/VCRedist-12           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=VCRedist-12) (`unigetui://package?manager=scoop&source=gesu&id=VCRedist-12`) |

The Microsoft Visual C++ 2013 Redistributable: the C and C++ runtime of Visual Studio 2013 (MSVC 12.0: `msvcr120.dll`, `msvcp120.dll`, MFC and ATL, in `System32` (and `SysWOW64` for x86)), for programs built with Visual Studio 2013 that do not carry it themselves. The version is 12.0.40664.0, the last update Microsoft published for the 2013 runtime and the last standalone installer Microsoft published for this runtime. Microsoft and Windows Update have shipped newer builds since, as security updates (for example 2005 8.0.50727.6229, 2008 9.0.30729.7523, 2010 10.0.40219.473 and 2012 11.0.61135.400, the versions in [abbodi1406/vcredist](https://github.com/abbodi1406/vcredist)): where Windows already has a newer build, this package leaves it alone. [`VCRedist-AIO`](vcredist-aio.md) installs those newer builds. Microsoft no longer supports it, so it gets no fixes any more: install it only for programs that need it, or with all the others through [`VCRedist-All`](vcredist-all.md). Each Visual C++ version up to 2013 is a separate product: the newer runtimes ([`VCRedist-14`](vcredist-14.md)) do not replace it.

**Global install only** (`scoop install -g`, elevated shell), like the other `VCRedist-*` packages: the runtime is installed for the whole machine, so a dependent package installed per user can only `suggest` it.

| Windows | Installers |
|---|---|
| 64-bit | `vcredist_x64.exe` and `vcredist_x86.exe` (for 32-bit programs) |
| ARM64 | the same two, for x64 and x86 programs running emulated |
| 32-bit | `vcredist_x86.exe` |

For each one, the installer script reads the file version of `msvcr120.dll` in `%WINDIR%\System32` (x64) or `%WINDIR%\SysWOW64` (x86 on 64-bit Windows), which shows the installed build however it got there: registry keys are not written by every installer (Windows Update, repacks such as [`VCRedist-AIO`](vcredist-aio.md)). If that runtime is the same version or newer, Scoop installs nothing for it and only records the package; otherwise it runs the installer with `/install /quiet /norestart` (exit codes as for [`VCRedist-14`](vcredist-14.md): 3010 and 1641 ask for a restart, 1618 means another installation is running). The installers are deleted from the app folder afterwards; Scoop's cache keeps a copy. The *VCRedist 2013* shortcut in Scoop Apps opens a micro-launcher that shows the installed 2013 runtimes.

`scoop uninstall` leaves the runtime in place, because other programs use it. It appears in *Settings > Apps > Installed apps* as *Microsoft Visual C++ 2013 Redistributable* and can be removed there.

## Updates

None: Microsoft will publish no newer 2013 runtime, so the manifest has no `checkver` or `autoupdate`. The downloads come from `download.visualstudio.microsoft.com`; the hashes were computed from them.

Scoop's Extras bucket has [`vcredist2013`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/vcredist2013.json) (see [Compared with other buckets](../compared.md)).

**Before 7 December 2026** this package was `VCRedist-2013`. `VCRedist-2013` is now an alias of this package. See the [changelog](../../CHANGELOG.md#2026-12-07-major-version-names-and-aliases).

[All packages](../../README.md#packages)
