# OpenSSH

| | |
|---|---|
| Manifest | [`bucket/OpenSSH.json`](../../bucket/OpenSSH.json) |
| Upstream | [PowerShell/Win32-OpenSSH](https://github.com/PowerShell/Win32-OpenSSH) (Microsoft; [openssh.com](https://www.openssh.com), SSH-OpenSSH) |
| Install | `scoop install gesu/OpenSSH` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=OpenSSH) (`unigetui://package?manager=scoop&source=gesu&id=OpenSSH`) |

Microsoft's port of [OpenSSH](https://www.openssh.com) to Windows: the client (`ssh`), file transfer (`scp`, `sftp`), key tools (`ssh-keygen`, `ssh-add`, `ssh-keyscan`), `ssh-agent` and the `sshd` server. Windows 10 and 11 include an older build of the same port as optional features (*OpenSSH Client*, on by default, and *OpenSSH Server*); this package gives you the newest release.

Downloads the official zips from the GitHub release (`OpenSSH-Win64.zip`, `OpenSSH-Win32.zip`, `OpenSSH-ARM64.zip`). Upstream tags every release `-Preview`, also those that later ship in Windows; Excavator follows them. Upstream publishes no hash files, so autoupdate hashes the downloads. Same files and hashes as Scoop's Main bucket ([`openssh`](https://github.com/ScoopInstaller/Main/blob/master/bucket/openssh.json), 10.4.0.0p1 as of December 2026).

## Commands and shortcuts

`ssh`, `scp`, `sftp`, `ssh-add`, `ssh-agent`, `ssh-keygen`, `ssh-keyscan`. `sshd` is not put on the `PATH`: it runs as a service (below). *Scoop Apps* gets an **OpenSSH** shortcut to `OpenSSH.cmd`, a micro-launcher that shows the version, which `ssh` a new console finds (`WHERE ssh`) and common commands.

**Windows' own client comes first.** Windows' *OpenSSH Client* lives in `%SystemRoot%\System32\OpenSSH`, which is on the system `PATH`, before Scoop's shims in the user `PATH`: while it is on, `ssh` in a console runs Windows' copy (Git for Windows, VS Code and other tools also pick it). To use this build everywhere, turn off *OpenSSH Client* in *Settings > System > Optional features*; otherwise call `%USERPROFILE%\scoop\shims\ssh.exe` directly. On a fresh install, [`Find-CommandConflict.ps1`](../../scripts/common/Find-CommandConflict.ps1) warns about it, and stops while another Scoop app owns the same shims.

## Settings and data

Keys, `config`, `known_hosts` and `authorized_keys` are in `%USERPROFILE%\.ssh`, shared with Windows' copy; the server's settings in `%ProgramData%\ssh`. Nothing is kept in the Scoop folder.

## ssh-agent and sshd

Neither service is set up by this package. Windows' own `ssh-agent` service (*OpenSSH Authentication Agent*, disabled by default) talks over the same named pipe, so this package's `ssh-add` and `ssh` work with it: `Get-Service ssh-agent | Set-Service -StartupType Automatic -PassThru | Start-Service`, elevated.

For a server, install globally, so the service runs from `%ProgramData%\scoop` and not from your profile, and run upstream's script, elevated; turn Windows' *OpenSSH Server* off first, since both register a service called `sshd`:

```powershell
scoop install -g gesu/OpenSSH
& "$env:ProgramData\scoop\apps\OpenSSH\current\install-sshd.ps1"
Start-Service sshd
```

The services point at the `current` folder and keep working after updates, but `scoop update -g OpenSSH` cannot replace files while they run: stop them first (`Stop-Service sshd, ssh-agent`). Before uninstalling, run `uninstall-sshd.ps1` from the same folder. Windows Firewall needs a rule for TCP port 22 (`New-NetFirewallRule -Name sshd -DisplayName 'OpenSSH Server' -Protocol TCP -LocalPort 22 -Action Allow -Direction Inbound`).

## Conflicts

Scoop's Main bucket has [`openssh`](https://github.com/ScoopInstaller/Main/blob/master/bucket/openssh.json), the same files, with `sshd` and the helpers also as shims; Scoop treats it and `gesu/OpenSSH` as the same app. Git for Windows ships its own `ssh` in its `usr\bin`, used by Git unless `core.sshCommand` says otherwise.

[All packages](../../README.md#packages)
