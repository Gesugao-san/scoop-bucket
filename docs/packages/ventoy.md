# Ventoy

| | |
|---|---|
| Manifest | [`bucket/Ventoy.json`](../../bucket/Ventoy.json) |
| Upstream | [ventoy/Ventoy](https://github.com/ventoy/Ventoy) ([ventoy.net](https://www.ventoy.net/en/index.html), GPL-3.0-or-later) |
| Install | `scoop install gesu/Ventoy   # conflicts with extras/ventoy` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Ventoy) (`unigetui://package?manager=scoop&source=gesu&id=Ventoy`) |

Ventoy makes a multiboot USB stick: install it on the stick once with **Ventoy2Disk**, then just copy ISO, WIM, IMG, VHD(x) and EFI files onto the stick's data partition and pick one from Ventoy's menu at boot, in BIOS or UEFI mode, Secure Boot included. **VentoyPlugson** edits the plugin configuration (`ventoy.json`: themes, auto-install answer files, persistence, menu aliases) in the browser, and **VentoyVlnk** makes `.vlnk` links to images stored elsewhere on the stick. Installing Ventoy on a stick erases it; updating Ventoy on it keeps the files.

**The right build for the machine.** The zip's main `Ventoy2Disk.exe` and `VentoyPlugson.exe` are 32-bit x86 and run everywhere; native x64 and ARM64 builds are in its `altexe` folder, and upstream's `FOR_X64_ARM.txt` says they work only when copied next to `Ventoy2Disk.exe` (they look for the `boot` and `ventoy` folders beside them). The install does that copy, and the Scoop Apps shortcuts open the native build: `Ventoy2Disk_X64.exe` and `VentoyPlugson_X64.exe` on x64, `Ventoy2Disk_ARM64.exe` and the x64 VentoyPlugson (emulated) on ARM64. VentoyVlnk has only the 32-bit build. No command goes on the PATH: these are GUI tools.

**Administrator rights.** Ventoy2Disk asks for them at start (UAC), since it writes to whole disks; no global install is needed.

**Your data.** Ventoy2Disk keeps its settings (language, MBR or GPT, Secure Boot support, reserved space) in `Ventoy2Disk.ini` next to the exe: it is persisted in `%USERPROFILE%\scoop\persist\Ventoy`, created empty on the first install since the zip has none. Its logs (`log.txt`, `VentoyPlugson.log`, `VentoyVlnk.log`) stay in the app folder and go with each update. `scoop update` and `scoop uninstall` stop while a Ventoy tool is running ([`Test-AppBusy.ps1`](../../scripts/common/Test-AppBusy.ps1)), since Ventoy2Disk may be writing to a disk.

`checkver` follows the GitHub releases; `autoupdate` takes the hash from upstream's `sha256.txt`.

**Extras.** `extras/ventoy` points its x64 and ARM64 shortcuts straight into `altexe`, where upstream says those builds do not work; it also persists `log.txt`. Both are named `ventoy`, so only one can be installed: `scoop uninstall ventoy` first (copy `Ventoy2Disk.ini` from its persist folder to keep the settings).

[All packages](../../README.md#packages)
