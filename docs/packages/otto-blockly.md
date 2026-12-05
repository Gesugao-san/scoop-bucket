# Otto-Blockly

| | |
|---|---|
| Manifest | [`bucket/Otto-Blockly.json`](../../bucket/Otto-Blockly.json) |
| Upstream | [OttoDIY/blockly](https://github.com/OttoDIY/blockly) ([ottodiy.com](https://www.ottodiy.com/software), GPL-2.0) |
| Install | `scoop install gesu/Otto-Blockly` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Otto-Blockly) (`unigetui://package?manager=scoop&source=gesu&id=Otto-Blockly`) |

Otto Blockly is the block-based programming environment of [Otto DIY](https://www.ottodiy.com), the open-source, 3D-printable robot: Blockly blocks that turn into Arduino C++ or MicroPython, with the code shown side by side, examples for the Otto robots, a serial monitor and a MicroPython REPL. It compiles and uploads by itself, with the Arduino CLI, the AVR, megaAVR, SAMD, ESP8266 and ESP32 cores, Arduino libraries and a Python 3.7 that come in its own folder; no Arduino IDE is needed. It is an Electron app, Windows only (32-bit, runs on 64-bit Windows). [`Enjoy-Block`](enjoy-block.md) is Enjoy Robotics' rebrand of an older version (1.4.7).

**Portable.** The release is an electron-builder NSIS setup; Scoop unpacks it, then the app archive inside it (`$PLUGINSDIR\app-32.7z`), so the setup never runs: no registry entries, no *Settings > Apps* entry, no admin rights. Upstream's uninstaller is left out.

**Updates.** `checkver` follows the GitHub releases (1.5.0 of May 2023 is the newest so far), and Excavator updates the manifest when a new one appears. Otto Blockly also has its own update check (electron-updater against the same releases), which would download upstream's setup and run it, installing a second copy next to this one. The package deletes the updater's feed (`resources\app-update.yml`), so that check now only shows an error: update with `scoop update Otto-Blockly`.

**Your data.** Otto Blockly works in its own folder: it saves the generated sketch and the compiler output in `compilation`, and its settings in `config.json`. So it is user-only (no `-g`: a global install is read-only for users and the install refuses it), and its shortcut starts it in the app folder, which it needs. `config.json` is persisted in `%USERPROFILE%\scoop\persist\Otto-Blockly`. The chosen board, port and language live in Electron's storage in `%APPDATA%\ottoblockly`, which Scoop does not touch, so they survive updates and `scoop uninstall`. Code is saved wherever you choose in the *Save* dialogs.

**Drivers.** None are installed. Most Otto boards are Arduino Nano clones with a CH340 chip: install [`WCH-CH341SER-Driver`](wch-ch341ser-driver.md); ESP32 boards with a CP210x chip need [`SiLabs-CP210x-Driver`](silabs-cp210x-driver.md) (both `scoop install -g` from an elevated shell; the manifest suggests them). Drivers for genuine Arduino boards (Leonardo, Micro, Mega, Circuit Playground) are in `%USERPROFILE%\scoop\apps\Otto-Blockly\current\resources\app\driversUSB`.

A copy from upstream's installer can stay: the install warns if one is registered in *Settings > Apps*, and both share `%APPDATA%\ottoblockly`. `scoop update` and `scoop uninstall` stop while Otto Blockly or its Arduino CLI is running ([`Test-AppBusy.ps1`](../../scripts/common/Test-AppBusy.ps1)). Not in Scoop's official buckets.

[All packages](../../README.md#packages)
