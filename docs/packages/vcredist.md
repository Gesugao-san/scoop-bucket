# VCRedist

| | |
|---|---|
| Manifest | [`bucket/VCRedist.json`](../../bucket/VCRedist.json) |
| Upstream | see the target package |
| Install | `scoop install -g gesu/VCRedist           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=VCRedist) (`unigetui://package?manager=scoop&source=gesu&id=VCRedist`) |

An alias with nothing of its own: it `depends` on [`VCRedist-14`](vcredist-14.md), the newest Visual C++ runtime, v14 (2015 to 2026). It exists so that the plain name installs the newest version, like `NetFx-4` stands for the newest 4.x. Scoop treats `gesu/VCRedist` and Extras' [`vcredist`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/vcredist.json) (an all-in-one of its own) as the same app: only one can be installed. [`VCRedist-All`](vcredist-all.md) installs every version.

**Global install only** (`scoop install -g`, elevated shell); Scoop installs `VCRedist-14` globally too. Like the `*-All` packages, it downloads only the bucket's `LICENSE`, pinned to a commit. `scoop uninstall VCRedist` removes only the alias: `VCRedist-14` and the runtime stay.

[All packages](../../README.md#packages)
