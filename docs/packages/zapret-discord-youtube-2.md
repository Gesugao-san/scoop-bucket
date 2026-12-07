# zapret-discord-youtube-2

| | |
|---|---|
| Manifest | [`bucket/zapret-discord-youtube-2.json`](../../bucket/zapret-discord-youtube-2.json) |
| Upstream | [Flowseal/zapret-discord-youtube](https://github.com/Flowseal/zapret-discord-youtube) (MIT) |
| Install | `scoop install -g gesu/zapret-discord-youtube-2   # global, from an elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=zapret-discord-youtube-2) (`unigetui://package?manager=scoop&source=gesu&id=zapret-discord-youtube-2`) |

Flowseal's 2.x line; [`zapret-discord-youtube`](zapret-discord-youtube.md) is an alias of it. Release candidates were this package's channel until 2.0.0 came out; it now follows the stable 2.x releases. From 2.0.0 on, zapret-discord-youtube runs on [zapret2](zapret2.md): `winws2.exe` with strategies written in Lua (`lua\`) instead of `winws.exe` from [zapret](zapret.md). The `general*.bat` strategies, the lists and `service.bat` are rewritten for it, and the service manager gains a **YouTube WS** mode, on by default: a separate profile for googlevideo (YouTube's video servers) that shrinks the TCP window (`wssize`) to get video through, at some cost in speed. Flowseal's notes for 2.0.0-rc3 (2 December 2026) say it is probably the last candidate; feedback goes to his [discussion #19253](https://github.com/Flowseal/zapret-discord-youtube/discussions/19253).

[`zapret-discord-youtube-1`](zapret-discord-youtube-1.md) is the 1.x line on `winws.exe`; only one of the two lines can be installed.

Downloads `zapret-discord-youtube-<version>.zip` from the GitHub release; the SHA-256 was computed from the download (2.0.0-rc3). `checkver` takes the newest stable 2.x tag from GitHub's release list (release candidates such as `2.1.0-rc1` are skipped).

## Components

| File | Package | In Flowseal's 2.0.0-rc3 |
|---|---|---|
| `bin\winws2.exe`, `lua\zapret-lib.lua`, `lua\zapret-antidpi.lua` | [`zapret2`](zapret2.md) (1.0.8) | zapret2 1.0.7, unchanged |
| `bin\cygwin1.dll` | [`Cygwin-Runtime`](cygwin-runtime.md) | the same file as in zapret2's releases |
| `bin\WinDivert.dll`, `bin\WinDivert64.sys` | [`WinDivert`](windivert.md) (2.2.2-A) | 2.2.2-A |
| `bin\WinDivert.dll`, `bin\Monkey64.sys` | [`WinDivert-hide`](windivert-hide.md), when installed | none |

`winws2.exe` checks that the Lua library comes from its own release (`NFQWS2_COMPAT_VER`), so [`Sync-ZapretComponents.ps1`](../../scripts/zapret/Sync-ZapretComponents.ps1) always copies `zapret-lib.lua` and `zapret-antidpi.lua` together with `winws2.exe`. Flowseal's own Lua files (`blobs.lua`, `quic-upgrade.lua`, `wssize-retry.lua`, `wssize-compensate.lua`) are not part of zapret2 and stay as the release ships them. The script runs on install and update of this package, of `zapret2` and of each other component, as for the stable package.

`zapret-discord-youtube bundled on` switches to Flowseal's own `winws2.exe`, its two Lua files and `cygwin1.dll`, kept in `bundled\` and `bundled\lua\`; `bundled off` returns to the packages.

## Differences from the stable package

- **Shortcut:** *Scoop Apps* gets **zapret-discord-youtube-2**. The command is the same, `zapret-discord-youtube`: only one of the two packages can be installed.
- **Data:** `%ProgramData%\scoop\persist\zapret-discord-youtube-2`, with one more file than the stable package: `utils\youtube_ws.enabled`, the YouTube WS mode (`disabled`, `ws-fake`, `ws-disorder`, `ws-disorder2`). The install creates it with upstream's default, `mode=ws-disorder`, when it is not there yet.
- **Processes:** `stop`, `update` and `cleanup` look for `winws2.exe` from this package's folder; `status` shows both `winws.exe` and `winws2.exe`, from any folder, because either would fight this one over the traffic.

## Switching between the two packages

Both install the service `zapret` and the command `zapret-discord-youtube`, so each refuses to install while the other is installed. To switch, from an elevated shell:

```powershell
scoop uninstall -g zapret-discord-youtube        # removes its 'zapret' service, keeps its persist folder
scoop install -g gesu/zapret-discord-youtube-2
```

and the other way round. On install, each package copies the files it keeps in `persist` from the other package's persist folder when it has none of its own yet: the three `*-user.txt` lists and `game_filter.enabled` (the format is the same in 1.10.4 and 2.0.0). Then install the service again in the service manager (*Install Service*): the strategies are different programs now, and the old choice does not carry over. Strategy names may match, but a 1.x strategy and the 2.x one of the same name are not the same.

## Mirrors

SourceForge's copy of the releases ([zapret-discord-youtube.mirror](https://sourceforge.net/projects/zapret-discord-youtube.mirror/)) had no 2.0.0 candidates on 3 December 2026, so there is no mirror for this package yet.

**Before 7 December 2026** this package was `zapret-discord-youtube-rc`, now an alias of it. On first install the package copies your lists from the old persist folder; see the [changelog](../../CHANGELOG.md#2026-12-07-zapret-discord-youtube-1-and-2).

**Antivirus.** Microsoft Defender and other antivirus programs often flag WinDivert, whose copies this package uses; if Defender blocks the WinDivert download (a failed hash check with an empty *Actual* hash), see [Microsoft Defender blocks the download](windivert.md#microsoft-defender-blocks-the-download).

[All packages](../../README.md#packages)
