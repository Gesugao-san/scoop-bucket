# MiFlash-2020

| | |
|---|---|
| Manifest | [`bucket/MiFlash-2020.json`](../../bucket/MiFlash-2020.json) |
| Upstream | Xiaomi (freeware), no project page; [xiaomirom.com](https://xiaomirom.com/en/download-xiaomi-flash-tool-miflash/) lists Xiaomi's own download links |
| Install | `scoop install gesu/MiFlash-2020` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=MiFlash-2020) (`unigetui://package?manager=scoop&source=gesu&id=MiFlash-2020`) |

MiFlash (Xiaomi Flash Tool, `XiaoMiFlash.exe`), Xiaomi's tool for flashing fastboot ROMs on Xiaomi, Redmi and POCO phones, also over EDL (Qualcomm 9008, through the bundled `fh_loader` and `QSaharaServer`) and on MediaTek (through the bundled `SP_Download_tool`); *MiFlash* shortcut in Scoop Apps. Fastboot flashing needs an unlocked bootloader ([`Mi-Unlock`](mi-unlock.md)); EDL flashing of newer phones needs an authorised Mi account (`mi\account_auth.exe`).

**Version.** 2020.3.14 is the **last build Xiaomi published on its own servers**: `MiFlash2020-3-14-0.rar` on `cdn.alsgp0.fds.api.mi-img.com`, whose `Content-MD5`/`ETag` (`ba6bf711e8647bf9975ad23137690083`) matches the MD5 that [miuiver.com](https://miuiver.com/miflash/) lists for it; the SHA-256 in the manifest is of that file. Older builds were on `bigota.d.miui.com/tools/` and `cdnorg.d.miui.com/tools/`; those links now answer 403 or 404. The 2021 and 2022 builds (up to 20220507) circulate only on third-party sites; miuiver.com's admin found no official address for them and left them out to avoid modified copies. The newest of them is packaged separately as [`MiFlash-2022`](miflash-2022.md), with a file-by-file comparison against this build; the two packages share no commands or files and can be installed side by side. The bundled changelog (`ReadMe.txt`, Chinese) ends with 2020-3-14: new fastboot, updated MES flow, MediaTek full-erase flashing. Whether this build still flashes the newest HyperOS fastboot ROMs has not been checked; if it fails, try `MiFlash-2022`. **No `checkver`**: Xiaomi has no page for MiFlash and has published nothing new on its servers since 2020.

**Before flashing.** The option at the bottom right decides what happens, and MiFlash starts with ***clean all and lock*** (`script` = `flash_all_lock.bat` in `XiaoMiFlash.exe.Config`), which also **relocks the bootloader**: relocking with a ROM for another region or an older anti-rollback index can leave the phone unbootable. *clean all* keeps the bootloader unlocked, *save user data* keeps the data. The folder of the unpacked fastboot ROM must not contain spaces ([XiaomiWiki](https://xiaomiwiki.github.io/wiki/Flash_official_ROMs.html)).

**Download.** A RAR archive, which Scoop unpacks with 7-Zip (it installs `7zip` itself if missing); no installer. `XiaoMiFlash.exe` is a .NET Framework 4.5 program (`asInvoker`) and, like Xiaomi's other own tools in the archive (`Upgrader.exe`, `fastboot.exe` in `Source\ThirdParty\Mi`), is not signed. Xiaomi's signature (北京小米智能科技有限公司, Beijing Xiaomi Intelligent Technology, January 2020) is only on the Mi account login in `mi\` (`account_auth.exe`, `LoginPro.exe`); the bundled driver files and redistributables carry their own vendors' signatures. Windows 8 and later include .NET 4.5+; Windows 7 needs [`NetFx-4`](netfx-4.md). The archive also holds Google's `adb` and `fastboot`, Xiaomi's own `fastboot`, NVIDIA's `nvflash`, USB drivers (Google WinUSB with Xiaomi-signed catalogs, Qualcomm serial for EDL, NVIDIA) and a Visual C++ 2005 x86 redistributable installer; none of them is put on the `PATH`. Debug leftovers (`*.pdb`, `XiaoMiFlash.vshost.*`) are kept as upstream ships them.

**Drivers.** On first start MiFlash offers to install its drivers; that, and the *Driver* menu later, need administrator rights, so start it once with right-click → *Run as administrator*. Flashing itself runs without elevation once the drivers are in place.

**Data.** Settings (ROM folder, flash option, first-start flag) live in `XiaoMiFlash.exe.Config` next to the exe; `pre_uninstall` (which also runs on update) copies it to the persist folder and `pre_install` copies it back, as for `Mi-Unlock`, because a persisted hardlink would break if the program replaces the file. Flash logs go to `log`, which is persisted (`%USERPROFILE%\scoop\persist\MiFlash-2020\log`). MiFlash also appends Xiaomi's USB vendor ID (`0x2717`) to `%USERPROFILE%\.android\adb_usb.ini`, which uninstalling leaves in place. The exe also contains the paths `C:\fastbootlog` and `C:\Program Files\MI_FFU\ffu_list.txt`; when it uses them was not checked.

**Self-updater.** `AutoUpdater.config` points at `http://phonetest.mioffice.cn/share/miflash/AutoupdateService.xml`, a Xiaomi intranet host that does not resolve from outside, and its update list replaces files in the program folder over plain HTTP without signatures. `pre_install` sets its `<Enabled>` to `false`, so the program folder only changes through `scoop update`.

**Other copies.** Builds up to 2017 came as MSI installers (`MiFlashSetup*.msi`). On a fresh install `pre_install` looks for an uninstall entry named *MiFlash* or *XiaoMiFlash* and, if there is one, warns: that copy is separate and Scoop does not touch it. Unpacked copies elsewhere cannot be detected.

Not found as `MiFlash-2020`, `miflash`, `mi-flash` or `xiaomi-flash-tool` in the [Main](https://github.com/ScoopInstaller/Main) and [Extras](https://github.com/ScoopInstaller/Extras) buckets; the all-bucket search on scoop.sh was not available when this package was added.

**Before 7 December 2026** this package was `MiFlash`. Since then `MiFlash` installs `MiFlash-2022`, the newest build. See the [changelog](../../CHANGELOG.md#2026-12-07-major-version-names-and-aliases).

[All packages](../../README.md#packages)
