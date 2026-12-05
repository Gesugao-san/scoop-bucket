# YubiKey-Manager

| | |
|---|---|
| Manifest | [`bucket/YubiKey-Manager.json`](../../bucket/YubiKey-Manager.json) |
| Upstream | [developers.yubico.com/yubikey-manager](https://developers.yubico.com/yubikey-manager/) ([Yubico/yubikey-manager](https://github.com/Yubico/yubikey-manager), BSD-2-Clause) |
| Install | `scoop install gesu/YubiKey-Manager` |
| UniGetUI | [Open in UniGetUI](https://gesugao-san.github.io/open/unigetui?s=gesu&i=YubiKey-Manager) (`unigetui://package?manager=scoop&source=gesu&id=YubiKey-Manager`) |

YubiKey Manager CLI, `ykman`: Yubico's command-line tool for every interface of a YubiKey: the FIDO2 PIN, passkeys and resident SSH keys, OATH (TOTP/HOTP), PIV, OpenPGP, the OTP slots, and which applications are enabled over USB and NFC. It goes with [`KeePassXC`](keepassxc.md) (YubiKey challenge-response to unlock a database) and with SSH keys kept on the key (`ssh-keygen -t ed25519-sk`).

The package unpacks upstream's x64 MSI (`yubikey-manager-<version>-win64.msi`, the only Windows build) with lessmsi instead of running it: `ykman.exe` and its `_internal` folder (PyInstaller). `ykman` is on the `PATH`; the shortcut *YubiKey Manager* in *Scoop Apps* opens a micro-launcher that shows the version, the connected keys (`ykman list`) and common commands, and waits for a key.

Yubico's old graphical YubiKey Manager ([Extras' `yubikey-manager-qt`](https://github.com/ScoopInstaller/Extras/blob/master/bucket/yubikey-manager-qt.json), 1.2.6) is no longer developed; Yubico's graphical tool is now Yubico Authenticator. [Main](https://github.com/ScoopInstaller/Main) has the CLI too, as [`yubikey-manager-cli`](https://github.com/ScoopInstaller/Main/blob/master/bucket/yubikey-manager-cli.json): the same MSI, with `ykman` on the `PATH` and no shortcut (see [Compared with other buckets](../compared.md)).

## Notes

- **FIDO needs an elevated console.** Windows gives only administrators direct access to FIDO security keys, so `ykman fido ...` works only from an elevated console. OATH, PIV, OpenPGP and OTP commands work without it.
- **Settings:** a few in `%USERPROFILE%\.config\ykman`; OATH passwords you choose to remember are in `%USERPROFILE%\.local\share\ykman`, encrypted with a key that `ykman` keeps in Windows Credential Manager. All of it is outside the Scoop folder, so `scoop uninstall` leaves it.

## Programs installed outside Scoop

A fresh install stops (see [Programs installed outside Scoop](../conventions.md#programs-installed-outside-scoop)):

- when Yubico's MSI is installed (found by its uninstall entry, *YubiKey Manager CLI*): it adds its folder to the system `PATH`, which Windows searches before the user `PATH` with Scoop's shims, so its `ykman` would win;
- when Extras' `yubikey-manager-qt` is installed: it puts its own, older `ykman` on the `PATH` too;
- when Main's `yubikey-manager-cli` is installed: it adds the same `ykman` shim, which the package installed last would own, and uninstalling either one would delete it.

`$env:GESU_ALLOW_EXISTING = '1'` only lets both copies exist side by side; it does not take the other copy over, and Scoop never manages it. To move from Yubico's MSI, uninstall it in *Settings > Apps* (see [Moving from a standalone install](../migrating.md)); `ykman` keeps nothing in its install folder, so there is nothing to carry over.

## Updates

`checkver` follows upstream's latest GitHub release (prereleases such as `6.0.0-beta.0` are skipped). Upstream publishes no hash, only a GPG signature (`.msi.sig`, signed by key `20EE 325B 86A8 1BCB D3E5  6798 F043 6709 6FBA 95E8`); the hash comes from downloading the file. The signature of 5.9.2 is good: the key is Dain Nilsson's (Yubico), listed on [Yubico's software signing page](https://developers.yubico.com/Software_Projects/Software_Signing.html) and fetched from keys.openpgp.org. To check it yourself:

```powershell
gpg --keyserver hkps://keys.openpgp.org --recv-keys 20EE325B86A81BCBD3E56798F04367096FBA95E8
gpg --verify yubikey-manager-5.9.2-win64.msi.sig yubikey-manager-5.9.2-win64.msi
```

Mirror: Yubico also publishes the files on [developers.yubico.com](https://developers.yubico.com/yubikey-manager/Releases/); its copy of 5.9.2 has the same SHA-256 as GitHub's, so it is in [`mirrors.psd1`](../../mirrors.psd1) (see [Installing from a mirror](../mirrors.md)).

[All packages](../../README.md#packages)
