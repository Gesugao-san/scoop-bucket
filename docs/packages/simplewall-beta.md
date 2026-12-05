# simplewall-beta

| | |
|---|---|
| Manifest | [`bucket/simplewall-beta.json`](../../bucket/simplewall-beta.json) |
| Upstream | [henrypp/simplewall](https://github.com/henrypp/simplewall) (Henry++, GPL-3.0) |
| Install | `scoop install gesu/simplewall-beta` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=simplewall-beta) (`unigetui://package?manager=scoop&source=gesu&id=simplewall-beta`) |

The beta builds of [simplewall](simplewall.md): the newest release upstream publishes, stable or not. Today that is the 3.9 branch (3.9.2.1, 21 November 2026), which upstream's own history marks *Beta*; the stable package stays on 3.8.7. Everything else (portable settings, filters removed on uninstall, startup task, warnings about other firewalls) works as in [`simplewall`](simplewall.md).

## Differences from simplewall

- **Builds:** the 3.9 archive holds only `64` and `ARM64` builds; there is no 32-bit simplewall-beta.
- **Version check:** `checkver` reads the newest entry of upstream's GitHub release list (`/releases`, not `/releases/latest`), so it follows the betas. When upstream publishes a stable release newer than the betas, this package takes that too.
- **Settings:** kept in `%USERPROFILE%\scoop\persist\simplewall-beta`, apart from the stable package's.
- **Shortcut:** *simplewall beta* in *Scoop Apps*.

## Only one of the two

`simplewall` and `simplewall-beta` both add the `simplewall` command and own the same WFP filters, so a fresh install of one stops while the other is installed (as `MTKClient` and `MTKClient-Git` do). To switch, keep the rules, uninstall the one, install the other:

```cmd
mkdir "%USERPROFILE%\scoop\persist\simplewall-beta"
copy "%USERPROFILE%\scoop\persist\simplewall\*" "%USERPROFILE%\scoop\persist\simplewall-beta"
scoop uninstall simplewall
scoop install gesu/simplewall-beta
```

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\scoop\persist\simplewall-beta" | Out-Null
Copy-Item "$env:USERPROFILE\scoop\persist\simplewall\*" "$env:USERPROFILE\scoop\persist\simplewall-beta"
scoop uninstall simplewall
scoop install gesu/simplewall-beta
```

`scoop uninstall` removes the filters, so the PC goes without simplewall's rules until the other package enables them again. Profiles written by 3.9 may not load in 3.8.7; keep a copy of `profile.xml` before going back.

Upstream's hash file (`simplewall-<version>.sha256`) is checked as for the stable package. Neither Scoop's Extras nor winget carries the betas.

[All packages](../../README.md#packages)
