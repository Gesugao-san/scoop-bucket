# MonoTorrent-Samples

| | |
|---|---|
| Manifest | [`bucket/MonoTorrent-Samples.json`](../../bucket/MonoTorrent-Samples.json) |
| Upstream | [alanmcgovern/monotorrent](https://github.com/alanmcgovern/monotorrent) (Alan McGovern and contributors, MIT) |
| Install | `scoop install gesu/MonoTorrent-Samples   # needs the .NET SDK: scoop install -g gesu/DotNet-SDK-10` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=MonoTorrent-Samples) (`unigetui://package?manager=scoop&source=gesu&id=MonoTorrent-Samples`) |

The samples of [MonoTorrent](https://github.com/alanmcgovern/monotorrent), the cross-platform BitTorrent library for .NET (BitTorrent v1 and v2, DHT, magnet links, streaming, uTP; port forwarding through [`Mono.Nat`](mono.nat.md)):

| Command | Scoop Apps | Sample |
|---|---|---|
| `monotorrent-client` | *MonoTorrent Client (sample)* | Console client: loads every `.torrent` in `Torrents` and downloads into `Downloads`, with live status |
| `monotorrent-tracker` | *MonoTorrent Tracker (sample)* | HTTP and UDP BitTorrent tracker, or a tracker benchmark (asks at start) |
| `monotorrent-dht` | *MonoTorrent DHT (sample)* | Joins the mainline DHT and looks up peers |

They are demonstrations of the library, not finished programs: no settings, and they work in the **current folder**. The Scoop Apps shortcuts start them in the persisted `data` folder, `%USERPROFILE%\scoop\persist\MonoTorrent-Samples\data`: put `.torrent` files into `data\Torrents`, and downloads land in `data\Downloads`; from a console they use the folder you are in.

**Built at install time.** Upstream ships only the library (on NuGet) and no programs, so the package downloads the release's source zip from GitHub and runs `dotnet publish` on the sample project(s): Release, for `win-x64` or `win-arm64`, **self-contained** into the app's `bin` folder, after which the sources are deleted. The result needs no .NET runtime, but the install needs the **.NET SDK 8 or newer** and internet access (NuGet packages and the runtime pack come from nuget.org). [`DotNet-SDK-10`](dotnet-sdk-10.md) installs the SDK, but only globally from an elevated shell, so it is *suggested*; `pre_install` stops with that command when no SDK is found. `checkver` reads the newest stable version of the library from NuGet's search API; the release tags are `release-v<version>`. The three samples share one self-contained runtime in `bin` (about 75 MB in all, instead of about 65 MB each as single-file builds); the benchmark sample is left out. Building was tried on Linux, cross-publishing for `win-x64` with the .NET 10 SDK; it is not tested on Windows.

The finished BitTorrent clients in this bucket are [`Tixati`](tixati.md) and its siblings. Not in Scoop's official buckets.

[All packages](../../README.md#packages)
