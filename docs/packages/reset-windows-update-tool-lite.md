# Reset-Windows-Update-Tool-Lite

| | |
|---|---|
| Manifest | [`bucket/Reset-Windows-Update-Tool-Lite.json`](../../bucket/Reset-Windows-Update-Tool-Lite.json) |
| Upstream | [wureset-tools/script-wureset-lite](https://github.com/wureset-tools/script-wureset-lite) (MIT), [wureset.com](https://wureset.com/downloads) |
| Install | `scoop install gesu/Reset-Windows-Update-Tool-Lite` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Reset-Windows-Update-Tool-Lite` |

**Reset Windows Update Tool - Lite** (wureset-lite) by Manuel Gil: one batch file that does only the reset of the Windows Update components, with none of the full tool's menu (no SFC, DISM or CHKDSK). It stops the BITS, Windows Update, Application Identity and Cryptographic services, renames `SoftwareDistribution` and `catroot2`, re-registers the update DLLs, resets Winsock and the WinHTTP proxy, sets the services' start types back to their defaults and starts them again. The full tool is [`Reset-Windows-Update-Tool`](reset-windows-update-tool.md) (compiled) or [`Reset-Windows-Update-Tool-10`](reset-windows-update-tool-10.md) (batch).

The manifest is named after the script's own title rather than the repository (`script-wureset-lite`), like the bucket's other wureset packages. Alias: [`wureset-lite`](wureset-lite.md).

Downloads `wureset-lite.bat` at tag `v1.0.0` from `raw.githubusercontent.com`, for the same reason as `Reset-Windows-Update-Tool-10`: a single file at a tag hashes the same every time. Upstream has one release (March 2023).

## Using it

The upstream script starts resetting as soon as it opens: no menu, no question, and no check for administrator rights (without them it fails at the first service and stops). So the **Reset Windows Update Tool - Lite** shortcut in *Scoop Apps* opens a micro-launcher, `Reset-Windows-Update-Tool-Lite.cmd`, written at install time: it says what the script does, checks that it runs elevated, asks *Y/N*, and only then calls `wureset-lite.bat`. Run the shortcut as administrator (right-click, *Run as administrator*). Running `wureset-lite.bat` itself skips the question.

It keeps no settings, so there is no `persist`, and puts no command on the `PATH`.

## Conflicts

None: one batch file, registers nothing. It can be installed next to the full tool.

[All packages](../../README.md#packages)
