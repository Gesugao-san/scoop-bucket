# Privoxy

| | |
|---|---|
| Manifest | [`bucket/Privoxy.json`](../../bucket/Privoxy.json) |
| Upstream | [privoxy.org](https://www.privoxy.org) ([SourceForge](https://sourceforge.net/projects/ijbswa/files/Win32/)) |
| Install | `scoop install gesu/Privoxy` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Privoxy) (`unigetui://package?manager=scoop&source=gesu&id=Privoxy`) |

Filtering proxy on `127.0.0.1:8118`. Portable: unpacked from the upstream NSIS installer, without the Windows service. `config.txt`, `trust.txt`, `user.action` and `user.filter` are persisted. Windows builds lag behind: 4.2.0 is out for other systems, but the newest Windows build is 4.1.0. The [Extras](https://github.com/ScoopInstaller/Extras) bucket also has `privoxy`, stuck at 4.0.0: its autoupdate expects a `<version> (stable)` folder on SourceForge, and the 4.1.0 folder has no such suffix. This manifest reads the folder name in `checkver`, so either naming works.

Install and update disable autostart entries of other Privoxy copies, which would hold port 8118 at every logon: shortcuts in the Startup folders and values in the Run keys whose target is a `privoxy.exe` outside the Scoop folder (an old installer copy, a portable copy in Downloads). [`scripts/common/Disable-OtherAutostart.ps1`](../../scripts/common/Disable-OtherAutostart.ps1) does it the way Autoruns does, moving each entry into an `AutorunsDisabled` subfolder or subkey, so Autoruns shows it unchecked and can turn it back on. Entries that point into the Scoop folder are kept. The all-users Startup folder and HKLM need an elevated shell; without one, Scoop warns and leaves those entries enabled.

[All packages](../../README.md#packages)
