# VCRedist-9

| | |
|---|---|
| Manifest | [`bucket/VCRedist-9.json`](../../bucket/VCRedist-9.json) |
| Upstream | [Microsoft](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist#visual-studio-2008-vc-90-sp1-no-longer-supported) (proprietary) |
| Install | `scoop install -g gesu/VCRedist-9           # global, elevated shell; for Twine-1` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=VCRedist-9) (`unigetui://package?manager=scoop&source=gesu&id=VCRedist-9`) |

The Microsoft Visual C++ 2008 SP1 Redistributable: the C and C++ runtime of Visual Studio 2008 (MSVC 9.0: `msvcr90.dll`, `msvcp90.dll`, MFC, ATL and OpenMP), installed into the side-by-side store (`%WINDIR%\WinSxS`) and found there through each program's manifest (`Microsoft.VC90.CRT`). Programs built with Visual Studio 2008 that do not carry the runtime themselves need it, Python 2.7 among them, and so [`Twine-1`](twine-1.md), which bundles Python 2.7 and suggests this package.

The version is 9.0.30729.6161, the *MFC Security Update* of 2011 and the last standalone installer Microsoft published (Microsoft's [list of runtimes](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist#visual-studio-2008-vc-90-sp1-no-longer-supported) gives it as 9.0.30729.5677, the version of the installer itself); its policy files send programs built against older 9.0 builds (such as 9.0.21022.8, the RTM) to it. Microsoft and Windows Update have shipped newer builds since, as security updates (for example 2005 8.0.50727.6229, 2008 9.0.30729.7523, 2010 10.0.40219.473 and 2012 11.0.61135.400, the versions in [abbodi1406/vcredist](https://github.com/abbodi1406/vcredist)): where Windows already has a newer build, this package leaves it alone. [`VCRedist-AIO`](vcredist-aio.md) installs those newer builds. Microsoft ended support for this runtime in April 2018, so it gets no fixes any more: install it only for programs that need it. The newer runtimes ([`VCRedist-14`](vcredist-14.md)) do not replace it, since every Visual C++ version up to 2013 is a separate product.

**Global install only** (`scoop install -g`, elevated shell), like [`VCRedist-14`](vcredist-14.md): the runtime is installed for the whole machine, so a dependent package installed per user can only `suggest` this one, not `depend` on it.

| Windows | Installers |
|---|---|
| 64-bit | `vcredist_x64.exe` and `vcredist_x86.exe` (for 32-bit programs) |
| ARM64 | the same two, for x64 and x86 programs running emulated (there is no ARM64 runtime for 2008) |
| 32-bit | `vcredist_x86.exe` |

For each one, the installer script looks for `<x86|amd64>_microsoft.vc90.crt_1fc8b3b9a1e18e3b_<version>_*` in `%WINDIR%\WinSxS`. If that runtime is the same version or newer, Scoop installs nothing for it and only records the package; otherwise it runs the installer with `/q` (the 2008 bootstrapper has no `/norestart`) (exit codes as for [`VCRedist-14`](vcredist-14.md): 3010 and 1641 ask for a restart, 1618 means another installation is running). The installers are deleted from the app folder afterwards; Scoop's cache keeps a copy. The *VCRedist 2008* shortcut in Scoop Apps opens a micro-launcher that lists the 9.0 runtimes in WinSxS.

`scoop uninstall` leaves the runtime in place, because other programs use it. It appears in *Settings > Apps > Installed apps* as *Microsoft Visual C++ 2008 Redistributable - x86* (and *- x64*) and can be removed there.

## Updates

None: Microsoft will publish no newer 2008 runtime, so the manifest has no `checkver` or `autoupdate`. The downloads come from `download.microsoft.com`; the hashes were computed from them, and the version from the files inside `vc_red.cab` (`*.30729.6161.*`), since the bootstrapper's own version resource says 9.0.30729.5677.

**Before 7 December 2026** this package was `VCRedist-2008`. `VCRedist-2008` is now an alias of this package. See the [changelog](../../CHANGELOG.md#2026-12-07-major-version-names-and-aliases).

[All packages](../../README.md#packages)
