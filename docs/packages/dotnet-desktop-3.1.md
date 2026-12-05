# DotNet-Desktop-3.1

| | |
|---|---|
| Manifest | [`bucket/DotNet-Desktop-3.1.json`](../../bucket/DotNet-Desktop-3.1.json) |
| Upstream | [dotnet.microsoft.com](https://dotnet.microsoft.com/download/dotnet/3.1) ([dotnet/runtime](https://github.com/dotnet/runtime), MIT) |
| Install | `scoop install -g gesu/DotNet-Desktop-3.1           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=DotNet-Desktop-3.1) (`unigetui://package?manager=scoop&source=gesu&id=DotNet-Desktop-3.1`) |

.NET Core Desktop Runtime 3.1 at 3.1.32, the last release of the 3.1 line, from Microsoft's official installer. The Desktop Runtime carries the plain .NET runtime too, plus WPF and Windows Forms, so it serves desktop and console programs alike. .NET 3.1 is out of support since 2022-12-13: it gets no security fixes any more, so install it only for programs that need it. Every line installs side by side with the others; [`DotNet-All`](dotnet-all.md) installs them all.

**Global install only** (`scoop install -g`, elevated shell), like the `VCRedist-*` packages: the runtime goes into the machine-wide .NET folders (`%ProgramFiles%\dotnet`, `%ProgramFiles(x86)%\dotnet`), where programs find it without any setting.

| Windows | Installers |
|---|---|
| 64-bit | x64 and x86 (for 32-bit programs) |
| ARM64 | x64 (there is no arm64 build of this line), running emulated, and x86 |
| 32-bit | x86 |

For each one, the installer script looks for the newest `3.1.*` folder in `<dotnet folder>\shared\Microsoft.WindowsDesktop.App` (x64 on ARM64 Windows: `%ProgramFiles%\dotnet\x64`). If it is the same version or newer, Scoop installs nothing for it and only records the package; otherwise it runs the installer with `/install /quiet /norestart` (exit codes as for [`VCRedist-14`](vcredist-14.md)). The installers are deleted from the app folder afterwards; Scoop's cache keeps a copy.

The downloads come from Microsoft's release metadata ([`releases.json`](https://builds.dotnet.microsoft.com/dotnet/release-metadata/3.1/releases.json)), with its SHA-512 hashes. No `checkver`: the line gets no more releases.

`scoop uninstall` leaves the runtime in place, because other programs use it; remove it in *Settings > Apps > Installed apps*.

[All packages](../../README.md#packages)
