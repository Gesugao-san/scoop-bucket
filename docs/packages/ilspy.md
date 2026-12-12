# ILSpy

| | |
|---|---|
| Manifest | [`bucket/ILSpy.json`](../../bucket/ILSpy.json) |
| Upstream | [icsharpcode/ILSpy](https://github.com/icsharpcode/ILSpy) (MIT) |
| Install | `scoop install gesu/ILSpy   # conflicts with extras/ilspy` |
| UniGetUI | [Open in UniGetUI](https://ges4.github.io/open/unigetui?s=gesu&i=ILSpy) (`unigetui://package?manager=scoop&source=gesu&id=ILSpy`) |

[ILSpy](https://github.com/icsharpcode/ILSpy), the open-source .NET assembly browser and decompiler: decompiles to C# or IL (also ReadyToRun code), decompiles BAML to XAML, searches and analyses usages, and exports assemblies as C# projects. Since 11.x it is built on Avalonia. *ILSpy* shortcut in Scoop Apps, `ILSpy` on the `PATH`. Its command-line sibling is [`ILSpyCmd`](ilspycmd.md); for debugging .NET code there is [`dnSpyEx`](dnspyex.md).

Downloads the framework-dependent release zip for x64 or ARM64 (`ILSpy_windows_<version>-<arch>.zip`). It needs the **.NET 10 runtime** (`Microsoft.NETCore.App` 10.0, roll-forward to newer majors allowed): [`DotNet-Desktop-10`](dotnet-desktop-10.md) installs it, but only globally from an elevated shell, so it is *suggested* rather than a dependency; `pre_install` warns when no .NET 10 or newer runtime is found in `%ProgramFiles%\dotnet`.

**Settings.** ILSpy keeps `ILSpy.xml` in `%APPDATA%\ICSharpCode`, unless an `ILSpy.xml` sits next to `ILSpy.exe`; then it uses that one, and writes its sidecars `ILSpy.Layout.json` (dock layout) and `ILSpy.Bookmarks.json` next to it. The package uses that portable mode: `ILSpy.xml` is persisted (created as an empty `<ILSpy />` root on the first install, which is what ILSpy starts from; ILSpy saves it in place, so the hardlink holds), and the two sidecars, which ILSpy only writes when there is something to save, are copied to `%USERPROFILE%\scoop\persist\ILSpy` in `pre_uninstall` (also run on update) and back in `pre_install`. On the first install, the settings of a standalone ILSpy in `%APPDATA%\ICSharpCode` are copied in; the originals stay.

Extras has [`ilspy`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/ilspy.json) with the same zips; see [compared](../compared.md).

[All packages](../../README.md#packages)
