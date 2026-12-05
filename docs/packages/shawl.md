# Shawl

| | |
|---|---|
| Manifest | [`bucket/Shawl.json`](../../bucket/Shawl.json) |
| Upstream | [mtkennerly/shawl](https://github.com/mtkennerly/shawl) (MIT) |
| Install | `scoop install -g gesu/Shawl                   # global for services; or without -g for the command alone` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Shawl) (`unigetui://package?manager=scoop&source=gesu&id=Shawl`) |

Shawl wraps any command as a Windows service. Windows expects a service to talk to the Service Control Manager, which ordinary console programs (such as RustDesk's `hbbs` and `hbbr`) do not; Shawl does that for them: it starts the command in a chosen folder, restarts it when it exits with an error, writes logs, and on stop sends Ctrl-C first and kills it only after a timeout. Unlike WinSW and NSSM it needs no setup of its own: `shawl add` is a convenience around `sc create`, and the service's command line is the whole configuration.

The package installs upstream's single `shawl.exe` (x64 or 32-bit; no ARM64 build). `shawl` is on the `PATH`; the shortcut *Shawl* in *Scoop Apps* opens a micro-launcher with its help and an example. [Extras' `shawl`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/shawl.json) is the same program; here it is a dependency of [`RustDesk-Server-Service`](rustdesk-server-service.md), which registers its services with it.

## Services and updates

A service registered with Shawl runs `shawl.exe` from this package's `current` folder. Install Shawl **globally** (`-g`, elevated shell) for services: a service runs as SYSTEM or another service account, and its program must sit where only administrators can change it (`%ProgramData%\scoop\apps`, not your profile). Packages that depend on it install it globally themselves.

- **Update:** Scoop refuses to update a package while a program from its folder runs ([Workaround for #2952](https://github.com/ScoopInstaller/Scoop/blob/master/libexec/scoop-update.ps1)), so stop the services that use Shawl first (`sc.exe stop <name>`), then `scoop update -g Shawl`, then start them again (`sc.exe start <name>`). The services keep pointing to `current`, so they use the new version.
- **Uninstall:** `scoop uninstall` stops while any service still points into this package's folder (its `ImagePath` in `HKLM\SYSTEM\CurrentControlSet\Services`), and names them: they would stop working. Uninstall the packages that registered them first.
- **Logs:** by default Shawl writes `shawl_for_<service>_*.log` next to `shawl.exe`, that is into this package's version folder, which an update replaces. Give your services `--log-dir` with a folder of their own (`RustDesk-Server-Service` uses its persist folder).

There are no settings to persist: each service's options are in its own command line.

## Updates

`checkver` follows upstream's latest GitHub release; upstream publishes no hashes, they come from downloading the zips. No mirror.

[All packages](../../README.md#packages)
