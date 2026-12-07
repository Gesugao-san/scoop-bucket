# VCRedist-All

| | |
|---|---|
| Manifest | [`bucket/VCRedist-All.json`](../../bucket/VCRedist-All.json) |
| Upstream | [Microsoft](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist) (proprietary) |
| Install | `scoop install -g gesu/VCRedist-All           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=VCRedist-All) (`unigetui://package?manager=scoop&source=gesu&id=VCRedist-All`) |

Every Microsoft Visual C++ Redistributable at once, each in its last release: a package that `depends` on [`VCRedist-7.0`](vcredist-7.0.md), [`VCRedist-7.1`](vcredist-7.1.md), [`VCRedist-8`](vcredist-8.md), [`VCRedist-9`](vcredist-9.md), [`VCRedist-10`](vcredist-10.md), [`VCRedist-11`](vcredist-11.md), [`VCRedist-12`](vcredist-12.md) and [`VCRedist-14`](vcredist-14.md) (2015 to 2026). Each of them installs only what Windows does not have yet, for x64 and x86 (on 64-bit and ARM64 Windows) or x86 alone (on 32-bit Windows). Useful on a fresh Windows, before old programs and games ask for a runtime one at a time.

Scoop installs nothing without a download for the current architecture (`Get-SupportedArchitecture` in its `lib/manifest.ps1` stops with *doesn't support current architecture*), so the package downloads one file: this page, pinned to the commit that added the package, saved as `README.md` in the app folder.

**Global install only** (`scoop install -g`, elevated shell), like the packages it installs; Scoop installs the dependencies globally too. Installed without `-g`, the first dependency stops with that message.

The runtimes update with their own packages (`scoop update *`); only `VCRedist-14` still gets new versions. `scoop uninstall VCRedist-All` removes only this package: the `VCRedist-*` packages and the runtimes stay. Remove the packages one by one if you want; the runtimes stay even then (see their pages).

Scoop's Extras bucket has [`vcredist`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/vcredist.json), which does the same with its own packages (see [Compared with other buckets](../compared.md)).

[All packages](../../README.md#packages)
