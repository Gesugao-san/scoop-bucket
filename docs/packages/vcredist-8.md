# VCRedist-8

| | |
|---|---|
| Manifest | [`bucket/VCRedist-8.json`](../../bucket/VCRedist-8.json) |
| Upstream | [Microsoft](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist) (proprietary) |
| Install | `scoop install -g gesu/VCRedist-8           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=VCRedist-8) (`unigetui://package?manager=scoop&source=gesu&id=VCRedist-8`) |

The Microsoft Visual C++ 2005 Redistributable: the C and C++ runtime of Visual Studio 2005 (MSVC 8.0: `msvcr80.dll`, `msvcp80.dll`, MFC, ATL and OpenMP, in the side-by-side store (`%WINDIR%\WinSxS`, `Microsoft.VC80.CRT`)), for programs built with Visual Studio 2005 that do not carry it themselves. The version is 8.0.50727.6195, the *ATL and MFC Security Update* of Visual Studio 2005 SP1; the bootstrapper carries no version, but every file in `vcredis1.cab` is 8.0.50727.6195 and the last standalone installer Microsoft published for this runtime. Microsoft and Windows Update have shipped newer builds since, as security updates (for example 2005 8.0.50727.6229, 2008 9.0.30729.7523, 2010 10.0.40219.473 and 2012 11.0.61135.400, the versions in [abbodi1406/vcredist](https://github.com/abbodi1406/vcredist)): where Windows already has a newer build, this package leaves it alone. [`VCRedist-AIO`](vcredist-aio.md) installs those newer builds. Microsoft no longer supports it, so it gets no fixes any more: install it only for programs that need it, or with all the others through [`VCRedist-All`](vcredist-all.md). Each Visual C++ version up to 2013 is a separate product: the newer runtimes ([`VCRedist-14`](vcredist-14.md)) do not replace it.

**Global install only** (`scoop install -g`, elevated shell), like the other `VCRedist-*` packages: the runtime is installed for the whole machine, so a dependent package installed per user can only `suggest` it.

| Windows | Installers |
|---|---|
| 64-bit | `vcredist_x64.exe` and `vcredist_x86.exe` (for 32-bit programs) |
| ARM64 | the same two, for x64 and x86 programs running emulated |
| 32-bit | `vcredist_x86.exe` |

For each one, the installer script looks for `<x86|amd64>_microsoft.vc80.crt_1fc8b3b9a1e18e3b_<version>_*` in `%WINDIR%\WinSxS`. If that runtime is the same version or newer, Scoop installs nothing for it and only records the package; otherwise it runs the installer with `/q` (exit codes as for [`VCRedist-14`](vcredist-14.md): 3010 and 1641 ask for a restart, 1618 means another installation is running). The installers are deleted from the app folder afterwards; Scoop's cache keeps a copy. The *VCRedist 2005* shortcut in Scoop Apps opens a micro-launcher that shows the installed 2005 runtimes.

`scoop uninstall` leaves the runtime in place, because other programs use it. It appears in *Settings > Apps > Installed apps* as *Microsoft Visual C++ 2005 Redistributable* and can be removed there.

## Updates

None: Microsoft will publish no newer 2005 runtime, so the manifest has no `checkver` or `autoupdate`. The downloads come from `download.microsoft.com`; the hashes were computed from them.

Scoop's Extras bucket has [`vcredist2005`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/vcredist2005.json) (see [Compared with other buckets](../compared.md)).

**Before 7 December 2026** this package was `VCRedist-2005`. `VCRedist-2005` is now an alias of this package. See the [changelog](../../CHANGELOG.md#2026-12-07-major-version-names-and-aliases).

[All packages](../../README.md#packages)
