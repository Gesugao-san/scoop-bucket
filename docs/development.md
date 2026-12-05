# Development

How to try changes to this bucket on your own machine before they reach GitHub: a manifest you are writing, a fix from a branch, or the whole bucket from a folder of your own. For what a manifest must contain, follow the [skill for adding a package](../skills/scoop-bucket-add/SKILL.md) and the [conventions](conventions.md).

## Why

- Test a new or changed manifest with Scoop itself before you push it or open a pull request.
- Work offline, or with a branch that is not on GitHub.
- Keep using the bucket's packages while you change them.

## Clone the bucket

Scoop reads buckets as git repositories: `scoop update` runs `git pull` in each, and `scoop bucket add` clones. A downloaded zip of the bucket is not a repository, so clone it:

```powershell
git clone https://github.com/Gesugao-san/scoop-bucket.git "$env:USERPROFILE\repos\scoop-bucket"
```

Git comes with `scoop install git`. The examples below use that folder; any other works.

## Three ways to use your copy

| Way | Changes become visible | Use it for |
|---|---|---|
| [Install a manifest file](#install-a-manifest-file) | At once, from the file | One manifest you are writing |
| [A second bucket from your clone](#a-second-bucket-from-your-clone) | After a commit and `scoop update` | Testing commits next to the published bucket |
| [Your clone as `gesu`](#your-clone-as-gesu) | At once, through a junction | Living on your own version of the bucket |

### Install a manifest file

Scoop installs a manifest from a path or URL as well as from a bucket:

```powershell
scoop install "$env:USERPROFILE\repos\scoop-bucket\bucket\Bun.json"
scoop update -f Bun          # again after each change: reinstall from the same file
```

This is the quickest loop, but the app has no bucket: Scoop records the file path instead. Hooks that find the bucket's shared scripts through `$bucket` (`scripts\common\Find-CommandConflict.ps1` in the conflict checks, the `.reg` templates of `Python-3` and `Python-2`) do not find them then, and skip that step silently. Test those parts from a bucket.

### A second bucket from your clone

```powershell
scoop bucket add gesu-dev "$env:USERPROFILE\repos\scoop-bucket"
scoop install gesu-dev/Bun
```

`scoop bucket add` makes its own clone of your folder in `%USERPROFILE%\scoop\buckets\gesu-dev`, so it sees only what you have **committed**, and only after `scoop update` (which pulls from your folder). Uncommitted edits are not seen; commit them, even on a scratch branch, then `scoop update`. The branch that counts is the one checked out in that clone: switch it with `git -C "$env:USERPROFILE\scoop\buckets\gesu-dev" switch <branch>` after `git -C … fetch`.

Scoop ignores the bucket in app names: `gesu/Bun` and `gesu-dev/Bun` are the same app. Uninstall the one from `gesu` first (`scoop uninstall Bun`; data in `persist` stays), and back again when you are done. Remove the second bucket with `scoop bucket rm gesu-dev`.

### Your clone as `gesu`

To have Scoop read your working folder directly, uncommitted edits included, replace the `gesu` bucket with a junction to it:

```powershell
scoop bucket rm gesu
New-Item -ItemType Junction -Path "$env:USERPROFILE\scoop\buckets\gesu" -Target "$env:USERPROFILE\repos\scoop-bucket"
```

Installed packages keep their bucket name, so `scoop update`, `scoop status` and the hooks work as before, now with your files. `scoop update` also runs `git pull` in your clone: commit or stash your work first, or it may stop with a merge message. To go back to GitHub's bucket:

```powershell
Remove-Item "$env:USERPROFILE\scoop\buckets\gesu"     # removes only the junction, not your clone
scoop bucket add gesu https://github.com/Gesugao-san/scoop-bucket
```

For a global install (`-g`) the same applies to `%ProgramData%\scoop\buckets`, if Scoop keeps a separate global bucket folder on your machine; by default buckets are shared from `%USERPROFILE%\scoop\buckets`.

## Before you commit

Run the bucket's wrappers in [`bin/`](../bin/README.md) from the clone's root, on Windows with Scoop installed:

```powershell
.\bin\formatjson.ps1 Bun          # Scoop's own JSON formatting
.\bin\test.ps1                    # schema and file-style tests (Pester 5, BuildHelpers)
.\bin\checkurls.ps1 Bun           # every download URL answers
.\bin\checkhashes.ps1 Bun         # downloads and compares the hashes
.\bin\checkver.ps1 Bun            # finds the current version
```

Then install, open the Scoop Apps shortcut, `scoop update -f`, and `scoop uninstall` the package, as the [skill](../skills/scoop-bucket-add/SKILL.md#4-testing) describes.

## Traps met so far

- **Archive names.** Scoop unpacks every download whose name ends in an archive extension, even with another extension after it (`.tgz.dl` still counts; see `Test-7zipRequirement` in Scoop's `lib\decompress.ps1`). To keep a file packed, give it a name without one (`#/file.bin`).
- **Case.** Windows ignores case in file names: a micro-launcher `OpenClaw.cmd` written next to npm's `openclaw.cmd` replaces it and then calls itself. Give launchers another name (`<App>-help.cmd`).
- **`break` in a loop.** The bucket stops an install with `error "…"; break`. Inside `foreach`, `break` only leaves the loop and the install goes on; check without a loop, or set a variable and break after it.
- **Architecture hooks.** If `architecture.<arch>` has a `pre_install`, Scoop runs it instead of the top-level one, not as well.
- **Windows PowerShell modules.** The Appx and DISM modules (`Get-AppxPackage`, `Add-AppxPackage`, `Get-WindowsOptionalFeature`) fail in PowerShell 7 on some systems with *Class not registered*. Read the registry instead, or run them through `powershell.exe -EncodedCommand`.
- **`$args`.** It is an automatic variable in PowerShell; use another name for a list of arguments.
- **Updates run the uninstaller.** `scoop update` (also `-f`) runs the old version's `pre_uninstall` and `uninstaller` first, with `$cmd` set to `update`; guard what must happen only on a real uninstall with `if ($cmd -ne 'uninstall') { return }`.

[Back to the docs](README.md)
