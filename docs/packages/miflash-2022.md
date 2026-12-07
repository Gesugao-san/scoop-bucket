# MiFlash-2022

| | |
|---|---|
| Manifest | [`bucket/MiFlash-2022.json`](../../bucket/MiFlash-2022.json) |
| Upstream | Xiaomi (freeware), never published by Xiaomi; archive repacked by [xiaomiflashtool.com](https://xiaomiflashtool.com/download/xiaomi-flash-tool-20220507/) |
| Install | `scoop install gesu/MiFlash-2022` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=MiFlash-2022) (`unigetui://package?manager=scoop&source=gesu&id=MiFlash-2022`) |

MiFlash (Xiaomi Flash Tool, `XiaoMiFlash.exe`) 20220507, the newest build in circulation; *MiFlash 2022* shortcut in Scoop Apps. What MiFlash does, the ***clean all and lock*** default that relocks the bootloader, drivers, settings, logs and the turned-off self-updater are the same as in [`MiFlash-2020`](miflash-2020.md), the last build on Xiaomi's own server (2020.3.14); read that page first. The two packages share no commands or files and can be installed side by side, for example to try the other build when one fails on a phone.

**Where it comes from.** Xiaomi never published this build: its servers end with 2020.3.14, and [miuiver.com](https://miuiver.com/miflash/)'s admin found no official address for the 2021 and 2022 builds. The archive `MiFlash20220507.zip` comes from `cdn.xiaomiflashtool.com`, the CDN of a fan site that states it is not affiliated with Xiaomi, and its `Credits.txt` says *Packed by www.xiaomiflashtool.com*. Its SHA-256 matches the one [xiaomifirmware.com](https://xiaomifirmware.com/downloads/download-latest-version-mi-flash-tool-v-7-4-25/) publishes and its SHA-1 the one FileHippo lists, so the sites spread the same repack, which says nothing about where the repacker got it. `XiaoMiFlash.exe` is not signed (neither is the 2020 one), so the program itself cannot be traced to Xiaomi.

**What is inside**, compared file by file with the official 2020.3.14 (307 files against 279):

- 241 files are identical, among them Google's `adb` and `fastboot`, Xiaomi's `fastboot`, the drivers, Qualcomm's EDL tools, MediaTek's `SP_Download_tool` and the icon; `fastboot` was not updated.
- 26 changed: the program (`XiaoMiFlash.exe`, now for .NET Framework 4.8, `Upgrader.exe`, `AutoUpdater.dll`, `MiUSB.dll`), MediaTek's `FlashToolLib*`, `SLA_Challenge.dll`, and the Mi account login in `mi\` (CEF, OpenSSL, `account_auth.exe`, `LoginPro.exe`). The new `account_auth.exe` and `LoginPro.exe` carry a valid signature of Beijing Xiaomi Intelligent Technology (北京小米智能科技有限公司), which a repacker could not forge; it does not cover `XiaoMiFlash.exe`.
- 40 are new. Most fit the bundled changelog (`ReadMe.txt`), whose entries from 2021-11-24 add flashing for JLQ (JR) chips with its own authorisation tool: `JLQAuth.exe`, `Source\ThirdParty\JR\NSL\flash-loader.exe`, `MetaApp.dll`, `MetaCore.dll`, `TeamLibrary.dll`, `X5MesLibrary.dll`, `QMSL_MSVC10R.dll`, `flash.dll`, the `System.*` libraries for .NET 4.8, and `Otd.Library.CsPrint.dll` with `RegAsm.exe` (Microsoft-signed) and `res.bat`, which registers that library for COM. Nothing runs `res.bat` here; it looks like a factory tool. The fan site's own additions are `Credits.txt`, three web links (`How to Use.url`, `Official Website.url`, `Xiaomi Firmware.url`) and a `Driver` folder holding only three more links to driver downloads; `pre_install` removes them.
- 12 are gone: the `.pdb` files, the `Doc` folder (internal `.docx` documentation), WDK `.lib` files and `log\readme.txt`. Whether Xiaomi or the repacker removed them cannot be told.

The changelog's last entries, 2022-2-16 and 2022-2-18, tune EDL flashing (waiting for firehose, errors after provisioning), although the archive is named 20220507. Settings in `XiaoMiFlash.exe.Config` gained factory keys (`isFactory` = 0, `pdlMaxNum`, `hostIpAddress` = 127.0.0.1, `EQPID`). **.NET Framework 4.8** is built into Windows 10 1903 and later; older systems can use the suggested [`NetFx-4`](netfx-4.md).

**Download.** HTTPS from `cdn.xiaomiflashtool.com` works with aria2 and `curl.exe`; a `HEAD` request from PowerShell 7 failed once with an SSL error, not reproduced, so a plain Scoop download without aria2 is the thing to watch. On 2026-12-03 the file was downloaded again from Linux with curl: same SHA-256 as in the manifest, a `HEAD` request answered 200, and the certificate (Google Trust Services) is valid until February 2027. No mirror is listed: the other sites with the same file serve it through download pages, not direct links. **No `checkver`**: nothing newer is expected, and an update from a fan site should be checked by hand, not taken over by Excavator.

Not found as `MiFlash-2020`, `miflash`, `mi-flash` or `xiaomi-flash-tool` in the [Main](https://github.com/ScoopInstaller/Main) and [Extras](https://github.com/ScoopInstaller/Extras) buckets.

[All packages](../../README.md#packages)
