# Lua

| | |
|---|---|
| Manifest | [`bucket/Lua.json`](../../bucket/Lua.json) |
| Upstream | [lua.org](https://www.lua.org) (MIT); Windows build from [LuaBinaries](https://luabinaries.sourceforge.net/) |
| Install | `scoop install gesu/Lua` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Lua) (`unigetui://package?manager=scoop&source=gesu&id=Lua`) |

Lua: a small, fast scripting language made for embedding, also used on its own. Commands `lua` (interpreter), `luac` (bytecode compiler) and `wlua` (runs a script without a console window), each also under its versioned name (`lua55`, `luac55`, `wlua55`). *Scoop Apps* gets **Lua**: a micro-launcher (`Lua-help.cmd`) that shows how to use the commands and then starts interactive Lua.

Lua.org publishes only source code; it points Windows users to LuaBinaries, which builds the official sources with MinGW. The package takes two LuaBinaries zips from SourceForge: the executables (`_bin`) and the DLL with the import library and headers (`_dllw6_lib`), so C modules can be built against it (`include`, `liblua55.a`, `lua55.dll`). The executables depend only on `MSVCRT.DLL`, part of every Windows. Same files as Scoop's Main bucket (`main/lua`).

## Version

The newest Lua is 5.5.1 (July 2026), but LuaBinaries has not built it yet: its newest Windows build is 5.5.0 (January 2026). `checkver` follows LuaBinaries, so the package moves on when it publishes a new build; the versioned command names (`lua55`) follow along. A build of 5.5.1 from lua.org's sources is planned as a separate package.

## Conflicts

A fresh install stops while another Scoop app owns one of the commands (such as `main/lua`), and warns about a `lua.exe` or `luac.exe` on the PATH installed without Scoop, such as *Lua for Windows* (`%ProgramFiles(x86)%\Lua\5.1`), which puts its own Lua 5.1 on the PATH: whichever comes first on the PATH answers `lua`.

[All packages](../../README.md#packages)
