# RustDesk-Server

| | |
|---|---|
| Manifest | [`bucket/RustDesk-Server.json`](../../bucket/RustDesk-Server.json) |
| Upstream | [rustdesk.com/docs/en/self-host](https://rustdesk.com/docs/en/self-host/) ([rustdesk/rustdesk-server](https://github.com/rustdesk/rustdesk-server), AGPL-3.0) |
| Install | `scoop install gesu/RustDesk-Server` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=RustDesk-Server) (`unigetui://package?manager=scoop&source=gesu&id=RustDesk-Server`) |

RustDesk Server OSS, the self-hosted servers for [`RustDesk`](rustdesk.md) clients: `hbbs`, the ID (rendezvous) server, which tells clients how to reach each other, and `hbbr`, the relay for connections that cannot go direct. With them, IDs and relayed traffic go through your own machine instead of RustDesk's public servers. A white (public) IP or port forwarding is needed for clients outside your network.

The package installs upstream's Windows zip (`rustdesk-server-windows-x86_64-unsigned.zip`, x64 only; as the name says, `hbbs.exe`, `hbbr.exe` and `rustdesk-utils.exe` carry no Authenticode signature). The zip also holds upstream's GUI installer, `RustDeskServer.Setup.exe`, which installs a second copy under `%ProgramFiles%`; the package deletes it.

## Running

The shortcut *RustDesk Server* in *Scoop Apps* opens a micro-launcher that:

1. changes to the data folder, `%USERPROFILE%\scoop\persist\RustDesk-Server\data` (both programs keep their files in the folder they start in);
2. starts `hbbs` and `hbbr`, each in a window of its own, unless they are already running;
3. waits for `hbbs` to write its key pair on the first start, then shows the public key and the ports.

The servers run while their windows are open; closing a window stops that server, and they do not start with Windows on their own. For that, install [`RustDesk-Server-Service`](rustdesk-server-service.md) instead: the same servers as Windows services, which copies this package's key pair on install. Only one of the two can be installed.

`rustdesk-utils` is on the `PATH`: `rustdesk-utils genkeypair`, `rustdesk-utils validatekeypair <public> <secret>`, `rustdesk-utils doctor <host>`. `hbbs` and `hbbr` are not, because started from another folder they would create a new key pair there.

## Ports and clients

| Port | Protocol | Used by |
|---|---|---|
| 21115 | TCP | `hbbs`: NAT type test |
| 21116 | TCP and UDP | `hbbs`: ID registration, heartbeats, hole punching |
| 21117 | TCP | `hbbr`: relay |
| 21118, 21119 | TCP | web client only |

Windows Firewall asks on the first start of each server; allow them for the networks the clients come from, and forward the ports on the router for clients outside. In each client: *Settings > Network > ID/Relay server*: *ID server* = this machine's address, *Key* = the public key the launcher shows (`id_ed25519.pub`). The relay server field can stay empty: `hbbs` then names no relay (`get_relay_server` returns nothing without `-r`), and the clients use the ID server's host for it.

## Data

The data folder holds the key pair (`id_ed25519`, `id_ed25519.pub`) and the peer database (`db_v2.sqlite3`). Back up the key pair: with a new key every client has to be set up again. `scoop update` keeps the folder; `scoop uninstall -p` deletes it.

## Programs installed outside Scoop

A fresh install stops when `RustDesk-Server-Service` is installed (same servers, same ports), and when upstream's GUI installer copy is installed (uninstall entry *RustDesk Server…*): its own `hbbs` and `hbbr` would hold the same ports. `$env:GESU_ALLOW_EXISTING = '1'` only lets both copies exist side by side, without taking the other over. To move, copy `id_ed25519` and `id_ed25519.pub` from that copy's folder into the data folder above before installing (see [Moving from a standalone install](../migrating.md)), so the clients keep working, then uninstall it.

## Updates

`checkver` follows upstream's latest GitHub release. Upstream publishes no hashes; the hash comes from downloading the zip. No mirror. The UniGetUI ID `rustdesk-server` has no icon in UniGetUI's database yet.

[All packages](../../README.md#packages)
