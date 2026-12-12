# AMAZING Online: installer, updater, launcher and service

Research behind a possible `Amazing-Online` package, done on 12 December 2026. The installer, the updater, the launcher and the service were downloaded from the project's own servers, hashed and decompiled with [ILSpy](https://github.com/icsharpcode/ILSpy) (`ilspycmd` 8.2). Nothing was run on Windows. No package was made yet: see [Open questions](#open-questions).

## The project

[AMAZING RolePlay](https://amazing-rp.ru/) is a Russian online role-play game on a *Criminal Russia* (CRMP) client, itself based on GTA: San Andreas. Closed source, free to play, Windows only (Windows 10, 15 GB free space). The site is behind a JavaScript DDoS check, so plain `curl` sees only the challenge page.

Name: the site's title says *AMAZING RolePlay*, while the installer links `https://amazing-online.com/`, the launcher's window resources say *AmazingOnline* and its links go to `amazing-online.com` (news, licence, privacy policy). `Amazing-Online` looks like the current project name; `Amazing-RolePlay` and `Amazing-RP` are the alternatives. amazing-online.com itself was not opened.

The game is also distributed through VK Play (the updater's `--vkplay` flag). That path is not considered: the bucket avoids VK.

## Layers

| Layer | File | Who downloads it | Version |
|---|---|---|---|
| Installer | `AmazingSetup.exe` | the user, from the site | 1.0.0.0, never changes |
| Updater | `AmazingUpdater.exe` | inside the installer; also embedded in the launcher | 1.0.0.0 |
| Launcher | `update_<ID>.zip` | the updater | build ID from the API (1096) |
| Service | `<hash>.zip` | the launcher, through `AmazingServiceUpdater.exe` | service ID from the API (64) |
| Game | ~15 GB | the launcher, over BitTorrent | — |

## Installer

- URL: <https://large.delivery-amazing.com/launcher/AmazingSetup.exe> (every "play" button on the site).
- 7,391,680 bytes, `Last-Modified: Wed, 24 Jun 2026 13:26:33 GMT`, ETag `"6a3bdb09-70c9c0"`.
- SHA-256 `2f18a8a618f2847e512c9eef6bf123477c566d0a7739aed02d5cbab23739889a`.
- NSIS 3.11 Unicode, `requireAdministrator`; version info `AmazingSetup` 1.0.0.0, "Amazing Launcher setup", company AMAZING.
- 7-Zip unpacks it: `AmazingUpdater.exe`, `icon.ico`, the .NET 4.6, 4.7.2 and 4.8 web installers (`NDP46-KB3045560-Web.exe`, `NDP472-KB4054531-Web.exe`, `ndp48-web.exe`) and loose `mscorlib.dll`, `mscoreei.dll`, `mscorrc.dll`, plus the `UserInfo` and `nsExec` plug-ins.

## Updater

`AmazingUpdater.exe`: .NET Framework 4.5.2, WPF, `asInvoker`, about 1,100 lines, not obfuscated. Copyright "Snegirev Maxim © 2024" (GitHub [Drygok](https://github.com/Drygok)).

1. Asks `GET https://trinity.api-amazing.com/russia/launcher/updater` (fallback `https://trinity-fb201.api-amazing.com/russia/launcher/updater`), User-Agent `AmazingLauncher`. Answer on 12 Dec 2026:

   ```json
   {"code":"OK","response":{"url":"http://load.delivery-amazing.com/launcher/builds/update_1096.zip","ID":1096}}
   ```

   A request to `…/russia/launcher` without the method answers `200` with an empty body.
2. Keeps `Path` (its own folder) and `CurrentVersion` (the build ID) in `HKCU\Software\Amazing\Launcher`. Started from another folder, it asks "use this location by default?", and on yes stores the new `Path` and deletes `CurrentVersion`, so the launcher is downloaded again.
3. Everything goes next to itself: `AmazingLauncher\` (the launcher), `temp.aggupdater` (the downloaded zip), `logs.log`.
4. On a newer build (or a missing `AmazingLauncher\AmazingLauncher.exe`) it downloads the zip, kills `AmazingLauncher` processes, **deletes `AmazingLauncher\` recursively**, extracts the zip into it and stores the new `CurrentVersion`.
5. Starts `AmazingLauncher\AmazingLauncher.exe -u` (working folder `AmazingLauncher\`), passing on arguments that contain `++`.

Flags: `--nu` (seen, not traced), `--vkplay` (skips the location prompt when started by VK Play).

## Launcher

- URL: `https://load.delivery-amazing.com/launcher/builds/update_<ID>.zip`; the API gives `http://`, HTTPS works too.
- Build 1096: 45,599,057 bytes, SHA-256 `7c6eb56a37c11cfc397fbc26821e541b3f8deeded7718afab4f225f29ef74279`, 111 files: `AmazingLauncher.exe` (48 MB, dated 7 Oct 2026), `AmazingHelper.exe`, `MonoTorrent.dll`, `Mono.Nat.dll`, `Newtonsoft.Json.dll` and .NET Standard facades. No upstream hash.
- .NET Framework 4.7.2, WPF, `asInvoker`; heavily obfuscated (type and member names, calls through a delegate table), strings in clear.

What the code shows:

- **Without `-u`** it starts `AmazingUpdater.exe` from the registry `Path` folder and exits; with no updater there it opens `https://amazing-online.com/start` and exits. With `-u` it runs and kills older `AmazingUpdater` processes.
- It carries `AmazingUpdater.exe` and `AmazingServiceUpdater.exe` as embedded resources and writes them into the registry `Path` folder whenever the files there differ. With `Path` unset the target is `\AmazingUpdater.exe` on the current drive (the write is wrapped in `catch`; not tested).
- Settings in the registry: `HKCU\Software\Amazing\Launcher\Settings` (`GamePath`, `SettingsPath`, `SelectedGraphQuality`, …) and `HKCU\Software\Amazing\Russia\Nicknames`.
- Game settings inside the game folder: `amazing\amz_mp.cfg`, `amz_cr.json`, `cws_settings.json`, `display_settings.dat`, `flymode_settings.json`, `fpv_settings.json`. The site says an existing *Criminal Russia* folder can be chosen in the settings.
- The game is downloaded over BitTorrent (MonoTorrent) with UPnP/NAT-PMP port mapping (Mono.Nat), so the launcher likely seeds.
- Tracking: `…/russia/tracking/status.launcher.start`, `status.game.start`, `status.game.downloaded`.
- Before the game starts (four code paths, likely one per project or server) it checks the Windows service `AmazingService` and, when it is not running, starts `AmazingServiceUpdater.exe -s` **elevated** (`runas`, a UAC prompt).

Other hosts in the code: `test.trinity.api-amazing.com`, `test.criminal-russia.com` (test servers), `trinity-fb101.api-amazing.com` (a second fallback for the service).

## Service

`AmazingServiceUpdater.exe` itself has no URL: it lives only inside the launcher (an embedded resource that ILSpy and dnfile did not extract). What it installs does:

1. `GET https://trinity.api-amazing.com/russia/launcher/service/updater` (fallbacks `trinity-fb101` and `trinity-fb201`) answered on 12 Dec 2026:

   ```json
   {"code":"OK","response":{"url":"https://load-launcher.delivery-amazing.com/updates-service/d728d31d05.zip","ID":64}}
   ```

   The file name is a hash, not the ID, so the URL can only come from the API.
2. The zip: 12,353,938 bytes, SHA-256 `afa08a56e482028c24af1dd3d66872039186365481b3aef452149c52eb4abbd9`, files dated 15 Dec 2025:

   | File | Size |
   |---|---|
   | `AmazingService.exe` | 9,740,576 |
   | `AmazingNotifier.exe` | 4,434,560 |
   | `System.Management.Automation.dll` | 1,598,464 |
   | `Newtonsoft.Json.dll` | 711,952 |
   | `Microsoft.Management.Infrastructure.Native.dll` | 66,048 |
   | `Microsoft.Management.Infrastructure.dll` | 46,080 |
   | `test.txt` | 17 (a date and a time) |

`AmazingService.exe` (.NET 4.7.2) is obfuscated harder than the launcher: its strings are encrypted. What can still be seen:

- It is a Windows service (`ServiceBase`, `ServiceInstaller`), so it runs as SYSTEM unless the installer says otherwise.
- It talks to `https://trinity.api-amazing.com/russia/launcher/service` (fallback `trinity-fb201`), so the server can give it work or updates.
- It hosts PowerShell in process (`System.Management.Automation`, a `PowerShell` object built in two places); the scripts are encrypted, no cmdlet name is in clear.
- It starts processes in the user's session (`OpenProcessToken`, `CreateProcessAsUser`), most likely `AmazingNotifier.exe`.

What the service is for (anti-cheat, game protection or something else) cannot be told from the code without decrypting its strings.

## Package options

**A. The launcher zip, without the updater** (preferred if a package is made):

- `url` `https://load.delivery-amazing.com/launcher/builds/update_$version.zip`, `checkver` from the API JSON (`$.response.ID`), hash computed by Excavator.
- A micro-launcher `Amazing-Online.cmd`, written in `pre_install`, that sets `HKCU\Software\Amazing\Launcher\Path` to `%USERPROFILE%\scoop\apps\Amazing-Online\current` and starts `AmazingLauncher.exe -u`; the Scoop Apps shortcut points at it.
- The game outside `scoop\apps`: its own folder, or `%USERPROFILE%\scoop\persist\Amazing-Online\game`.
- `notes`: settings in the registry (not persisted), BitTorrent seeding, the UAC prompt and the SYSTEM service; `pre_uninstall` checks `AmazingLauncher`, `AmazingHelper` and `AmazingService` and explains `sc stop AmazingService` and `sc delete AmazingService`.

**B. The updater with `AmazingLauncher\` in `persist`**: rejected. The version stays 1.0.0.0 and the updater deletes the persisted folder on every launcher update.

Either way the heaviest parts (the SYSTEM service, the 15 GB game, the registry settings) stay outside Scoop.

## Open questions

- What `AmazingService` does: decrypt its strings, or watch it on a Windows test machine (Process Monitor, its PowerShell activity, its traffic).
- On Windows: whether the launcher runs with `-u` and no updater, and where it writes the embedded updater when `Path` is unset.
- Open amazing-online.com and settle the package name.
- Whether Main, Extras or another bucket has a package (not checked on scoop.sh).
- Mirrors: none found.

[Back to Research](README.md)
