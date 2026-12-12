# Mono.Nat

| | |
|---|---|
| Manifest | [`bucket/Mono.Nat.json`](../../bucket/Mono.Nat.json) |
| Upstream | [alanmcgovern/Mono.Nat](https://github.com/alanmcgovern/Mono.Nat) (Alan McGovern and contributors, MIT) |
| Install | `scoop install gesu/Mono.Nat   # needs the .NET SDK: scoop install -g gesu/DotNet-SDK-10` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=Mono.Nat) (`unigetui://package?manager=scoop&source=gesu&id=Mono.Nat`) |

The console sample of [Mono.Nat](https://github.com/alanmcgovern/Mono.Nat), the .NET library for automatic port forwarding over **UPnP** and **NAT-PMP** (used by [`MonoTorrent-Samples`](monotorrent-samples.md)). Command `mono-nat`; *Mono.Nat (sample)* in Scoop Apps runs it and keeps the window open. The package name keeps upstream's spelling with the dot.

`mono-nat` searches the network for routers that speak UPnP or NAT-PMP, prints each one it finds with its external IP, then **creates a test port mapping on it and deletes it again**: running it changes the router's port forwarding for a moment. It is a quick way to see whether a router's UPnP or NAT-PMP works at all.

**Built at install time.** Upstream ships only the library (on NuGet) and no programs, so the package downloads the release's source zip from GitHub and runs `dotnet publish` on the sample project(s): Release, for `win-x64` or `win-arm64`, **self-contained** into the app's `bin` folder, after which the sources are deleted. The result needs no .NET runtime, but the install needs the **.NET SDK 8 or newer** and internet access (NuGet packages and the runtime pack come from nuget.org). [`DotNet-SDK-10`](dotnet-sdk-10.md) installs the SDK, but only globally from an elevated shell, so it is *suggested*; `pre_install` stops with that command when no SDK is found. `checkver` reads the newest stable version of the library from NuGet's search API; the release tags are `release-v<version>`. The sample targets .NET 6, which is out of support; the package retargets it to .NET 8 (`-p:TargetFrameworks=net8.0`). Building was tried on Linux, cross-publishing for `win-x64` with the .NET 10 SDK; it is not tested on Windows.

Not in Scoop's official buckets.

[All packages](../../README.md#packages)
