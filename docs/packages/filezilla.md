# FileZilla

| | |
|---|---|
| Manifest | [`bucket/FileZilla.json`](../../bucket/FileZilla.json) |
| Upstream | [filezilla-project.org](https://filezilla-project.org) (Tim Kosse, GPL-2.0-or-later) |
| Install | `scoop install gesu/FileZilla` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=FileZilla) (`unigetui://package?manager=scoop&source=gesu&id=FileZilla`) |

[FileZilla](https://filezilla-project.org) Client: an FTP, FTPS and SFTP client with local and remote panes, a site manager, a transfer queue, directory comparison and synchronized browsing.

## Where the file comes from

FileZilla's author asks package managers not to download from `filezilla-project.org`: the load on its servers is the reason given, and Scoop's Extras bucket removed its download URLs after [issue #9179](https://github.com/ScoopInstaller/Extras/issues/9179). This package does what Extras does now: it downloads Chocolatey's FileZilla package (`filezilla.<version>.nupkg` from `packages.chocolatey.org`), which carries the official installers for 32- and 64-bit Windows, and unpacks the one for this machine. Chocolatey's `legal\VERIFICATION.txt` lists the SHA-512 of both installers as filezilla-project.org gives them; for 3.72.1 they match the files in the package. The package hash is Chocolatey's file; autoupdate follows Chocolatey's feed and hashes the download.

These are the plain installers (`FileZilla_<version>_win64-setup.exe`), not the bundle with third-party offers. There is no ARM64 build. FileZilla Pro and FileZilla Server are other programs.

## Portable settings

The NSIS installer is unpacked with 7-Zip, not run. An `fzdefaults.xml` written next to `filezilla.exe` tells FileZilla to keep its config (`sitemanager.xml`, `filezilla.xml`, `queue.sqlite3`) in `data\config` and its cache in `data\cache`, and turns its update check off; `data` is in `persist`, so sites and settings survive updates. Saved passwords are in the site manager; protect them with a master password (*Edit > Settings > Interface > Passwords*).

A FileZilla installed before keeps its settings in `%APPDATA%\FileZilla`. To take them over, close FileZilla and copy them once:

```cmd
robocopy "%APPDATA%\FileZilla" "%USERPROFILE%\scoop\persist\FileZilla\data\config" /E
```

```powershell
robocopy "$env:APPDATA\FileZilla" "$env:USERPROFILE\scoop\persist\FileZilla\data\config" /E
```

*Scoop Apps* gets **FileZilla**; `filezilla` is also a command. `scoop update` and `scoop uninstall` stop while FileZilla runs.

## Conflicts

Scoop's Extras bucket has [`filezilla`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/filezilla.json): the same package and layout; Scoop treats them as the same app.

[All packages](../../README.md#packages)
