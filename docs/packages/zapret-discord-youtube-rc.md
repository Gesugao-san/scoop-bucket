# zapret-discord-youtube-rc

| | |
|---|---|
| Manifest | [`bucket/zapret-discord-youtube-rc.json`](../../bucket/zapret-discord-youtube-rc.json) |
| Upstream | [Flowseal/zapret-discord-youtube](https://github.com/Flowseal/zapret-discord-youtube) (MIT) |
| Install | `scoop install -g gesu/zapret-discord-youtube-rc   # global, from an elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=zapret-discord-youtube-rc) (`unigetui://package?manager=scoop&source=gesu&id=zapret-discord-youtube-rc`) |

Release candidates of Flowseal's 2.x line. From 2.0.0 on, zapret-discord-youtube runs on [zapret2](zapret2.md): `winws2.exe` with strategies written in Lua (`lua\`) instead of `winws.exe` from [zapret](zapret.md). The `general*.bat` strategies, the lists and `service.bat` are rewritten for it, and the service manager gains a **YouTube WS** mode, on by default: a separate profile for googlevideo (YouTube's video servers) that shrinks the TCP window (`wssize`) to get video through, at some cost in speed. Flowseal's notes for 2.0.0-rc3 (2 December 2026) say it is probably the last candidate; feedback goes to his [discussion #19253](https://github.com/Flowseal/zapret-discord-youtube/discussions/19253).

[`zapret-discord-youtube`](zapret-discord-youtube.md), without a suffix, follows the stable releases (1.10.4 on `winws.exe` when this package was added; see [Release channels](../conventions.md#release-channels)). Its manifest is built for the 1.x layout and accepts only 1.x versions; when Flowseal publishes 2.0.0 as a release, it gets this package's layout by hand. Everything on its page applies here too: the components, the `zapret-discord-youtube` command, updates, data, conflicts and antivirus warnings. This page lists only the differences.

Downloads `zapret-discord-youtube-<version>.zip` from the GitHub release; the SHA-256 was computed from the download (2.0.0-rc3). The release is marked *Pre-release* on GitHub, so `checkver` reads the newest release of any kind from GitHub's API (`$[0].tag_name`) and accepts only tags from 2 up (`2.0.0`, `2.0.1-rc1`...). If Flowseal publishes a 1.x fix after a 2.x candidate, that check finds no version and the package stays where it is until the next 2.x release. Once 2.0.0 is out, this package follows the newest 2.x release, candidate or not; switch to the stable package then (below).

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

- **Shortcut:** *Scoop Apps* gets **zapret-discord-youtube-rc**. The command is the same, `zapret-discord-youtube`: only one of the two packages can be installed.
- **Data:** `%ProgramData%\scoop\persist\zapret-discord-youtube-rc`, with one more file than the stable package: `utils\youtube_ws.enabled`, the YouTube WS mode (`disabled`, `ws-fake`, `ws-disorder`, `ws-disorder2`). The install creates it with upstream's default, `mode=ws-disorder`, when it is not there yet.
- **Processes:** `stop`, `update` and `cleanup` look for `winws2.exe` from this package's folder; `status` shows both `winws.exe` and `winws2.exe`, from any folder, because either would fight this one over the traffic.

## Switching between the two packages

Both install the service `zapret` and the command `zapret-discord-youtube`, so each refuses to install while the other is installed. To switch, from an elevated shell:

```powershell
scoop uninstall -g zapret-discord-youtube        # removes its 'zapret' service, keeps its persist folder
scoop install -g gesu/zapret-discord-youtube-rc
```

and the other way round. On install, each package copies the files it keeps in `persist` from the other package's persist folder when it has none of its own yet: the three `*-user.txt` lists and `game_filter.enabled` (the format is the same in 1.10.4 and 2.0.0). Then install the service again in the service manager (*Install Service*): the strategies are different programs now, and the old choice does not carry over. Strategy names may match, but a 1.x strategy and the 2.x one of the same name are not the same.

## Mirrors

SourceForge's copy of the releases ([zapret-discord-youtube.mirror](https://sourceforge.net/projects/zapret-discord-youtube.mirror/)) had no 2.0.0 candidates on 3 December 2026, so there is no mirror for this package yet.

[All packages](../../README.md#packages)
