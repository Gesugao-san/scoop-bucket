# Reset-Windows-Update-Tool-10

| | |
|---|---|
| Manifest | [`bucket/Reset-Windows-Update-Tool-10.json`](../../bucket/Reset-Windows-Update-Tool-10.json) |
| Upstream | [wureset-tools/script-wureset](https://github.com/wureset-tools/script-wureset) (MIT), [wureset.com](https://wureset.com/) |
| Install | `scoop install gesu/Reset-Windows-Update-Tool-10` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Reset-Windows-Update-Tool-10` |

**Reset Windows Update Tool** (wureset) by Manuel Gil, the batch-file edition: the same kind of menu as [`Reset-Windows-Update-Tool-11`](reset-windows-update-tool-11.md) (reset of the Windows Update components, SFC, DISM, CHKDSK), as one readable `wureset.bat`. It was the original form of the tool; the old repository `ManuelGil/Script-Reset-Windows-Update-Tool` is deprecated in favour of this one. Alias: [`wureset-script`](wureset-script.md).

Downloads `wureset.bat` at tag `v10.5.5` from `raw.githubusercontent.com`: the release has no assets of its own, and a single file from the tag hashes the same every time, unlike GitHub's generated source archives. The official site's [downloads page](https://wureset.com/downloads) links GitHub's source archive of the same tag. Upstream has not changed since 2023; `checkver` reads the latest release tag, and autoupdate takes the file at that tag.

## Using it

Run **Reset Windows Update Tool 10** from *Scoop Apps* as administrator (right-click, *Run as administrator*); without elevation the script says so and exits. It is English only and keeps no settings, so there is no `persist`. Several menu items cannot be undone; read the menu before choosing.

No command on the `PATH`: the script is an interactive menu, not a tool to call from other commands, and `wureset` would clash with the compiled edition's name.

## Conflicts

None: one batch file, registers nothing. It can be installed next to `Reset-Windows-Update-Tool-11`.

[All packages](../../README.md#packages)
