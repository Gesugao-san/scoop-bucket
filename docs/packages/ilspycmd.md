# ILSpyCmd

| | |
|---|---|
| Manifest | [`bucket/ILSpyCmd.json`](../../bucket/ILSpyCmd.json) |
| Upstream | [icsharpcode/ILSpy](https://github.com/icsharpcode/ILSpy/tree/master/ICSharpCode.ILSpyCmd) (MIT), from [NuGet](https://www.nuget.org/packages/ilspycmd) |
| Install | `scoop install gesu/ILSpyCmd` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=ILSpyCmd) (`unigetui://package?manager=scoop&source=gesu&id=ILSpyCmd`) |

`ilspycmd`, [ILSpy](ilspy.md)'s command-line decompiler: decompiles an assembly to C# (one file, or a whole project with `-p`), lists types, shows IL, and can produce PDBs. On the `PATH` as `ilspycmd`; *ILSpyCmd* in Scoop Apps shows its `--help` and keeps the window open (a micro-launcher written in `pre_install`).

Upstream ships it as a `dotnet tool` on NuGet. Since 11.x the tool package `ilspycmd` points to runtime-specific packages, and `ilspycmd.win-x64` holds a single **native** `ilspycmd.exe` (about 21 MB, ahead-of-time compiled). The package downloads that `.nupkg` (a zip) from NuGet and takes `tools\any\win-x64`, so neither the .NET SDK, `dotnet tool install`, nor a .NET runtime is needed. There is no ARM64 build: on ARM64 the x64 build runs under emulation. The version follows ILSpy's GitHub releases (the NuGet packages carry the same version), and autoupdate builds the NuGet URL from it.

Not in Scoop's official buckets.

[All packages](../../README.md#packages)
