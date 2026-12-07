# zapret-discord-youtube-rc

| | |
|---|---|
| Manifest | [`bucket/zapret-discord-youtube-rc.json`](../../bucket/zapret-discord-youtube-rc.json) |
| Install | `scoop install -g gesu/zapret-discord-youtube-rc   # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=zapret-discord-youtube-rc) (`unigetui://package?manager=scoop&source=gesu&id=zapret-discord-youtube-rc`) |

An alias of [`zapret-discord-youtube-2`](zapret-discord-youtube-2.md): a package with nothing of its own that `depends` on it, so that the old name of the release-candidate package keeps working. See [Aliases](../conventions.md#aliases).

Like the other aliases, it downloads only the bucket's `LICENSE`, pinned to a commit, because Scoop installs nothing without a download. `scoop uninstall -g zapret-discord-youtube-rc` removes only the alias: `zapret-discord-youtube-2` stays.

**Before 7 December 2026** `gesu/zapret-discord-youtube-rc` was a real package (Flowseal's 2.x release candidates); see the [changelog](../../CHANGELOG.md#2026-12-07-zapret-discord-youtube-1-and-2).

[All packages](../../README.md#packages)
