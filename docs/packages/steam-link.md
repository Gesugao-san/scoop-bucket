# Steam-Link

| | |
|---|---|
| Manifest | [`bucket/Steam-Link.json`](../../bucket/Steam-Link.json) |
| Upstream | [store.steampowered.com/remoteplay](https://store.steampowered.com/remoteplay) (Valve, freeware) |
| Install | `scoop install gesu/Steam-Link` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Steam-Link) (`unigetui://package?manager=scoop&source=gesu&id=Steam-Link`) |

Steam Link: Valve's app that plays games from another PC running Steam on this one, streamed over the local network (Steam Remote Play): pair it with the gaming PC by PIN, then use controllers, keyboard and mouse here. *Scoop Apps* gets **Steam Link**. Windows 10 and later; Valve strongly recommends a wired network.

Downloads `SteamLink.zip` from Valve's `media.steampowered.com/steamlink/windows/latest/`, the address Valve gives in its Steam Link announcements. It always holds the newest version and has no versioned twin, so the manifest pins the hash of the current file (version 1.4.5, from the MSI inside); when Valve replaces it, the bucket's hash check notices, and the manifest gets the new version and hash. There is no `checkver`: Valve publishes the version only in forum announcements.

The zip holds Valve's MSI and a `setup.exe` that runs it. `pre_install` unpacks the MSI (lessmsi) instead, so nothing is installed into Program Files and an update is a plain `scoop update Steam-Link` (Valve's own copy has to be uninstalled before each update). The MSI's `steamlink://` link handler is not registered.

## Settings and data

Steam Link keeps its settings and paired computers in your user profile under AppData, outside `persist`; they survive updates and are shared with Valve's installed copy. `scoop update` stops while Steam Link runs.

## Conflicts

If Valve's installed Steam Link is found (*Steam Link* in the Uninstall list), a fresh install warns: both work and share settings, but one is enough.

[All packages](../../README.md#packages)
