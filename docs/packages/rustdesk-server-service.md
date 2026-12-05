# RustDesk-Server-Service

| | |
|---|---|
| Manifest | [`bucket/RustDesk-Server-Service.json`](../../bucket/RustDesk-Server-Service.json) |
| Upstream | [rustdesk.com/docs/en/self-host](https://rustdesk.com/docs/en/self-host/) ([rustdesk/rustdesk-server](https://github.com/rustdesk/rustdesk-server), AGPL-3.0) |
| Install | `scoop install -g gesu/RustDesk-Server-Service    # global, elevated shell` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=RustDesk-Server-Service) (`unigetui://package?manager=scoop&source=gesu&id=RustDesk-Server-Service`) |

[RustDesk-Server](rustdesk-server.md) as Windows services: `hbbs` (ID server) and `hbbr` (relay) start with Windows and run without open windows or a signed-in user. Same files as `RustDesk-Server` (upstream's x64 zip, the GUI installer deleted); only one of the two can be installed. Ports, client settings and `rustdesk-utils` are as described there.

**Global install only** (`scoop install -g`, elevated shell): the services run programs from Scoop's folder, which must be one that only administrators can change (`%ProgramData%\scoop\apps`). It depends on [`Shawl`](shawl.md), which Scoop installs globally with it.

## What Scoop registers

| Service | Runs | Account |
|---|---|---|
| `RustDesk-hbbs` (*RustDesk Server: hbbs (ID server)*) | `shawl.exe run … --cwd <data> --log-dir <logs> --restart-delay 5000 -- …\current\hbbs.exe` | Local Service |
| `RustDesk-hbbr` (*RustDesk Server: hbbr (relay)*) | the same with `hbbr.exe` | Local Service |

- **Automatic start** with Windows. Shawl restarts a server that exits with an error, after 5 seconds.
- **Local Service, not SYSTEM:** both servers face the internet, so they run under the restricted *Local Service* account (as Shawl's own documentation recommends). It gets modify rights on the persist folder only (`icacls … /grant *S-1-5-19:(OI)(CI)M`), and read access to the program files, as every user has.
- **Working folder:** `%ProgramData%\scoop\persist\RustDesk-Server-Service\data`, where the servers keep the key pair (`id_ed25519`, `id_ed25519.pub`) and the peer database (`db_v2.sqlite3`). The persisted `data` folder is the same one, also reachable as `current\data`.
- **Logs:** `%ProgramData%\scoop\persist\RustDesk-Server-Service\logs` (`shawl_for_RustDesk-hbbs_*.log` and so on, with the servers' own output), rotated by Shawl at 2 MB.
- **Firewall:** one inbound rule per program, named like the service. Forward TCP 21115, 21116, 21117 and UDP 21116 on the router for clients outside your network.

The services are created only when they do not exist yet; an update keeps them and their settings (for example a different account set in `services.msc`) and only starts them again. `scoop uninstall` (not `scoop update`) stops and deletes both services and their firewall rules, when they run this package's files. `scoop uninstall -p` also deletes the data and logs.

The shortcut *RustDesk Server (services)* in *Scoop Apps* opens a micro-launcher that shows the state of both services, the public key for the clients and the ports.

## Moving from RustDesk-Server

A fresh install copies `id_ed25519`, `id_ed25519.pub` and `db_v2.sqlite3` from `%USERPROFILE%\scoop\persist\RustDesk-Server\data` (of the user who runs the install) when the data folder has no key pair yet, so the clients keep their key. The originals stay. Close the `hbbs` and `hbbr` windows and run `scoop uninstall RustDesk-Server` (without `-p`) first: the install stops while `RustDesk-Server` is installed.

## Updating and uninstalling

Scoop refuses to update or uninstall while programs from the package's folder run, and the services always do; the same goes for `Shawl`. From an elevated shell:

```powershell
sc.exe stop RustDesk-hbbs
sc.exe stop RustDesk-hbbr
scoop update -g RustDesk-Server-Service    # or scoop update -g Shawl, or scoop uninstall -g RustDesk-Server-Service
```

An update of this package starts the services again in `post_install`; after updating only `Shawl`, start them yourself (`sc.exe start RustDesk-hbbs`, `sc.exe start RustDesk-hbbr`).

## Programs installed outside Scoop

A fresh install stops when `RustDesk-Server` is installed, and when upstream's GUI installer copy is installed (uninstall entry *RustDesk Server…*). There is no override: both would hold the same ports. To move from the GUI copy, copy its `id_ed25519` and `id_ed25519.pub` into `%ProgramData%\scoop\persist\RustDesk-Server-Service\data` before installing (see [Moving from a standalone install](../migrating.md)), then uninstall it.

## Updates

As for [`RustDesk-Server`](rustdesk-server.md): `checkver` follows upstream's latest GitHub release, the hash comes from downloading the zip. No mirror.

[All packages](../../README.md#packages)
