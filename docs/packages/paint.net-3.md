# Paint.NET-3

| | |
|---|---|
| Manifest | [`bucket/Paint.NET-3.json`](../../bucket/Paint.NET-3.json) |
| Upstream | [getpaint.net](https://www.getpaint.net) (dotPDN LLC, freeware); file from [archive.org](https://archive.org/details/morc_Paint.NET.3.5.11.Install) |
| Install | `scoop install gesu/Paint.NET-3` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Paint.NET-3) (`unigetui://package?manager=scoop&source=gesu&id=Paint.NET-3`) |

Paint.NET 3.5.11, released in August 2013: the last version that runs on Windows XP (SP3) and Vista. For Windows 10 and 11 use [`Paint.NET`](paint.net.md); both can be installed side by side.

## Where the file comes from

dotPDN no longer offers 3.5.11: its old address (`dotpdn.com/files/Paint.NET.3.5.11.Install.zip`) now serves the Paint.NET 5 web installer. The package downloads `Paint.NET.3.5.11.Install.exe` from an [archive.org item](https://archive.org/details/morc_Paint.NET.3.5.11.Install) that a user uploaded. Before pinning its hash, the file was checked: its Authenticode signature is dotPDN LLC's (COMODO code-signing certificate, signed on 17 August 2013), and the signed digest matches the file, so it is dotPDN's own installer, unchanged. The Wayback Machine also has the original zip from dotpdn.com (capture of 16 February 2015), as a second source.

The version is frozen, so there is no `checkver` or autoupdate.

## Install

`pre_install` unpacks the self-extracting setup (7-Zip), then dotPDN's MSI (lessmsi), and keeps only the program. The setup itself never runs, so nothing goes into Program Files or the registry's Uninstall list, and the MSI's parts for the system folders (the Visual C++ 2008 runtime and `wiaaut.dll` for scanners) are left out. *Scoop Apps* gets **Paint.NET 3**. No command on the PATH, so it does not collide with `paintdotnet` from Paint.NET 5.

Paint.NET 3.5 needs:

- **.NET Framework 3.5 SP1**: part of Windows 7; on XP and Vista install it from Microsoft, on Windows 10/11 [`NetFx-3.5`](netfx-3.5.md) turns it on;
- **Visual C++ 2008 SP1 runtime**: [`VCRedist-2008`](vcredist-2008.md).

The manifest suggests both. Scoop does not run on XP or Vista, so there this package is a recipe more than an installer: the same file and hash, unpacked by hand with 7-Zip and lessmsi.

## Settings and data

Paint.NET 3.5 has no portable mode: settings go to the registry (`HKCU\Software\Paint.NET`), outside Scoop. Plugins go into the `Effects` and `FileTypes` folders next to the exe, which are persisted. Its update check offers Paint.NET 5, which does not run on XP or Vista: turn it off in *Settings*. `scoop update` stops while it runs.

[All packages](../../README.md#packages)
