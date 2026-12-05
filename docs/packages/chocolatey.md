# Chocolatey

| | |
|---|---|
| Manifest | [`bucket/Chocolatey.json`](../../bucket/Chocolatey.json) |
| Upstream | [chocolatey.org](https://chocolatey.org) ([chocolatey/choco](https://github.com/chocolatey/choco), Apache-2.0) |
| Install | `scoop install -g gesu/Chocolatey` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Chocolatey) (`unigetui://package?manager=scoop&source=gesu&id=Chocolatey`) |

[Chocolatey](https://chocolatey.org), the package manager for Windows programs from the [Community Repository](https://community.chocolatey.org/packages). UniGetUI has a **Chocolatey** source; it can use its own bundled copy or a system one.

Downloads the `chocolatey` package itself (`chocolatey.<version>.nupkg`) from the Community Repository, the same file Chocolatey's official `install.ps1` downloads, and runs its `tools\chocolateyInstall.ps1` in Windows PowerShell, as `install.ps1` does. The Community Repository publishes a SHA-512 per package in Base64, which Scoop cannot read, so autoupdate hashes the download itself.

## How it installs

Chocolatey is meant to be installed once per machine, in `%ProgramData%\chocolatey` (`%ChocolateyInstall%`), with its `bin` folder on the system `PATH`, and it updates itself (`choco upgrade chocolatey`). This package keeps it there:

- Global install only, from an elevated shell.
- If `choco.exe` is already there with this version or newer, nothing is installed and Scoop only records the package. If it is older, the setup script updates it in place, keeping its packages, config and sources. So an existing Chocolatey is taken over without a check or an override.
- Scoop never downgrades it, so `choco upgrade chocolatey` and `scoop update -g Chocolatey` can both be used.
- `scoop uninstall -g Chocolatey` leaves Chocolatey and every package it installed in place. Removing Chocolatey means removing its packages first, then its folder and environment variables: follow [Uninstalling Chocolatey](https://docs.chocolatey.org/en-us/choco/uninstallation/).

*Scoop Apps* gets a **Chocolatey** shortcut to `Chocolatey.cmd`, a micro-launcher that shows the version and common commands. `choco` itself comes from Chocolatey's `bin` folder, not from Scoop's shims; most commands need an elevated console.

## Settings and data

Everything is in `%ProgramData%\chocolatey`: packages (`lib`), shims (`bin`), configuration (`config\chocolatey.config`) and logs. Scoop's folder holds only the unpacked package.

## Other buckets

Not in Scoop's official buckets.

[All packages](../../README.md#packages)
