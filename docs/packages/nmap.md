# Nmap

| | |
|---|---|
| Manifest | [`bucket/Nmap.json`](../../bucket/Nmap.json) |
| Upstream | [nmap.org](https://nmap.org) ([nmap/nmap](https://github.com/nmap/nmap), [Nmap Public Source License](https://nmap.org/npsl/)) |
| Install | `scoop install gesu/Nmap` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=Nmap) (`unigetui://package?manager=scoop&source=gesu&id=Nmap`) |

Nmap, the network scanner (host discovery, port scans, service and OS detection, NSE scripts), together with the tools that ship with it: the Zenmap GUI, Ncat (a netcat with SSL and proxies), Nping (packet generation) and Ndiff (compares scan results).

The package unpacks upstream's Windows installer (`nmap-<version>-setup.exe`, NSIS) with 7-Zip instead of running it; upstream no longer publishes a zip for Windows. Its SHA256 was checked against upstream's digest file (`https://nmap.org/dist/sigs/nmap-<version>-setup.exe.digest.txt`). `checkver` reads nmap.org's download page. No mirror: nmap.org is the only official source of Windows builds.

The license is the Nmap Public Source License, which is based on the GPL 2 but adds terms of its own, mainly about redistribution in commercial products, so it has no SPDX identifier; the manifest says `LicenseRef-NPSL` and links to the text in upstream's repository. Main's manifest still says GPL-2.0-only, which was Nmap's license before 7.90.

## Start menu

- **Zenmap** starts the GUI with the Python bundled in `zenmap\bin`; it finds `nmap` through Scoop's shim on the PATH.
- **Nmap** opens a console with Nmap's usage (`Nmap.cmd`, written at install time) and stays open. `nmap`, `ncat`, `nping` and `ndiff` work from any console.

## Npcap

Nmap needs [Npcap](npcap.md) for anything that sends raw packets: SYN scans (`-sS`, the default when elevated), OS detection (`-O`), Nping, ARP discovery on the local network. Without it, Nmap is limited to unprivileged connect scans (`-sT --unprivileged`).

Npcap is a separate, global package: `scoop install -g gesu/Npcap` from an elevated shell. The Nmap manifest suggests it, and after installing warns while the `npcap` service is missing. The Npcap installer bundled in Nmap's setup.exe is removed, together with the rest of the installer's own files. A Npcap installed some other way (by upstream's Nmap or Wireshark installer, say) works just as well.

## Other notes

- **Settings:** Nmap keeps nothing next to its exe. Zenmap stores its settings, profiles and scan history in `%USERPROFILE%\.zenmap`, which Scoop does not manage and `scoop uninstall -p` does not delete.
- **Performance tweaks:** upstream's installer can import `nmap_performance.reg` (more ephemeral ports, a shorter TIME_WAIT). The package does not; to apply it, run as administrator:

  ```cmd
  regedit /s "%USERPROFILE%\scoop\apps\Nmap\current\nmap_performance.reg"
  ```

  ```powershell
  regedit /s "$env:USERPROFILE\scoop\apps\Nmap\current\nmap_performance.reg"
  ```

- **Runtime:** Nmap needs the Visual C++ 2015–2022 runtime; the manifest suggests `extras/vcredist2022`.
- **Antivirus:** Nmap, Ncat and Nping are often flagged as hacking tools (PUA). That is a category label, not a sign that the download was tampered with; the hash is checked against upstream's.

## Copies installed without Scoop

Upstream's installer puts Nmap in `%ProgramFiles(x86)%\Nmap` and on the system PATH, which comes before Scoop's shims, so `nmap` would keep starting that copy. A fresh install stops if it finds one (an Uninstall entry named `Nmap` or `Nmap <version>`): uninstall it in Settings > Apps and keep Npcap, which this package uses too. To keep both copies anyway, run `$env:GESU_ALLOW_EXISTING = '1'` and install again ([Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)). When the install stops, Scoop has already downloaded and unpacked Nmap: `scoop uninstall Nmap`, or the next `scoop install`, cleans that up.

The [Main](https://github.com/ScoopInstaller/Main) bucket's [`nmap`](https://github.com/ScoopInstaller/Main/blob/master/bucket/nmap.json) (7.993 as of November 2026) unpacks the same installer; this package adds the Nmap and Npcap shortcuts and the checks. Both use the app folder `nmap`: `scoop uninstall nmap` first, then `scoop install gesu/Nmap`.

[All packages](../../README.md#packages)
