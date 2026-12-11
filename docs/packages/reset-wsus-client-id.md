# Reset-WSUS-Client-ID

| | |
|---|---|
| Manifest | [`bucket/Reset-WSUS-Client-ID.json`](../../bucket/Reset-WSUS-Client-ID.json) |
| Upstream | [wureset-tools/reset-wsus-client-id](https://github.com/wureset-tools/reset-wsus-client-id) (MIT), [wureset.com](https://wureset.com/downloads) |
| Install | `scoop install gesu/Reset-WSUS-Client-ID` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Reset-WSUS-Client-ID` |

**Reset WSUS Client ID** by Manuel Gil, from the same wureset tools as [`Reset-Windows-Update-Tool`](reset-windows-update-tool.md). For computers that get their updates from a WSUS server: it deletes the client ID values (`SusClientId`, `SusClientIDValidation`, `PingID`, `AccountDomainSid`) so the computer registers as a new client. That fixes several machines showing up in WSUS as one, which happens after cloning a Windows image without Sysprep. On the way it does the same reset as [`Reset-Windows-Update-Tool-Lite`](reset-windows-update-tool-lite.md), also restores the default security descriptors of the update services, and finally runs `wuauclt /resetauthorization /detectnow`. Reboot afterwards. On a computer that uses Windows Update directly, the full tool or the Lite script is the better fit. Alias: [`wureset-wsus`](wureset-wsus.md).

Downloads `resetSUSClientID.bat` at tag `v1.0.2` from `raw.githubusercontent.com`, like the other wureset scripts. The repository also has `elevate.vbs` and `hidden.vbs`, which the script uses to restart itself elevated or hidden; this package does not install them. `elevate.vbs` starts the script by a bare file name through `runas`, which most likely does not find it, since an elevated process does not start in the script's folder; and the hidden mode runs the script without its `/s` switch, so the hidden window would wait on its final `pause` forever.

## Using it

As with `Reset-Windows-Update-Tool-Lite`, the script starts working at once, so the **Reset WSUS Client ID** shortcut in *Scoop Apps* opens a micro-launcher, `Reset-WSUS-Client-ID.cmd`, written at install time: it says what the script does, checks that it runs elevated, asks *Y/N* and then calls the script. Run the shortcut as administrator (right-click, *Run as administrator*).

It keeps no settings, so there is no `persist`, and puts no command on the `PATH`.

## Conflicts

None: one batch file, registers nothing.

[All packages](../../README.md#packages)
