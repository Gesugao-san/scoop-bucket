# STM32CubeIDE

| | |
|---|---|
| Manifest | [`bucket/STM32CubeIDE.json`](../../bucket/STM32CubeIDE.json) |
| Upstream | [st.com](https://www.st.com/en/development-tools/stm32cubeide.html) (STMicroelectronics, free, [SLA0048](https://www.st.com/resource/en/license_agreement/dm00218346.pdf)) |
| Install | `scoop install gesu/STM32CubeIDE   # download the zip from st.com first` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=STM32CubeIDE) (`unigetui://package?manager=scoop&source=gesu&id=STM32CubeIDE`) |

STMicroelectronics' Eclipse-based C/C++ IDE for STM32 microcontrollers and microprocessors, with GCC and Clang toolchains and debugging through ST-LINK, J-Link and OpenOCD.

**Download the installer yourself.** ST gives STM32CubeIDE out only to signed-in myST users (or by an e-mailed link); there is no public download link, and this bucket does not mirror ST's files. So the manifest downloads only a placeholder ([`Scoop-README.txt`](../../scripts/stm32cubeide/Scoop-README.txt)), and the IDE comes from the Windows zip you download from [st.com](https://www.st.com/en/development-tools/stm32cubeide.html) (*Get Software*, *STM32CubeIDE-Win*), the same way the [AUR package](https://aur.archlinux.org/packages/stm32cubeide) does it. Leave the zip in your Downloads folder (the folder set in Windows, wherever it was moved) or put it into Scoop's cache (`%USERPROFILE%\scoop\cache`), then run `scoop install`. [`Install-STM32CubeIDE.ps1`](../../scripts/stm32cubeide/Install-STM32CubeIDE.ps1) takes the newest download of the manifest's version: older names (`en.st-stm32cubeide_2.2.0_29186_20260626_0934_x86_64.exe.zip`), newer ones (`stm32cubeide_<version>-Win-x86_64.exe.zip`), a second copy saved by the browser (`… (1).zip`) and the `.exe` already unpacked from the zip all count. The zip stays where it is; delete it after the install, or keep it to reinstall. If only other versions are there, the error names them: `scoop install gesu/STM32CubeIDE@<version>` installs one of those.

**Portable.** ST's NSIS installer never runs: it must be Authenticode-signed by STMicroelectronics, and 7-Zip unpacks it (Scoop installs 7-Zip if needed). The folder with `stm32cubeide.exe` becomes the app folder, so there are no registry entries and no *Settings > Apps* entry, and the install needs no admin rights. ST's installer could not be used anyway: it has no silent mode. **No drivers** are installed: everything else the installer carries (the ST-LINK and SEGGER J-Link driver setups) is kept in `%USERPROFILE%\scoop\apps\STM32CubeIDE\current\setup`, and the install lists what it found there. Run the ones you need as administrator.

**Updates.** Excavator moves the manifest to each new version, so `scoop status` shows it, but the zip of that version has to be downloaded again first. Without it, `scoop update` stops before it removes anything, and since Scoop then ends the whole run, apps after it in `scoop update *` are not updated either. STM32CubeIDE can also update itself (*Help > Check for Updates*, from ST's update site); those updates and plug-ins installed from inside the IDE go into the app folder and are replaced by the next `scoop update`. To update only inside the IDE, or to keep `scoop update *` going until the zip is downloaded, hold the package: `scoop hold STM32CubeIDE` (`scoop unhold STM32CubeIDE` undoes it).

**Your data.** The workspace (`%USERPROFILE%\STM32CubeIDE\workspace_<version>` by default) and the firmware packages that the IDE downloads (`%USERPROFILE%\STM32Cube\Repository`) live in the profile, not in the app folder, so they survive updates and `scoop uninstall`, and nothing is persisted.

A copy from ST's installer can stay: STM32CubeIDE versions are meant to run side by side, so the install only warns that one is there, and `scoop uninstall` never touches it. Both copies share the workspace.

`checkver` reads the version from the [AUR package's](https://aur.archlinux.org/packages/stm32cubeide) `.SRCINFO` on [its GitHub mirror](https://github.com/archlinux/aur/tree/stm32cubeide), since st.com could not be tested from where the manifest was written; a check against st.com itself would be better if it works in Excavator. `autoupdate` only changes the version and the notes: there is no file to hash. Windows x64 only. Not in Scoop's official buckets.

[All packages](../../README.md#packages)
