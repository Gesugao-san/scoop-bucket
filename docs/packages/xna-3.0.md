# XNA-3.0

| | |
|---|---|
| Manifest | [`bucket/XNA-3.0.json`](../../bucket/XNA-3.0.json) |
| Upstream | [Microsoft](https://www.microsoft.com/download/details.aspx?id=22588) (proprietary) |
| Install | `scoop install -g gesu/XNA-3.0           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=XNA-3.0) (`unigetui://package?manager=scoop&source=gesu&id=XNA-3.0`) |

Microsoft XNA Framework Redistributable 3.0 (3.0.11010.0): the runtime of games built with XNA Game Studio 3.0. Each XNA version is a separate runtime that installs side by side with the others: [`XNA-4`](xna-4.md) does not replace it. [`XNA-All`](xna-all.md) installs them all.

Downloads `xnafx30_redist.msi` from download.microsoft.com; the version was read from the MSI, the hash computed. The installer script looks in the uninstall list for *Microsoft XNA Framework Redistributable 3.0* and installs nothing when that version or a newer one is there; otherwise it runs `msiexec /i … /qn /norestart`. It suggests [`NetFx-3.5`](netfx-3.5.md) (XNA 3.0 runs on .NET Framework 2.0) and [`DirectX-June2010`](directx-june2010.md) (the DirectX 9 extras it uses).

**Global install only** (`scoop install -g`, elevated shell). `scoop uninstall` leaves the runtime in place, because other programs use it; remove it in *Settings > Apps > Installed apps*.

[All packages](../../README.md#packages)
