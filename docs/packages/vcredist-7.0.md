# VCRedist-7.0

| | |
|---|---|
| Manifest | [`bucket/VCRedist-7.0.json`](../../bucket/VCRedist-7.0.json) |
| Upstream | [Microsoft](https://learn.microsoft.com/previous-versions/troubleshoot/visualstudio/general/redistribution-shared-c-runtime-component) (proprietary) |
| Install | `scoop install -g gesu/VCRedist-7.0           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=VCRedist-7.0) (`unigetui://package?manager=scoop&source=gesu&id=VCRedist-7.0`) |

The runtime of Visual C++ .NET 2002 (MSVC 7.0): `msvcr70.dll`, `msvcp70.dll` (7.00.9466), MFC (`mfc70.dll`, `mfc70u.dll` and the nine language DLLs `mfc70chs.dll` … `mfc70kor.dll`) and ATL (`atl70.dll`), 32-bit only, for old programs that expect them in the system folder instead of carrying them next to their exe. [`VCRedist-7`](vcredist-7.md) is an alias of the newest, [`VCRedist-7.1`](vcredist-7.1.md).

**Microsoft never shipped a standalone redistributable for Visual C++ 7.x**: its guidance was to put `msvcr70.dll` into the program's own folder. So there is no installer to run; this package takes the DLLs out of installers Microsoft signed:

| DLLs | From | Where |
|---|---|---|
| C and C++ runtime | the .NET Framework 1.0 redistributable | [archive.org](https://archive.org/details/NETFramework10): Microsoft removed it from its download center. The same file, byte for byte, is also in the separate item [`MS-NET-Framework-Redistributable-1.0-Official`](https://archive.org/details/MS-NET-Framework-Redistributable-1.0-Official). |
| MFC and ATL 7.0.9975 | the *Visual Studio .NET 2002 SP1* MFC/ATL security update KB924642 | [download.microsoft.com](https://download.microsoft.com/download/6/b/e/6be11d8a-e0c7-429c-ac8c-9860e313ced9/VS7.0sp1-KB924642-X86.exe) |

The installer script ([`scripts/vcredist-7/Install-VCRedist7.ps1`](../../scripts/vcredist-7/Install-VCRedist7.ps1), with the list of files in [`VCRedist-7.0.psd1`](../../scripts/vcredist-7/VCRedist-7.0.psd1)):

1. checks the Authenticode signature of both downloads: it must be valid and Microsoft Corporation's (the archive.org copy is a user upload, so this is what makes it trustworthy; checked by hand with `Get-AuthenticodeSignature` on 7 December 2026: *Valid*);
2. unpacks each DLL with 7-Zip through the installer, its MSI or patch, the cabinet and the merge module, and checks its SHA256: the DLLs of that time carry no signature of their own;
3. copies it into `%WINDIR%\SysWOW64` (`%WINDIR%\System32` on 32-bit Windows), unless the same or a newer version is already there.

The downloads are deleted from the app folder afterwards; Scoop's cache keeps a copy. They are large for a few DLLs (the .NET redistributable is 20 MB, the update 65 MB): Microsoft offers nothing smaller. The *VCRedist 2002* shortcut in Scoop Apps opens a micro-launcher that lists these DLLs in the system folder.

**Versions.** The C runtime is the build that shipped with Visual Studio .NET 2002; Microsoft later fixed it only in hotfixes it never published (`msvcr70.dll` 7.0.9981.0, KB932304). MFC and ATL are the last security update. Only 32-bit DLLs exist: Visual C++ 7.0 built no 64-bit programs for desktop Windows.

**Global install only** (`scoop install -g`, elevated shell), like the other `VCRedist-*` packages. `scoop uninstall` leaves the DLLs in place, because other programs may use them; delete them from the system folder by hand if nothing needs them. Not with [`VCRedist-AIO`](vcredist-aio.md), which installs its own copies of these DLLs.

## Updates

None: Microsoft will publish nothing newer for Visual C++ 7.0, so the manifest has no `checkver` or `autoupdate`.

[All packages](../../README.md#packages)
