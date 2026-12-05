# 7zip

| | |
|---|---|
| Manifest | [`bucket/7zip.json`](../../bucket/7zip.json) |
| Upstream | [ip7z/7zip](https://github.com/ip7z/7zip) ([7-zip.org](https://www.7-zip.org), Igor Pavlov; LGPL-2.1-or-later with BSD parts and the unRAR restriction) |
| Install | `scoop install gesu/7zip` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=7zip) (`unigetui://package?manager=scoop&source=gesu&id=7zip`) |

[7-Zip](https://www.7-zip.org): the file archiver with its own 7z format and high compression, which also packs zip, tar, gzip, bzip2, xz, zstd and wim and unpacks many more (rar, iso, cab, msi, vhd, dmg and others). Scoop itself uses 7-Zip to unpack most downloads, and installs it on its own when a package needs it.

**The name is `7zip`**, not `7-Zip`: Scoop looks for its 7-Zip helper as an installed app called `7zip`, so under another name it would install Main's copy next to this one.

Downloads Igor Pavlov's official builds from the [ip7z/7zip](https://github.com/ip7z/7zip) GitHub releases, the same files as on 7-zip.org: the MSI for x64 and x86, unpacked with lessmsi, and for ARM64 the installer exe, which is a 7-Zip archive. The ARM64 install unpacks it with `7zr.exe` from the same release, downloaded and hash-checked with it; Scoop's Main bucket downloads `7zr.exe` at install time instead, without a hash. Same files and hashes as Main ([`7zip`](https://github.com/ScoopInstaller/Main/blob/master/bucket/7zip.json), 26.06 as of December 2026). Igor Pavlov publishes no hash files; autoupdate hashes the downloads.

## Commands and shortcuts

- `7z`: the command-line archiver; `7zG`: its dialog version; `7zFM`: the File Manager.

*Scoop Apps* gets **7-Zip\7-Zip File Manager** and **7-Zip\7-Zip Help**.

## Explorer menu

The 7-Zip entries in Explorer's context menu (*7-Zip > Extract here*, *Add to archive*) need registry entries for `7-zip.dll`. `post_install` writes `install-context.reg` and `uninstall-context.reg` into the app folder from the bucket's templates in [`scripts/7zip`](../../scripts/7zip) (taken from Scoop's Main bucket), pointing at the `current` folder; import the first once:

```cmd
reg import "%USERPROFILE%\scoop\apps\7zip\current\install-context.reg"
```

In PowerShell, `%USERPROFILE%` is not expanded (`reg` then fails with *Error opening the file*); use:

```powershell
reg import "$env:USERPROFILE\scoop\apps\7zip\current\install-context.reg"
```

(global install: `%ProgramData%\scoop\apps\7zip\current`, and the entries go to `HKLM`). `scoop uninstall 7zip` imports `uninstall-context.reg`. Explorer keeps `7-zip.dll` loaded while it runs: if Scoop cannot delete it on update or uninstall, restart Explorer (`Stop-Process -Name explorer`) and try again.

## Settings and data

7-Zip keeps its settings in `HKCU\Software\7-Zip`, outside Scoop. `Codecs` and `Formats` (plugin folders for extra codecs and formats) are in `persist`.

## Switching from Main's package

Scoop treats `main/7zip` and `gesu/7zip` as the same app (it ignores the bucket and the case), so one has to go first. Switch 7-Zip before other packages: Scoop needs it to unpack them, and installs Main's again if it is missing at that moment; this package itself is an MSI, which Scoop unpacks without 7-Zip.

```powershell
scoop uninstall 7zip
scoop install gesu/7zip
```

On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) warns about other `7z` copies on the `PATH`, such as 7-Zip installed with its setup (which does not add itself to the `PATH`) or NanaZip.

[All packages](../../README.md#packages)
