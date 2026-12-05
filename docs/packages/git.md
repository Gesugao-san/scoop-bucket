# Git

| | |
|---|---|
| Manifest | [`bucket/Git.json`](../../bucket/Git.json) |
| Upstream | [git-for-windows/git](https://github.com/git-for-windows/git) ([gitforwindows.org](https://gitforwindows.org), GPL-2.0-only) |
| Install | `scoop install gesu/Git` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Git) (`unigetui://package?manager=scoop&source=gesu&id=Git`) |

[Git for Windows](https://gitforwindows.org): Git with Git Bash (a MinGW/MSYS2 shell with the usual Unix tools), Git GUI, gitk, Scalar, Git Credential Manager and GnuPG. Scoop itself uses Git to update its buckets.

Downloads the official **PortableGit** (`PortableGit-<version>-64-bit.7z.exe` or `-arm64.7z.exe`, a self-extracting 7-Zip archive that Scoop unpacks with 7-Zip) from the GitHub release. Autoupdate takes the hashes from the release page, where Git for Windows lists them. Same files and hashes as Scoop's Main bucket ([`git`](https://github.com/ScoopInstaller/Main/blob/master/bucket/git.json), 2.56.1.2 as of December 2026); there is no 32-bit build any more. The manifest follows Main's, with the bucket's own `.reg` templates and conflict check.

## Commands and shortcuts

- `git`, `gitk`, `git-gui`, `scalar`; `bash` and `sh` (Git Bash); `gpg` and its helpers.

*Scoop Apps* gets **Git\Git Bash**, **Git\Git CMD** (both start in your profile folder) and **Git\Git GUI**. `GIT_INSTALL_ROOT` points at the app folder, for tools that look for Git there.

## Settings and data

Your own settings are in `%USERPROFILE%\.gitconfig`, outside Scoop. The system-wide config inside the app (`etc\gitconfig`, `git config --system`) is rewritten by Git instead of edited in place, which would break a persisted hard link; so, as Main does, `pre_uninstall` copies it to `persist\etc\gitconfig` before an update and `pre_install` copies it back into the new version, fixing the version folder in the paths it holds.

## Optional integration

`post_install` writes `.reg` files into the app folder from the bucket's templates in [`scripts/git`](../../scripts/git) (taken from Scoop's Main bucket), pointing at the `current` folder. Import the ones you want once:

```cmd
reg import "%USERPROFILE%\scoop\apps\Git\current\install-context.reg"
reg import "%USERPROFILE%\scoop\apps\Git\current\install-associations.reg"
git config --system credential.helper manager
```

In PowerShell, `%USERPROFILE%` is not expanded (`reg` then fails with *Error opening the file*); use:

```powershell
reg import "$env:USERPROFILE\scoop\apps\Git\current\install-context.reg"
reg import "$env:USERPROFILE\scoop\apps\Git\current\install-associations.reg"
```

The first adds *Open Git Bash here* and *Open Git GUI here* to Explorer's menu, the second opens `.sh` files in Git Bash and associates `.gitconfig`, the third makes Git Credential Manager store your GitHub and other logins in Windows' Credential Manager. `scoop uninstall Git` imports the matching `uninstall-*.reg` files.

## Switching from Main's package

Scoop treats `main/git` and `gesu/Git` as the same app (it ignores the bucket and the case), so one has to go first. Scoop uses Git only to update buckets, so it can be missing for a moment.

```powershell
scoop uninstall git
scoop install gesu/Git
```

On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) warns about another `git` on the `PATH`. Git for Windows installed with its setup (`%ProgramFiles%\Git\cmd`) is on the system `PATH`, which comes before Scoop's shims: it then answers `git`. Uninstall it in *Settings > Apps*, or keep it and ignore this package's `git` command.

[All packages](../../README.md#packages)
