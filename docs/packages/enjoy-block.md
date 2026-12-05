# Enjoy-Block

| | |
|---|---|
| Manifest | [`bucket/Enjoy-Block.json`](../../bucket/Enjoy-Block.json) |
| Upstream | [enjoy-robotics.ru](https://enjoy-robotics.ru/download) (Enjoy Robotics; a rebrand of [OttoDIY/blockly](https://github.com/OttoDIY/blockly), GPL-2.0), [download on Yandex Disk](https://disk.yandex.ru/d/xPntgPoDjNVviw) |
| Install | `scoop install gesu/Enjoy-Block` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Enjoy-Block) (`unigetui://package?manager=scoop&source=gesu&id=Enjoy-Block`) |

Enjoy Block is the block-based programming environment that [Enjoy Robotics](https://enjoy-robotics.ru) ships with its robotics kits (Otto, the quadruped, the manipulator, the smart house and others): Blockly blocks that turn into Arduino C++ or MicroPython, with the code shown side by side, a serial monitor and a MicroPython REPL. It compiles and uploads by itself, with the Arduino CLI, the AVR, ESP8266, ESP32, STM32 and Digistump cores, Arduino libraries and a Python 3.7 that come in its own folder; no Arduino IDE is needed. Under the hood it is [Otto Blockly](https://github.com/OttoDIY/blockly) 1.4.7 (an Electron app, `package.json` says `GPL-2.0`) with Enjoy Robotics' name and blocks. Windows x64 only.

**Downloaded from Yandex Disk.** Enjoy Robotics publishes it nowhere else, and Yandex Disk gives the file itself only through a download link that expires after a few hours, so no fixed URL can go into the manifest. Instead, Scoop downloads the file's metadata from the Yandex Disk public API (`name`, `size`, `sha256`, `modified`), and the manifest's `hash` pins that metadata, and with it the SHA-256 of the archive. Then [`Install-EnjoyBlock.ps1`](../../scripts/enjoy-block/Install-EnjoyBlock.ps1) asks the API for a fresh link, downloads the archive (about 700 MB) with aria2c if it is installed (8 connections, resumable), else with `curl.exe` or `Invoke-WebRequest`, checks the size and the SHA-256, keeps it in Scoop's cache (`%USERPROFILE%\scoop\cache\Enjoy-Block#<version>#EnjoyBlock.zip`, so a reinstall does not download it again) and unpacks it with 7-Zip. Scoop's own download options (`--no-cache`, its aria2 settings) do not apply to the archive. If Yandex Disk refuses the download (public links have a daily download limit), the install stops with the reason; run it again later. A cut-off download resumes on the next attempt.

Network hosts it needs: `cloud-api.yandex.net` (API), `downloader.disk.yandex.ru` and `mds.storage.yandex.net` (the file).

**Version.** The archive carries no version of its own that the API can show, so the package's version is the date of the upload on Yandex Disk (`2025.03.28`). Excavator checks that date in the API every few hours: when Enjoy Robotics uploads a new archive, the version, and the hash of the metadata, change, and `scoop update` downloads it. The archive uploaded on 2025-03-28 says *1.4.7* in its `package.json`; the app's own update check (Otto Blockly's GitHub releases) is off in the shipped `config.json`.

**Drivers.** None are installed. The archive carries the setups of the USB-serial drivers its boards need (WCH CH340/CH341 and Silicon Labs CP210x); the installer moves them from the folder `TTL - Драйвер` to `%USERPROFILE%\scoop\apps\Enjoy-Block\current\drivers`. Newer WHQL-signed builds of both come as packages of their own, [`WCH-CH341SER-Driver`](wch-ch341ser-driver.md) and [`SiLabs-CP210x-Driver`](silabs-cp210x-driver.md) (`scoop install -g`, elevated shell), which the manifest suggests; the setups from the archive (`CH341S64\SETUP.EXE`, `CP210\CP210xVCPInstaller_x64.exe`) also work. Windows 10 and 11 usually install both from Windows Update when the board is plugged in.

**Your data.** Enjoy Block works in its own folder: it saves the generated sketch and the compiler output in `compilation`, and its settings in `config.json`. So it is user-only (no `-g`: a global install is read-only for users and the install refuses it), and its shortcut starts it in the app folder, which it needs. `config.json` (*Check for updates*) is persisted in `%USERPROFILE%\scoop\persist\Enjoy-Block`. The chosen board, port and language live in Electron's storage in `%APPDATA%\o++ EnjoyBlock`, which Scoop does not touch, so they survive updates and `scoop uninstall`. Code is saved wherever you choose in the *Save* dialogs (`.ino`, `.py`, `.hex`).

A copy unpacked or installed by hand can stay: the install warns if one is registered in *Settings > Apps*, and both share `%APPDATA%\o++ EnjoyBlock`. `scoop update` and `scoop uninstall` stop while Enjoy Block or its Arduino CLI is running ([`Test-AppBusy.ps1`](../../scripts/common/Test-AppBusy.ps1)).

The arduino-cli configuration it ships has telemetry enabled; in that arduino-cli version this is only a local metrics endpoint (`:9090`), not data sent out. The macOS build, mBlock 5 and the Arduino IDE 2.1.0 that the same download page links are not part of this package (the Arduino IDE is in Extras as `arduino`). Not in Scoop's official buckets.

[All packages](../../README.md#packages)
