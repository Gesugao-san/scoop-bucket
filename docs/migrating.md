# Moving from a standalone install to Scoop

**English** | [Русский](migrating.ru.md)

How to replace a copy of a program installed with its own installer (or unpacked by hand) with the package from this bucket, keeping its settings and data, and removing the old copy with [Bulk Crap Uninstaller](packages/bulk-crap-uninstaller.md) (BCU).

Why bother: a program from Scoop updates with `scoop update` (or in one list in UniGetUI) instead of its own updater, and `scoop uninstall` removes it cleanly. Why BCU rather than *Settings > Apps*: it shows where the old copy lives, offers a restore point, and after the vendor's uninstaller has run it looks for what was left behind (folders, registry keys, shortcuts) and rates how sure it is that each item belongs to the program.

Do not install the Scoop package next to the old copy and sort it out later. Many packages here stop on install when they find a copy installed without Scoop (see [Programs installed outside Scoop](conventions.md#programs-installed-outside-scoop)); two copies of one program can also fight over a service, a port, file associations or autostart, and you end up starting the old one from an old shortcut without noticing.

## 1. Find out where the data goes

Open the package's page in [`packages/`](packages/README.md) (or its notes: `scoop info gesu/<Package>`). It says where the Scoop copy keeps its settings and data. There are three cases:

| Scoop copy keeps data | Examples | What to do with the old data |
|---|---|---|
| In the same place in your profile as the standalone copy (`%APPDATA%\...`, `%LOCALAPPDATA%\...`, the registry under `HKCU\Software\...`) | `Tixati`, `Fopnu`, `DarkMX`, `Horizon-Launcher`, `KSP-Retooled-Launcher`, `RustDesk`, `RustDesk-Service`, `Kontur-Talk`, `TinyWall` (`%ProgramData%\TinyWall`) | Nothing: keep it when uninstalling, and the Scoop copy picks it up |
| In Scoop's persist folder, and the package copies the old data there itself on install | `Halloy` (from `%APPDATA%\halloy`), `KeePassXC` (from `%APPDATA%\KeePassXC` and `%LOCALAPPDATA%\KeePassXC`), `KeePass` (settings from `%APPDATA%\KeePass`), `ShareX` (from `Documents\ShareX` or its `PersonalPath.cfg`, without screenshots), `CopyQ` (from `%APPDATA%\copyq` and `%LOCALAPPDATA%\copyq`), `LocalSend` (from `%APPDATA%\LocalSend`), `RustDesk-Server-Service` (key pair from `RustDesk-Server`) | Keep it when uninstalling; the page or the notes say where it is taken from |
| In Scoop's persist folder, `%USERPROFILE%\scoop\persist\<Package>` (`%ProgramData%\scoop\persist\<Package>` for global packages) | `Bulk-Crap-Uninstaller`, `RustDesk-Server`, most portable packages | Copy it there before installing ([step 4](#4-put-the-data-into-persist)) |
| The package can take over the existing installation | `Radmin-VPN`, `Samsung-Magician`, `Fort-Firewall`, `Portmaster` | No need to uninstall at all: see [Taking over without uninstalling](#taking-over-without-uninstalling) |

The persist folder layout is in the manifest's `persist` field: `"persist": "data"` means `persist\<Package>\data`, and so on. If the page says nothing about data, look at the manifest and at the program's own documentation before going on.

## 2. Back up

1. Close the program, including its tray icon. If it runs as a service, stop it (`services.msc`, or `sc stop <name>` from an elevated shell).
2. Find the old copy's folders: its install folder (BCU shows it in the *Install location* column) and its data folders in `%APPDATA%`, `%LOCALAPPDATA%`, `%ProgramData%` or `%USERPROFILE%\Documents`. Portable programs often keep everything next to their exe.
3. Copy those folders somewhere safe, outside the install folder.
4. If the program keeps settings in the registry, export them:

   ```cmd
   reg export "HKCU\Software\<Vendor>\<Program>" "%USERPROFILE%\Desktop\<Program>-settings.reg"
   ```

   The key name is usually the vendor's or the program's name; `regedit` or `gesu/Total-Registry` helps to find it.

## 3. Uninstall the old copy with BCU

```powershell
scoop install gesu/Bulk-Crap-Uninstaller
```

BCU asks for admin rights on every start.

1. Find the program in the list. BCU lists Scoop apps too (Scoop detection is on by default), so if the program is in Scoop already from another bucket, make sure you pick the copy whose install location is not under `scoop\apps`.
2. Uninstall it with the normal **Uninstall**, not *Uninstall quietly*: the vendor's uninstaller then shows its own window, and many of them have a "remove settings / user data" checkbox. Leave it **unchecked** when you want to keep the data.
3. Let BCU create a restore point when it offers one.
4. When the uninstaller is done, BCU opens **Leftover removal** with what it found. This is the step where data gets lost, so go through the list instead of accepting the preselection:
   - **Uncheck** the data folders and registry keys you found in [step 1](#1-find-out-where-the-data-goes) and want to keep or move: a profile folder the Scoop copy reuses, or one you have not copied to persist yet.
   - Remove the rest: the old install folder, Start menu and desktop shortcuts, the uninstall entry, autostart entries and services that point to the old install folder.
   - The confidence rating is a hint, not permission: even *Very good* can be wrong when programs share a vendor folder. Leave anything you do not recognise.
   - When BCU asks whether to back up the registry keys it removes, say yes. Files and folders go to the Recycle Bin unless it is turned off or full.

   BCU does not remember the list once the window is closed, so if you close it early, run *Tools > Clean up "Program Files" folders* later for the install folder, or delete the rest by hand.
5. Restart if the uninstaller asks you to.

## 4. Put the data into persist

Only for packages that keep data in persist. Copy the data **before** `scoop install`: when the persist folder already has a file or folder that the manifest persists, Scoop keeps it and links it into the app instead of creating a new one. Copying into persist afterwards may not reach the copy the program reads.

For example, for a portable program that kept a `data` folder next to its exe, and a package with `"persist": "data"`, from cmd:

```cmd
robocopy "%USERPROFILE%\Backup\<Program>\data" "%USERPROFILE%\scoop\persist\<Package>\data" /E
```

or from PowerShell:

```powershell
robocopy "$env:USERPROFILE\Backup\<Program>\data" "$env:USERPROFILE\scoop\persist\<Package>\data" /E
```

Use the folder names from the manifest; `<Package>` is the manifest's name as in `bucket/`. Some packages copy their files in from persist on install and back out on update instead of linking them (`Bulk-Crap-Uninstaller` does, for its settings file); for them it works the same.

## 5. Install from Scoop

```powershell
scoop install gesu/<Package>
```

Read the notes Scoop prints. Start the program from the new *Scoop Apps* shortcut in the Start menu and check that the settings and data are there. Then:

- If you exported registry settings and the program came up with defaults, close it and import them: `reg import "%USERPROFILE%\Desktop\<Program>-settings.reg"`.
- Windows Defender Firewall goes by the exe path, so it asks again for the copy in `scoop\apps`. Remove the old rules in `wf.msc` (*Inbound Rules*, sort by *Program*).
- Default apps and "Open with" still point to the old exe if the uninstaller did not clean them up. Packages with file associations ship a `.reg` file for that (see [File associations](conventions.md#file-associations)); otherwise pick the new exe in *Settings > Apps > Default apps*.
- Pinned taskbar icons of the old copy do not move: unpin them and pin the new one.

## 6. Clean up

When the Scoop copy works:

- Delete the data folders the Scoop copy no longer uses (the originals you copied into persist).
- Run BCU again: the old copy should be gone from the list, and the Scoop copy listed once. *Tools > Clean up "Program Files" folders* finds an install folder left behind.
- Keep your backup and BCU's registry backup for a while, in case something turns out to be missing.

If something went wrong, the restore point from [step 3](#3-uninstall-the-old-copy-with-bcu) brings back the old copy's registry and program files, but not your data folders: that is what the backup is for.

## Taking over without uninstalling

Packages that run the vendor's installer or install a driver or service can take over an existing copy: on install they stop with *already installed without Scoop. To let Scoop take over that copy, …*. On 2026-12-02 these were `Radmin-VPN`, `Samsung-Magician`, `PlanetSide-2-LaunchPad`, `WinMX`, `Fort-Firewall`, `Portmaster`, `Npcap` and `UsbDk`. Instead of uninstalling, run in the same PowerShell:

```powershell
$env:GESU_ALLOW_EXISTING = '1'
scoop install gesu/<Package>
Remove-Item Env:GESU_ALLOW_EXISTING
```

Scoop then manages the existing installation, data included, and a later `scoop uninstall` removes it. Other packages that accept `GESU_ALLOW_EXISTING` (`Horizon-Launcher`, `KSP-Retooled-Launcher`, `Pomme`, `Nmap`, `Wireshark`, `zapret-discord-youtube`, `platform-tools`, `Android-CLI`, `YubiKey-Manager`, `KeePass`, `RustDesk`, `RustDesk-Server`, `WebView2-Runtime`, `WebView2-Runtime-Debloated`, `Steam`, `gsudo`; their message says *to keep both copies*) only let both copies exist side by side; that is not a migration, so uninstall the old copy as above. Packages without the override (`NetTime`, `Gale`, `KeePassXC`, `KeePassXC-Beta`, `RustDesk-Service`, `RustDesk-Server-Service`, `Kontur-Talk`, `ShareX`, `CopyQ`, `LocalSend`) cannot be installed while the old copy is there. `Microsoft-Teams` and `Microsoft-Teams-Provisioned` need no variable: Teams is the same MSIX package however it was installed, so they take an existing copy over on their own.

## Moving from the Evergreen WebView2 Runtime

The WebView2 Runtime is the Edge engine that Teams, Office, Windows' widgets and many other apps draw their windows with. Windows normally has the *Evergreen* runtime, which MicrosoftEdgeUpdate installs and updates; [`WebView2-Runtime`](packages/webview2-runtime.md) and [`WebView2-Runtime-Debloated`](packages/webview2-runtime-debloated.md) replace it with a runtime that Scoop updates. This is not a BCU migration: Evergreen stays where it is, and a machine-wide policy makes every app use the Scoop copy instead.

1. Close the apps that use WebView2: Teams, Office, and anything else you can; widgets restart on their own.
2. If [`extras/webview2`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/webview2.json) is installed, remove it: `scoop uninstall webview2`. It sets `WEBVIEW2_BROWSER_EXECUTABLE_FOLDER` for your account, and the install stops while that variable is set, since Microsoft does not document whether the variable or the policy wins. Open a new shell and check that `echo %WEBVIEW2_BROWSER_EXECUTABLE_FOLDER%` prints the name back unexpanded.
3. From an elevated shell, install one of the two (they cannot be installed together):

   ```powershell
   scoop install -g gesu/WebView2-Runtime              # Microsoft's runtime unchanged
   scoop install -g gesu/WebView2-Runtime-Debloated    # without Copilot, telemetry, unused parts and other languages
   ```

   The debloated one keeps `en-US` and the languages of the machine and of the user who runs the install; install it from a shell of the user whose language you need.
4. Open the *WebView2 Runtime* shortcut in Scoop Apps: the machine policy line must show this package's `current` folder and a version. Then start the apps again.
5. Leave the Evergreen runtime installed. Windows 11 treats it as part of Windows and does not support removing it, and Windows Update or app installers bring it back; the policy already keeps apps off it. It stays in Settings > Apps as *Microsoft Edge WebView2 Runtime* and MicrosoftEdgeUpdate keeps updating it until EdgeUpdate is turned off, which is a later step of the [plan](../TODO.md#microsoft-edge-without-edgeupdate).
6. Optional: Evergreen's installer leaves `SetupMetrics\*.pma` in `%ProgramFiles(x86)%\Microsoft\EdgeWebView\Application`. As in Chromium, these files hold the installer's own metrics (install and update results and timings), which the runtime adds to the usage statistics it reports to Microsoft if diagnostic data allows it. They are safe to delete, from an elevated PowerShell, and come back with the next Evergreen update:

   ```powershell
   Remove-Item "${env:ProgramFiles(x86)}\Microsoft\EdgeWebView\Application\SetupMetrics" -Recurse -Force
   ```

   The Scoop packages have no such folder: they are unpacked from a cab, without an installer. `WebView2-Runtime-Debloated` deletes Evergreen's folder itself on every install and update.

To go back, `scoop uninstall -g WebView2-Runtime` (or `-Debloated`): the policy goes, and apps use Evergreen again, if it is still installed. If an app misbehaves with the debloated runtime, switch to the unchanged one before reporting it.

[Back to the docs](README.md)
