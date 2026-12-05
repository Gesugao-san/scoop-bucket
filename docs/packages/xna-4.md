# XNA-4

| | |
|---|---|
| Manifest | [`bucket/XNA-4.json`](../../bucket/XNA-4.json) |
| Upstream | [Microsoft](https://www.microsoft.com/download/details.aspx?id=27598) (proprietary) |
| Install | `scoop install -g gesu/XNA-4           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=XNA-4) (`unigetui://package?manager=scoop&source=gesu&id=XNA-4`) |

Microsoft XNA Framework Redistributable 4.0 Refresh (4.0.30901.0): the runtime of games built with XNA Game Studio 4.0, many indie games of the 2010s among them. Older XNA runtimes install side by side with it ([`XNA-All`](xna-all.md)). It is the last XNA runtime; Microsoft ended XNA in 2013. It runs on .NET Framework 4, which is part of Windows.

Downloads `xnafx40_redist.msi` (the Refresh, not the original 4.0.20823 package) from download.microsoft.com; the version is read from the MSI, the hash computed. Before installing, the installer script looks in the uninstall list for *Microsoft XNA Framework Redistributable 4.0* and installs nothing when that version or a newer one is there (games installed by Steam often bring it); otherwise it runs `msiexec /i … /qn /norestart`.

**Global install only** (`scoop install -g`, elevated shell): the runtime is installed for the whole machine. `scoop uninstall` leaves it in place, because other programs use it; remove it in *Settings > Apps > Installed apps*.

[All packages](../../README.md#packages)
