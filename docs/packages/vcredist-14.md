# VCRedist-14

| | |
|---|---|
| Manifest | [`bucket/VCRedist-14.json`](../../bucket/VCRedist-14.json) |
| Upstream | [Microsoft](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist) (proprietary) |
| Install | `scoop install -g gesu/VCRedist-14             # global, elevated shell; for KeePassXC` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=VCRedist-14) (`unigetui://package?manager=scoop&source=gesu&id=VCRedist-14`) |

The Microsoft Visual C++ v14 Redistributable: the C and C++ runtime libraries (`vcruntime140.dll`, `msvcp140.dll` and the rest) that programs built with the MSVC 14.x toolsets of Visual Studio 2015, 2017, 2019, 2022 and 2026 need. All of them share one binary-compatible runtime, and the newest one replaces the older ones in place. It is here for programs that do not ship the runtime in their own folder, such as [`KeePassXC`](keepassxc.md) and [`KeePassXC-Beta`](keepassxc-beta.md), which suggest it.

The name follows Microsoft's current one. Until Visual Studio 2026 the same runtime was called *Visual C++ 2015-2022 Redistributable*, and Scoop's Extras bucket still calls its package `vcredist2022`; the files Microsoft now publishes are named *Visual C++ v14 Redistributable* (the ARM64 installer of 14.52 still says *2022* in its version resource). `VCRedist-14` stays correct as long as Microsoft keeps the runtime at major version 14. Older runtimes (2013 and earlier) are separate products and not part of this package.

**Global install only** (`scoop install -g`, elevated shell), like [`NetFx-4`](netfx-4.md): the runtime is installed into `System32` for the whole machine. A dependent package installed per user can therefore only `suggest` this one, not `depend` on it. Microsoft's current runtime supports Windows 10 and 11 and Windows Server 2016 and later.

What gets installed:

| Windows | Installers |
|---|---|
| 64-bit | `VC_redist.x64.exe` and `VC_redist.x86.exe` (for 32-bit programs) |
| ARM64 | the same two: Microsoft's x64 package also carries the ARM64 files, so it covers ARM64 and x64 programs |
| 32-bit | `VC_redist.x86.exe` |

For each one, the installer script reads `Major`, `Minor`, `Bld` and `Rbld` under `HKLM\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\<arch>` (the x86 key in the 32-bit registry view). If that runtime is the same version or newer, Scoop installs nothing for it and only records the package; otherwise it runs the installer with `/install /quiet /norestart`:

| Exit code | Result |
|---|---|
| 0 | installed |
| 3010, 1641 | installed; restart Windows to finish (Scoop warns) |
| 1638 | a newer version is already installed: nothing to do |
| 1618 | another installation is running: install stops, try again later |
| anything else | install stops; the setup logs are in `%TEMP%` (`dd_vcredist_*`) |

The installers are deleted from the app folder afterwards; Scoop's cache keeps a copy (`scoop cache rm VCRedist-14` frees it). The *VCRedist 14* shortcut in Scoop Apps opens a micro-launcher that shows the installed runtime versions.

`scoop uninstall` leaves the runtime in place, because other programs use it. It appears in *Settings > Apps > Installed apps* as *Microsoft Visual C++ v14 Redistributable* and can be removed there.

## Updates

Microsoft's permalinks (`https://aka.ms/vc14/vc_redist.<arch>.exe`) always point to the newest build, so the manifest does not use them: Scoop would see a changed file under the same URL. `checkver` follows them instead to the pinned URLs on `download.visualstudio.microsoft.com`, which contain the SHA-256 of each file in the path, reads the version from the version resource in the first megabyte of the x64 installer, and `autoupdate` puts the two pinned paths into the new URLs. The hashes come from downloading the files; the path makes a mismatch easy to spot by eye.

Comparison with Extras' [`vcredist2022`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/vcredist2022.json): that manifest downloads the permalinks themselves, so its hash breaks for every user between a Microsoft update and the next Excavator run. It also installs per user and asks for elevation itself (`-RunAs`), although the runtime is machine-wide, and runs both installers every time, without checking what is installed.

The license terms are the Visual Studio license terms for redistributable code, shown by the installer; the silent install does not show them. No mirror.

[All packages](../../README.md#packages)
