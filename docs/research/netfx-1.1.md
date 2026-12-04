# .NET Framework 1.1 on current Windows

Research for a possible `NetFx-1.1` package, done on 5 December 2026 after the user removed Chocolatey's `dotnet1.1` record. **Decision: no package for now.** This page keeps what was found, so the question does not have to be researched again.

## Support

Microsoft does not support .NET Framework 1.1 on Windows 7 and later, and says it cannot be installed by hand on Windows 8 and later "from a CD or download center" ([Run .NET Framework 1.1 apps on Windows 8 … Windows 11](https://learn.microsoft.com/dotnet/framework/install/run-net-framework-1-1-apps); [KB2489698](https://learn.microsoft.com/previous-versions/troubleshoot/windows-client/dotnet-framework-1dot1-not-supported) for Windows 7). Its advice is to run 1.1 programs on .NET Framework 3.5 SP1, which includes 2.0, the next release, and is an optional Windows feature (*Turn Windows features on or off*).

In practice the 1.1 setup can still be pushed through: Chocolatey's `dotnet1.1` package does it by unpacking `dotnetfx.exe` and running `msiexec /i netfx.msi /quiet` directly, skipping the setup's own version check. On the user's Windows 11 (26100) that left *Microsoft .NET Framework 1.1* (1.1.4322) in the installed list.

## Downloads

Microsoft no longer serves the files:

| File | Microsoft URL | Status (5 Dec 2026) |
|---|---|---|
| `dotnetfx.exe` (1.1 RTM) | `download.microsoft.com/download/a/a/c/aac39226-…/dotnetfx.exe` | HTTP 400 |
| `NDP1.1sp1-KB867460-X86.exe` (SP1) | `download.microsoft.com/download/8/b/4/8b4addd8-…/NDP1.1sp1-KB867460-X86.exe` | HTTP 404 |

Copies on the Internet Archive, uploaded by users, not by Microsoft:

| File | Where | SHA-256 | Signed by |
|---|---|---|---|
| `dotnetfx.exe`, 24,265,736 bytes | [archive.org/details/dotnetfx_202102](https://archive.org/details/dotnetfx_202102) (also inside the zip below); what Chocolatey's `dotnet1.1` uses | `ba0e58ec93f2ffd54fc7c627eeca9502e11ab3c6fc85dcbeff113bd61d995bce` | Microsoft Corporation (Microsoft Code Signing PCA, VeriSign timestamp) |
| `NDP1.1sp1-KB867460-X86.exe`, 10,703,680 bytes | `Microsoft .NET Framework 1.1.zip` in [archive.org/details/microsoft-.-net-framework-1.1_202412](https://archive.org/details/microsoft-.-net-framework-1.1_202412) | `2c0a35409ff0873cfa28b70b8224e9aca2362241c1f0ed6f622fef8d4722fd9a` | Microsoft Corporation |

The signer was read from each file's Authenticode certificates; the signatures themselves were not verified cryptographically (no working tool in the research environment), so a package would have to check them on Windows (`Get-AuthenticodeSignature`). `dotnetfx.exe` holds `install.exe`, `netfx.msi`, `netfx1.cab` and Windows Installer 2.0 (`InstMsi*.exe`).

SP1 was followed by security updates for 1.1 SP1 up to at least MS10-041 ([KB979906](https://support.microsoft.com/kb/981343), June 2010); none of them was looked for on mirrors.

## What a package would take

1. Download both files from archive.org (no Microsoft source left), check their hashes and, on install, that both are signed by Microsoft Corporation.
2. Unpack `dotnetfx.exe` and run `msiexec /i netfx.msi /qn /norestart`, as Chocolatey does; then SP1 (`/q /norestart`, untested on Windows 11), then any later security updates that can be found.
3. Detect it under `HKLM\SOFTWARE\Microsoft\NET Framework Setup\NDP\v1.1.4322` (`Install`, `SP`), global only.
4. Warn in the notes that Microsoft does not support it on Windows 8 and later and that it gets no fixes; point to .NET Framework 3.5 first.

[Back to the README](../../README.md)
