# VCRedist-AIO

| | |
|---|---|
| Manifest | [`bucket/VCRedist-AIO.json`](../../bucket/VCRedist-AIO.json) |
| Upstream | [abbodi1406/vcredist](https://github.com/abbodi1406/vcredist) (Unlicense; Microsoft's runtimes inside) |
| Install | `scoop install -g gesu/VCRedist-AIO           # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=VCRedist-AIO) (`unigetui://package?manager=scoop&source=gesu&id=VCRedist-AIO`) |

*Visual C++ Redistributable Runtimes All-in-One*, an **unofficial** repack by abbodi1406 (built on ricktendo64's AIO): every Visual C++ runtime from 2005 to the current v14 in its newest build, plus the older x86 runtimes 2002 and 2003, VSTOR 2010 (Visual Studio Tools for Office) and the Visual Basic runtimes, without Microsoft's setup wrappers. The point is the builds: Microsoft's last standalone installers ([`VCRedist-2005`](vcredist-2005.md) to [`VCRedist-2013`](vcredist-2013.md)) are older than what it later shipped through Windows Update, and the repack carries those newer builds (2005 8.0.50727.6229, 2008 9.0.30729.7523, 2010 10.0.40219.473, 2012 11.0.61135.400, per its README).

For the official installers instead, use [`VCRedist-All`](vcredist-all.md); the two cannot be installed together (see below).

Downloads the release's own builds: `VisualCppRedist_AIO_x86_x64.exe` (64-bit Windows), `VisualCppRedist_AIO_x86only.exe` (32-bit) and `VisualCppRedist_AIO-arm64.exe` (ARM64), saved as `vcredist-aio.exe`. The hashes match the SHA-256 the release page lists, and autoupdate reads them from there. `checkver` takes GitHub's *latest* release, so the repack's *Insider* releases (v1.100.0 at the time of writing, Windows 10/11 only) are skipped.

**Global install only** (`scoop install -g`, elevated shell). The installer script runs the repack with `/ai /gm2`: every package, silently, without the self-extractor's dialog (switches from the [README](https://github.com/abbodi1406/vcredist#readme)). This takes a few minutes. Any exit code other than 0 or 3010 (restart needed) gets a warning that points to `vcredist-aio /aiD`, which writes a debug log without installing anything. `scoop update VCRedist-AIO` runs the newer release the same way.

## Commands

- `vcredist-aio`: the repack itself, for its other switches (`vcredist-aio /?` lists them), from an elevated shell: `/ai1` updates only the runtimes already installed, `/aiF` repairs them, `/aiR` removes every runtime it knows.

## Conflicts

Before installing, the repack removes the runtimes it considers non-compliant, including those installed by Microsoft's original EXE or MSI setups and older MSI versions. That is what the `VCRedist-*` packages run, so they would stay recorded in Scoop while their runtimes are replaced: a fresh install stops while any of [`VCRedist-All`](vcredist-all.md), [`VCRedist-14`](vcredist-14.md) or `VCRedist-2005` to `VCRedist-2013` is installed. Run `scoop uninstall -g` on them first; the runtimes stay, and the repack updates them. The other way round needs no check: installed after this package, a `VCRedist-*` package finds the same or a newer build and installs nothing.

Scoop's Extras bucket has [`vcredist-aio`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/vcredist-aio.json), the same app to Scoop (see [Compared with other buckets](../compared.md)): uninstall it first.

`scoop uninstall` leaves the runtimes in place, because other programs use them; remove them in *Settings > Apps > Installed apps*, or all at once with `vcredist-aio /aiR` before uninstalling the package.

[All packages](../../README.md#packages)
