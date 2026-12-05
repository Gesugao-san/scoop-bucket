# gsudo

| | |
|---|---|
| Manifest | [`bucket/gsudo.json`](../../bucket/gsudo.json) |
| Upstream | [gerardog/gsudo](https://github.com/gerardog/gsudo) ([gerardog.github.io/gsudo](https://gerardog.github.io/gsudo/), MIT) |
| Install | `scoop install gesu/gsudo   # conflicts with main/gsudo` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=gsudo) (`unigetui://package?manager=scoop&source=gesu&id=gsudo`) |

gsudo is sudo for Windows: `gsudo <command>` runs a command as administrator in the same console window and returns its output there, and plain `gsudo` elevates the current shell (cmd, PowerShell, Git Bash, WSL) until `exit`. It can also open an elevated new window (`--new`), run as SYSTEM (`--system`) or TrustedInstaller (`--ti`), and keep a credentials cache (`gsudo cache on`, ended with `gsudo -k`) so UAC asks once per session. The PowerShell module `gsudoModule` adds `gsudo !!` (elevate the last command) and `Invoke-gsudo`.

**Only `gsudo`.** The package puts `gsudo` on the PATH (Scoop's shim) and links the PowerShell module (`Import-Module gsudoModule`, add it to `$PROFILE`), but adds no `sudo` command, unlike `main/gsudo`. Windows 11 24H2 and later has its own `sudo.exe` in System32 (*Settings > System > For developers*), which comes first on the PATH anyway, and other packages provide a `sudo` too; `gsudo` always means gsudo. gsudo's own `gsudo config PathPrecedence true` would move its folder ahead of System32 in the machine PATH; with a Scoop shim that changes nothing useful, so the package does not do it.

**Portable.** Upstream's portable zip holds one build per architecture (x64, x86, ARM64, and a .NET Framework one, unused); the package takes the right folder. `autoupdate` uses the SHA-256 upstream publishes next to each release (`gsudo.portable.zip.sha256`).

**Scoop Apps shortcut.** Running `gsudo.exe` without arguments elevates the window it runs in, which is not useful from the Start menu, so the *gsudo* shortcut opens a micro-launcher (`gsudo.cmd`, written at install time) that shows what gsudo does with examples, then waits for a key.

**Settings.** `gsudo config` (cache mode and duration, prompt, log level and others) keeps them in the registry, `HKCU\Software\gsudo` (and `HKLM\SOFTWARE\gsudo` with `--global`), not in the app folder: they survive updates and `scoop uninstall`, and nothing is persisted.

**Updates and uninstall.** `scoop update` and `scoop uninstall` first end the credentials cache (`gsudo -k`), whose elevated process runs from the app folder, then stop if gsudo is still running, for example an elevated shell ([`Test-AppBusy.ps1`](../../scripts/common/Test-AppBusy.ps1)).

**Other copies.** The install stops if gsudo is installed without Scoop: its MSI (also what `winget install gerardog.gsudo` installs) or Chocolatey, since both copies would answer `gsudo`. Uninstall that copy first, or set `$env:GESU_ALLOW_EXISTING = '1'` to keep both side by side (whichever comes first on the PATH answers). `main/gsudo` has the same app name, so Scoop itself allows only one of them: `scoop uninstall gsudo` first.

[All packages](../../README.md#packages)
