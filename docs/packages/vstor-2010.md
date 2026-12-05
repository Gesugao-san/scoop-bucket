# VSTOR-2010

| | |
|---|---|
| Manifest | [`bucket/VSTOR-2010.json`](../../bucket/VSTOR-2010.json) |
| Upstream | [Microsoft](https://learn.microsoft.com/visualstudio/vsto/visual-studio-tools-for-office-runtime) (proprietary) |
| Install | `scoop install -g gesu/VSTOR-2010           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=VSTOR-2010) (`unigetui://package?manager=scoop&source=gesu&id=VSTOR-2010`) |

Visual Studio 2010 Tools for Office Runtime (VSTO 4.0): the runtime for Office add-ins and document solutions built with Visual Studio (2010 to 2022). Office 2013 and later usually install it themselves.

Microsoft publishes several download pages for it with different builds; this package takes the newest one found, 10.0.60917 (`vstor_redist.exe`, download page 105890), from download.microsoft.com. The installer script reads `Version` under `HKLM\SOFTWARE\Microsoft\VSTO Runtime Setup\v4R` (64-bit and 32-bit registry views) and installs nothing when that version or a newer one is there; otherwise it runs the package with `/q /norestart`.

**Global install only** (`scoop install -g`, elevated shell): the runtime is installed for the whole machine. `scoop uninstall` leaves it in place, because other programs use it; remove it in *Settings > Apps > Installed apps*.

[All packages](../../README.md#packages)
