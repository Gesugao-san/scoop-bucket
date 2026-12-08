# Ahwoo

| | |
|---|---|
| Manifest | [`bucket/Ahwoo.json`](../../bucket/Ahwoo.json) |
| Upstream | [neutrino.ahwoo.com](https://neutrino.ahwoo.com/) (Ahwoo Limited / RocketWerkz, proprietary) |
| Install | `scoop install gesu/Ahwoo` |
| UniGetUI | `unigetui://package?manager=scoop&source=gesu&id=Ahwoo` |

The Ahwoo desktop client, **Neutrino**, in beta: RocketWerkz's store and launcher, where the free pre-alpha [Kitten Space Agency](https://ahwoo.com/app/100000/kitten-space-agency/) is distributed. Neutrino is the first major release of the client; upstream calls it stable enough for daily use, with parts still changing before it ships.

## How it installs

The download (`AhwooInstaller.exe`, signed by AHWOO LIMITED) is Inno Setup 6.7, too new for innounp and innoextract to unpack, so the package runs it silently (`/VERYSILENT /CURRENTUSER`) and the client lives where its installer puts it, with its own Start menu shortcut. The package adds an *Ahwoo* shortcut to Scoop Apps: a micro-launcher written at install time that starts the client found through its Uninstall entry. The client updates itself; `scoop update Ahwoo` runs the newer installer over it, which upgrades in place, so a copy installed without Scoop is taken over the same way. `scoop uninstall Ahwoo` runs the client's own uninstaller silently; installed games stay where they are, as upstream says.

`checkver` reads the version from the download page, and the hash comes from the SHA-256 that page publishes (checked against the download on 8 Dec 2026). The download URL has no version in it, so a release between `checkver` and the download makes the hash check fail until Excavator catches up.

## Settings and data

Kept by the client itself, outside Scoop (not checked yet: the installer could not be unpacked to look).

[All packages](../../README.md#packages)
