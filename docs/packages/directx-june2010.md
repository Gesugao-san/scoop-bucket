# DirectX-June2010

| | |
|---|---|
| Manifest | [`bucket/DirectX-June2010.json`](../../bucket/DirectX-June2010.json) |
| Upstream | [Microsoft](https://www.microsoft.com/download/details.aspx?id=8109) (proprietary) |
| Install | `scoop install -g gesu/DirectX-June2010           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=DirectX-June2010) (`unigetui://package?manager=scoop&source=gesu&id=DirectX-June2010`) |

DirectX End-User Runtime June 2010, Microsoft's last standalone package of the legacy DirectX extras that older games load but Windows does not ship: D3DX 9, 10 and 11, XInput 1.3, XAudio 2.7, XACT and Managed DirectX. DirectX itself (12) is part of Windows; this adds only the old libraries.

Downloads `directx_Jun2010_redist.exe` (about 96 MB) from download.microsoft.com, unpacks its cabinets and runs `DXSETUP.exe /silent`, which copies only the files that are missing or older, so it runs on every install. Its log is `%WINDIR%\Logs\DirectX.log`. The cabinets are deleted afterwards; Scoop's cache keeps the package. Version 9.29.1974 is the runtime's own number for June 2010.

**Global install only** (`scoop install -g`, elevated shell): the runtime is installed for the whole machine. `scoop uninstall` leaves it in place, because other programs use it; remove it in *Settings > Apps > Installed apps*.

[All packages](../../README.md#packages)
