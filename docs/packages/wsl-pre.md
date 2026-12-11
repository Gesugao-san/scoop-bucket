# WSL-pre

| | |
|---|---|
| Manifest | [`bucket/WSL-pre.json`](../../bucket/WSL-pre.json) |
| Upstream | [microsoft/WSL](https://github.com/microsoft/WSL) (MIT) |
| Install | `scoop install -g gesu/WSL-pre` (elevated) |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=WSL-pre` |

The [Windows Subsystem for Linux](https://learn.microsoft.com/windows/wsl/): the WSL service, `wsl.exe`, WSLg (Linux GUI apps) and the Linux kernel, from Microsoft's GitHub releases. This package follows every release, pre-releases included (`checkver` takes the newest entry of the GitHub releases API); [`WSL`](wsl.md) is the other channel. The two install the same Windows component and cannot be installed together.

## How it installs

Global only, from an elevated shell. Downloads upstream's MSI (`wsl.<version>.0.x64.msi`, `.arm64.msi`; hashes computed from the downloads, upstream publishes none) and runs it with `msiexec /i /quiet /norestart`. If WSL of this version or newer is already installed, from the Microsoft Store (the `MicrosoftCorporationII.WindowsSubsystemForLinux` package) or from an MSI, nothing is installed and Scoop only records the package, so taking over an existing WSL is safe. A restart is asked for when the installer needs one.

WSL needs virtualization enabled in the firmware and the *Virtual Machine Platform* feature. On a PC where WSL never ran, run `wsl --install --no-distribution` once and restart; then install distributions with `wsl --install <name>`. *Scoop Apps* gets a **WSL pre-release** shortcut that shows `wsl --version` and common commands.

## Updates

Update with `scoop update -g WSL-pre`. `wsl --update` updates the same component from the Store or GitHub behind Scoop's back; that does no harm (the next `scoop update` sees a newer WSL and installs nothing), but the version Scoop shows is then behind.

## Uninstalling

`scoop uninstall -g WSL-pre` leaves WSL and every distribution in place, like the bucket's runtime packages. Remove WSL in *Settings > Apps* if you want to; distributions keep their virtual disks where they were installed.

## Settings and data

`%USERPROFILE%\.wslconfig` (global settings) and each distribution's `/etc/wsl.conf`; distribution disks (`ext4.vhdx`) live where they were installed. All outside Scoop.

Not in Scoop's official buckets.

[All packages](../../README.md#packages)
