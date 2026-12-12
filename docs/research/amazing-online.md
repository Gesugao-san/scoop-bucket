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

![Distribution chain](images/amazing-online-distribution.svg)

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

No standalone download URL for `AmazingServiceUpdater.exe` has been established. It is embedded in the launcher; the later byte-level analysis recovered it without running the launcher. What it installs has a separate download API:

1. `GET https://trinity.api-amazing.com/russia/launcher/service/updater` (fallbacks `trinity-fb101` and `trinity-fb201`) answered on 12 Dec 2026:

   ```json
   {"code":"OK","response":{"url":"https://load-launcher.delivery-amazing.com/updates-service/d728d31d05.zip","ID":64}}
   ```

   The opaque filename is not the ID; obtain the URL from the API.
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

### Follow-up: static analysis (12 Dec 2026)

The follow-up used the original installer, launcher build 1096 and service build 64 supplied by the maintainer, plus the executables recovered from the launcher. PE headers, embedded file boundaries, .NET metadata tables, user strings and available IL were inspected. No executable was run. This is partial static analysis, not a complete decompilation or a malware verdict. The file hashes and ZIP CRC checks were independently repeated during documentation; both archives passed their CRC checks.

#### Embedded updater executables

Both executables were recovered by byte-level extraction from `AmazingLauncher.exe` in `update_1096.zip` (offsets are specific to build 1096). The earlier ILSpy/dnfile extraction attempt did not recover them.

| File | Offset (hex) | Length (bytes) | SHA-256 |
|---|---|---:|---|
| `AmazingServiceUpdater.exe` | `0x1026B52` | 3,475,952 | `31cd0e441a8e319b809c994df6aae7894b4e5d2076d5667b2514c6c0db675447` |
| `AmazingUpdater.exe` | `0x1377547` | 727,368 | `731404af809e6b17d9ff5d8929e8c7169d6a0da0e9af016c32aa974a7ef84543` |

The recovered service updater is PE32 (x86), .NET Framework 4.7.2, with an Authenticode certificate block. The earlier analysis found that the resource lengths and certificate boundaries agreed with the extracted sizes. A certificate block is not by itself proof of a trusted signature. Do not reuse the offsets blindly in future builds.

Reproduction (Python, run from the directory containing the original archive; does not execute the recovered files):

```python
from zipfile import ZipFile
from pathlib import Path
from hashlib import sha256

with ZipFile("update_1096.zip") as archive:
  launcher = archive.read("AmazingLauncher.exe")

# Offsets and lengths specific to launcher build 1096.
resources = {
  "AmazingServiceUpdater.exe": (0x1026B52, 0x3509F0),
  "AmazingUpdater.exe": (0x1377547, 0xB1948),
}

for name, (offset, size) in resources.items():
  data = launcher[offset:offset + size]
  assert len(data) == size and data.startswith(b"MZ")
  Path(name).write_bytes(data)
  print(name, len(data), sha256(data).hexdigest())
```

Four candidate paths returned HTTP 404 to HEAD requests on 12 Dec 2026: `/launcher/AmazingServiceUpdater.exe` on `large.delivery-amazing.com`, `load.delivery-amazing.com`, `launcher.delivery-amazing.com` and `master.delivery-amazing.com`. This does not prove that no separate URL exists.

#### Service update API and archive

