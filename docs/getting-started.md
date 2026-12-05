# Getting started with Scoop and UniGetUI

**English** | [Русский](getting-started.ru.md)

For those who have never used a package manager. By the end you will install, update and remove programs with a few clicks, without hunting for installers on websites, and you will be able to use this bucket.

## What this is about

A **package manager** is an app store for programs that are not in an app store. Instead of searching the web for a program, finding the real download button among the fake ones and clicking *Next* five times, you ask the package manager for the program by name, and it downloads the right file from the official source, checks that the file is the expected one (by its hash), and installs it. Later, one command or one click updates every program it installed.

- **[Scoop](https://scoop.sh)** is the package manager. It works from the command line (PowerShell), installs programs into your user folder (`%USERPROFILE%\scoop`) without asking for administrator rights, and adds their commands to the `PATH` without cluttering it.
- **[UniGetUI](https://github.com/Devolutions/UniGetUI)** is a window for package managers: Scoop, WinGet (built into Windows), Chocolatey and others. You search, install, update and remove programs with the mouse; UniGetUI runs the commands for you. You do not have to use it, but it makes everything easier, and it shows the icons this bucket provides.
- A **bucket** is a list of programs Scoop knows how to install, kept in a Git repository. Scoop comes with `main` (mostly command-line tools); `extras` has most desktop programs; this repository is a bucket too, called `gesu` here.
- A **manifest** is one entry in a bucket: a small JSON file that says where to download a program, its hash and how to install it. That is all `bucket/*.json` in this repository is.

The rest of this page is in order: install UniGetUI, install Scoop, add buckets, then use them. Every step shows the clicks in UniGetUI and the same thing as a command, for when you want it.

## Before you start

- Windows 10 or 11.
- Download UniGetUI only from the places listed below. `wingetui.com` and `unigetui.com` are **fake sites** run by someone else, as UniGetUI's own README warns.
- **Opening PowerShell:** right-click the Start button and choose *Terminal* (Windows 11) or *Windows PowerShell* (Windows 10). Do **not** pick the *(Admin)* item unless a step says so: Scoop refuses to install from an administrator shell by default. To paste a command, copy it here and right-click in the window (or `Ctrl+V`), then press `Enter`.

## 1. Install UniGetUI

Pick one:

- **WinGet** (already on Windows 10 and 11): open PowerShell and run

  ```powershell
  winget install --exact --id Devolutions.UniGetUI --source winget
  ```

- **Microsoft Store:** search for *UniGetUI*.
- **Installer:** `UniGetUI.Installer.x64.exe` (or `...arm64.exe` for ARM PCs) from the [latest release](https://github.com/Devolutions/UniGetUI/releases/latest) on GitHub.

Then start UniGetUI from the Start menu. It opens on *Discover Packages*; the left menu has *Software Updates*, *Installed Packages*, *Package Bundles*, *Package Managers* and *Settings*.

Once Scoop is set up, UniGetUI can also be installed with Scoop (`scoop install extras/unigetui`), and then it updates like any other Scoop program. Either way it has its own updater too.

## 2. Install Scoop

UniGetUI does not install programs by itself: it drives the package managers on your computer. Scoop has to be installed once.

**In UniGetUI:** *Package Managers* > *Scoop*. If Scoop is shown as *Not found*, click *Install Scoop*.

**Or in PowerShell** (not as administrator), the two commands from [Scoop's README](https://github.com/ScoopInstaller/Scoop#installation):

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
```

The first one allows PowerShell to run scripts for your user (Windows blocks them by default); it is needed once. The second downloads and runs Scoop's installer. When it finishes, check:

```powershell
scoop --version
```

Adding buckets needs Git, and Scoop's Git comes as a 7-Zip archive, so install both now, with aria2, which lets Scoop download over several connections:

```powershell
scoop install 7zip git aria2
```

If UniGetUI was open, restart it so it finds Scoop.

## 3. Add buckets

`main` is already there. Add `extras` (most desktop programs live there, not in `main`) and this bucket:

**In UniGetUI:** *Package Managers* > *Scoop* > *Manage Scoop sources* > *Add source*. For `extras`, pick it from the list. For this bucket, keep *Other*, type `gesu` as *Source name* and `https://github.com/Gesugao-san/scoop-bucket` as *Source URL*, then *Add*.

**Or in PowerShell:**

```powershell
scoop bucket add extras
scoop bucket add gesu https://github.com/Gesugao-san/scoop-bucket
```

`gesu` is only a local name; any other works, but the commands in this bucket's documentation use `gesu`. Well-known buckets (`extras`, `games`, `versions`, `nirsoft`, `java` and others) are added by name alone; others need the URL. Add only buckets you trust: a bucket decides what gets downloaded and run on your computer.

## 4. Install a program

**In UniGetUI:** *Discover Packages*, type the name, and look at the *Source* column: the same program can come from WinGet and from several Scoop buckets. `Scoop: gesu` means this bucket. Click the program for its details (description, homepage, license, version), then *Install*. The progress is shown at the bottom; the finished program is in the Start menu under **Scoop Apps**.

**Or in PowerShell:**

```powershell
scoop search halloy          # which buckets have it
scoop install gesu/Halloy    # bucket/program: install from this bucket
```

**Or from a link:** every [package page](packages/README.md) of this bucket has a *UniGetUI* line with an **Open in UniGetUI** link. Click it: a small page on [gesugao-san.github.io/open](https://github.com/Gesugao-san/open) turns it into the app link `unigetui://package?manager=scoop&source=gesu&id=Halloy`, the browser asks whether to open UniGetUI, and UniGetUI opens with that package's details; you install it from there. The `unigetui://` link is shown next to it too: paste it into *Run* (`Win+R`) or the address bar if you prefer. The link only finds the package once this bucket is added (step 3), and needs a UniGetUI version that knows these links; an older one does nothing with it. GitHub does not make `unigetui://` links clickable, which is why the page in between exists.

Without `bucket/`, Scoop takes the first bucket that has a program with that name. Read what Scoop prints at the end: the *Notes* tell you where settings are kept and what to do next.

Packages marked `-g` in this bucket's list install for all users and need an administrator shell: open PowerShell with *(Admin)* for them and run `scoop install -g gesu/<Package>`.

## 5. Keep programs up to date

This is what a package manager is really for.

**In UniGetUI:** *Software Updates* lists everything that has a new version, from every package manager. Select all and click *Update*, or update one by one. In *Settings* you can let UniGetUI check and install updates on a schedule; its tray icon shows how many are waiting. A program you do not want to update can be skipped or ignored from its right-click menu.

**Or in PowerShell:**

```powershell
scoop update      # refresh Scoop and the bucket lists (run this first)
scoop status      # what can be updated
scoop update *    # update everything
```

Scoop keeps the previous version of each program after an update. `scoop cleanup *` removes the old versions to free space.

Close a program before updating it: Windows does not let Scoop replace files of a running program. Some packages in this bucket check that themselves and tell you.

## 6. Remove a program

**In UniGetUI:** *Installed Packages*, find the program, *Uninstall*.

**Or in PowerShell:**

```powershell
scoop uninstall Halloy
```

Settings and data that the package keeps in Scoop's `persist` folder stay, so a reinstall picks them up. `scoop uninstall -p Halloy` removes them too.

## Where things are

| What | Where |
|---|---|
| Programs | `%USERPROFILE%\scoop\apps\<Program>\current` (`current` always points to the installed version) |
| Their settings and data | `%USERPROFILE%\scoop\persist\<Program>`, for most portable programs; each package's page says where its data goes |
| Start menu shortcuts | *Scoop Apps* folder in the Start menu |
| Downloaded files | `%USERPROFILE%\scoop\cache` (`scoop cache rm *` empties it) |
| Buckets | `%USERPROFILE%\scoop\buckets` |
| Programs installed with `-g` | the same folders under `%ProgramData%\scoop` |

## Commands to remember

| Command | Does |
|---|---|
| `scoop search <name>` | Finds a program in the added buckets |
| `scoop info <bucket>/<program>` | Shows a program's description, version, website and notes |
| `scoop install <bucket>/<program>` | Installs it |
| `scoop list` | Lists what Scoop has installed |
| `scoop update` then `scoop update *` | Updates Scoop, the buckets, then every program |
| `scoop status` | Shows what can be updated |
| `scoop uninstall <program>` | Removes a program, keeping its data |
| `scoop cleanup *` | Removes old versions |
| `scoop bucket list` | Lists added buckets |
| `scoop checkup` | Looks for common problems and says how to fix them |

`scoop help <command>` explains any command.

## When something goes wrong

- ***running scripts is disabled on this system*** when you run `scoop`: the first command of [step 2](#2-install-scoop) was not run, or was run for another user. Run it again.
- ***Running the installer as administrator is disabled by default***: you opened PowerShell as administrator. Close it and open a regular one.
- ***Git is required for buckets*** when adding a bucket: run `scoop install 7zip git`.
- **A program does not show up in UniGetUI:** its bucket is not added ([step 3](#3-add-buckets)), or UniGetUI has not refreshed yet: reload the page or restart UniGetUI.
- **Download fails:** the source may be blocked or down. Try again later; for some programs this bucket has [mirrors](mirrors.md).
- **`scoop update` fails for this bucket** with a Git error: see the warning in [Usage](../README.md#usage).
- **You already have the program installed the usual way:** most packages here stop instead of installing a second copy. [Moving from a standalone install](migrating.md) explains how to switch and keep your settings.

[Back to the docs](README.md)
