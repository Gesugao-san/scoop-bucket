# Browsers-All

| | |
|---|---|
| Manifest | [`bucket/Browsers-All.json`](../../bucket/Browsers-All.json) |
| Install | `scoop install gesu/Browsers-All` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Browsers-All) (`unigetui://package?manager=scoop&source=gesu&id=Browsers-All`) |

The four main browsers of this bucket at once: a package that `depends` on [`Firefox`](firefox.md), [`Google-Chrome`](google-chrome.md), [`Cromite`](cromite.md) and [`LibreWolf`](librewolf.md). Each keeps its profile in Scoop's persist folder and, on its first install, copies the profile of a copy installed without Scoop; see their pages. The other channels (Firefox ESR, Developer, Nightly; Chrome Beta, Dev, Canary) are left out: install them one by one.

Scoop installs nothing without a download, so, like the aliases, the package downloads the bucket's `LICENSE`, pinned to a commit. The browsers update with their own packages (`scoop update *`). `scoop uninstall Browsers-All` removes only this package: the browsers stay.

Not with `extras/firefox` installed: it has the same app name as `gesu/Firefox`, so Scoop counts Firefox as installed and skips it (see [`Firefox`](firefox.md)).

[All packages](../../README.md#packages)