All three endpoints returned the same JSON for a GET with User-Agent `AmazingLauncher` on 12 Dec 2026 (maintainer's PowerShell transcript):

- <https://trinity.api-amazing.com/russia/launcher/service/updater>
- <https://trinity-fb101.api-amazing.com/russia/launcher/service/updater>
- <https://trinity-fb201.api-amazing.com/russia/launcher/service/updater>

```json
{"code":"OK","response":{"url":"https://load-launcher.delivery-amazing.com/updates-service/d728d31d05.zip","ID":64}}
```

Reproduce the read-only version query:

```powershell
curl.exe -fsS -A "AmazingLauncher" "https://trinity.api-amazing.com/russia/launcher/service/updater"
```

The opaque archive name is not the build ID; its derivation is unknown. A potential Scoop checkver must obtain both the ID and URL from the API, rather than substitute the ID into the filename. The ZIP contains no `.sys`, `.inf` or `.cat` files. This is not proof that the service cannot download or install additional components later.

Service updater strings include `C:\AmazingService\logs`, `C:\AmazingService\logs\updater.log`, `temp.aggsupdater`, `_old`, `DownloadUpdateDataString`, `DownloadFile` and `ServiceController`. These are leads for understanding the updater's filesystem, backup and service-management behaviour; complete update and rollback semantics have not been traced.

#### File identity and signing

| File | SHA-256 | MD5 |
|---|---|---|
| `AmazingService.exe` | `7503585d7a655f4fa6dfd3369813492ad0548c35c194e4d9f7d64232c8e89829` | `c080bef3bd33ee0db08b791d2b8b697a` |
| `AmazingNotifier.exe` | `580f01ad8f0c21f0350a41f673bd4ab8abf6f59afb868e61870676a540c734a2` | `3e17ff179e080bda6d232f6b89a92fe1` |

Earlier static signature analysis reported Authenticode certificates on both EXEs: publisher individual entrepreneur Nikita Andreevich Chuev (ИП Чуев Никита Андреевич), issuer GlobalSign GCC R45 EV CodeSigning CA 2020, certificate validity 7 Mar 2024 to 8 Mar 2027. OpenSSL reportedly verified the cryptographic signatures and the computed Authenticode digests matched the signed values. Windows trust-chain and revocation checks were not performed. Signing identifies the signer and protects signed bytes; it is not a security review.

A [ThreatInfo entry](https://threatinfo.net/files/amazingservice.exe-c080bef3bd33ee0db08b791d2b8b697a) for the matching MD5 was previously reported as `Trojan.Gen` (GridinSoft; first seen 22 Dec 2025). This generic detection may be a false positive; it is not a confirmed malware classification. [VirusTotal hash lookup](https://www.virustotal.com/gui/file/7503585d7a655f4fa6dfd3369813492ad0548c35c194e4d9f7d64232c8e89829) was not verified. These external reports and certificate checks were not repeated during documentation.

#### Protection and dynamic IL

`AmazingService.exe` is a managed Windows service (.NET Framework 4.7.2), with references to `ServiceBase` and `ServiceInstaller`. The actual service account and privileges remain unverified. It is more heavily protected than the launcher. Metadata of the service, notifier and service updater contains references to `Assembly.Load`, `DynamicMethod`, `GetDynamicILInfo`, `SetLocalSignature`, `SetCode` and `GetTokenFor`. These are consistent with runtime IL generation or reconstruction. They do not prove which methods are executed or identify a specific protector.

The previous metadata parser reported 4,489 `MethodDef` records in the service:

| RVA location | Records | Share |
|---|---:|---:|
| `.wnP` | 3,498 | 77.9% |
| No RVA | 558 | 12.4% |
| `.nf9` | 381 | 8.5% |
| `.text` | 52 | 1.2% |

![MethodDef distribution](images/amazing-service-methods.svg)

The `.nf9` and `.text` sections were reported to have virtual sizes but no corresponding raw bytes. This is consistent with protected code reconstructed at runtime; it is not direct evidence of execution. Records without an RVA may also be abstract, external or runtime-provided methods. Counts are metadata records, not measured code coverage. The complete protected method bodies were not recovered.

#### PowerShell hosting

The service archive includes `System.Management.Automation.dll`. Static MemberRef entries previously identified in this sample:

| Token | Member |
|---|---|
| `0x0A00007D` | `PowerShell.Create` |
| `0x0A00007E` | `PowerShell.AddCommand` |
| `0x0A00007F` | `PowerShell.Invoke` |
| `0x0A000080` | `PowerShell.get_HadErrors` |
| `0x0A000081` | `PowerShell.get_Streams` |
| `0x0A000082` | `PSDataStreams.get_Error` |

The earlier description of encrypted PowerShell scripts was too strong: no direct references to `AddScript`, `AddParameter` or `AddArgument` were found, and command text and origin have not been recovered. SHA-256 and result-processing members occur nearby in the metadata, but table adjacency does not establish a call sequence. System inventory or integrity checks are possible purposes, not findings. Protected or indirect calls could expose additional functionality. Arbitrary server-supplied command execution remains unproven.

#### Network, IPC and user-session interfaces

The service references `https://trinity.api-amazing.com/russia/launcher/service` (fallback `trinity-fb201`). Recovered `#US` strings include `token.generate`, `notify.list`, `log.general`, `updater`, `action`, `metadata` and `?token=`. Their names suggest authentication, notifications, logging and updating, but request formats, authorization and data provenance have not been established. Recovered data structures were reported as `ServiceNotifyData` (`notify`, `type`), `ServiceNotifyUpdateData` (`ts`, `notify`) and `ServiceUpdateData` (`ID`, `url`).

Other static references include `PostAsync`, `DownloadString`, `UpdateServiceTimerCallback` and `C:\AmazingService\developer` (purpose unknown). `ServerCertificateValidationCallback` appears in all three protected binaries along with common licensing/protection-related members. It could belong to the protector rather than the application. No bypass of TLS certificate validation has been demonstrated.

The service contains the named pipe `\\.\pipe\PAmazingService` and references to `NamedPipeServerStream`, `PipeSecurity`, `PipeAccessRule`, `AddAccessRule` and `ReadLine`. The actual ACL, accepted clients, message protocol and authorization checks have not been recovered. Process and token references include `OpenProcessToken`, `AdjustTokenPrivileges`, `WTSQueryUserToken` and `CreateProcessAsUser`. They are consistent with launching a notifier in a logged-in user's session, but the precise target and effective privilege transitions have not been traced.

![Service interfaces](images/amazing-service-interfaces.svg)

#### Security assessment and packaging decision

| Finding | Status |
|---|---|
| PowerShell hosting, dynamic IL references, update API, named pipe | Static evidence |
| Effective service account is LocalSystem | Unverified |
| Arbitrary remote commands or encrypted scripts supplied by the server | Unproven |
| TLS validation disabled | Unproven |
| Anti-cheat or confirmed malware | Unproven |

The observed high-privilege installation path, independently updated service, obfuscation, PowerShell hosting and IPC justify further review. None alone demonstrates malicious intent. The service's purpose (anti-cheat, game protection, maintenance or another function), effective account, command sources and update signature enforcement are unresolved.

Keep the package on hold until the service account, update authenticity checks, lifecycle and cleanup can be verified. A Scoop hash on the launcher does not pin subsequently downloaded components. If a separate service package is considered, its version and URL must come from the service API; it would still require an explicit policy for elevated installation and vendor self-updates. No manifest was created.

## Package options

**A. The launcher zip, without the updater** (preferred if a package is made):

- `url` `https://load.delivery-amazing.com/launcher/builds/update_$version.zip`, `checkver` from the API JSON (`$.response.ID`), hash computed by Excavator.
- A micro-launcher `Amazing-Online.cmd`, written in `pre_install`, that sets `HKCU\Software\Amazing\Launcher\Path` to `%USERPROFILE%\scoop\apps\Amazing-Online\current` and starts `AmazingLauncher.exe -u`; the Scoop Apps shortcut points at it.
- The game outside `scoop\apps`: its own folder, or `%USERPROFILE%\scoop\persist\Amazing-Online\game`.
- `notes`: settings in the registry (not persisted), BitTorrent seeding, the UAC prompt and the elevated service; `pre_uninstall` checks `AmazingLauncher`, `AmazingHelper` and `AmazingService` and explains `sc stop AmazingService` and `sc delete AmazingService`.

**B. The updater with `AmazingLauncher\` in `persist`**: rejected. The version stays 1.0.0.0 and the updater deletes the persisted folder on every launcher update.

Either way the heaviest parts (the elevated service, the 15 GB game, the registry settings) stay outside Scoop.

## Open questions

- Establish the service's purpose, actual account and startup mode on a disposable Windows VM; inspect service registration, file and registry changes, child processes, PowerShell activity and network destinations. No dynamic test was performed here.
- Recover the protected command names and trace their origins; determine what system data is read and which data, if any, is transmitted.
- Determine the named pipe's effective ACL, authorized clients and whether privileged actions enforce authentication.
- Trace TLS validation and the authenticity/integrity checks for downloaded updates, including failure and rollback behaviour. Confirm signature trust and revocation on Windows.
- Verify how the service and notifier stop, update and uninstall, and what files/registry entries remain.
- On Windows: whether the launcher runs with `-u` and no updater, and where it writes the embedded updater when `Path` is unset.
- Open amazing-online.com and settle the package name.
- Whether Main, Extras or another bucket has a package (not checked on scoop.sh).
- Mirrors: none found.

[Back to Research](README.md)
