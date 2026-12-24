# SL Photon Linux: updates

Packages for computers that already run SL Photon Linux. They get them with **SL Photon Update**, or by typing `photon-update` in a terminal. There is nothing to download by hand.

- `stable`: what every computer receives. `test`: tried here first.
- Every package is signed. The key's fingerprint: `5301 CF6F D6EE EE66 5E9F  4526 F37A 4D23 A41E 150C`

## Installed before 2026-12-24?
Those computers have no SL Photon Update yet. Once, in a terminal:

    curl -fLO https://raw.githubusercontent.com/javsev3-commits/sl-photon/main/add-updates.sh
    sudo bash add-updates.sh

Then restart and open SL Photon Update.

## Other people's work in here
- `sl-photon-proton` is CachyOS's unchanged build of [Proton-CachyOS](https://github.com/CachyOS/proton-cachyos), with another name in Steam and a settings file. It is based on [Proton](https://github.com/ValveSoftware/Proton) by Valve and on [Wine](https://www.winehq.org). The source of each build is at the tag named in the package's `ORIGIN` file. Please do not report its problems to them.
- `linux-cachyos`, `linux-cachyos-headers` and `cachyos-ananicy-rules` are CachyOS's own packages, unchanged. Source: [linux-cachyos](https://github.com/CachyOS/linux-cachyos), [ananicy-rules](https://github.com/CachyOS/ananicy-rules).
- `pahole`, unchanged from CachyOS. Source: [pahole](https://git.kernel.org/pub/scm/devel/pahole/pahole.git).
- `sl-photon-fast-*` are settings from [CachyOS-Settings](https://github.com/CachyOS/CachyOS-Settings) (GPL-3.0), partly changed. The packages hold the readable files themselves.
- `w-eras-mode-omarchy` is built from [Omarchy](https://omarchy.org) (MIT).

SL Photon Linux is a private family project, not connected with any of them.
