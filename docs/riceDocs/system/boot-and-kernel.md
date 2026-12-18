# Boot, kernel, and network

## Bootloader

**systemd-boot 262.1-1-arch** on the 1 GB vfat ESP (`/boot`).

`/boot/loader/loader.conf`:

```ini
default arch.conf

timeout 0
console-mode keep
```

`/boot/loader/entries/arch.conf`:

```ini
title	Arch Linux
linux	/vmlinuz-linux
initrd	/intel-ucode.img
initrd	/initramfs-linux.img
options	root=UUID=f99a1c9f-f04f-4314-98d1-464b1628d6da rw loglevel=3 quiet nvidia_drm.modeset=1 nvidia_drm.fbdev=1 nowatchdog
```

Kernel cmdline, live:

```
initrd=\intel-ucode.img initrd=\initramfs-linux.img
root=UUID=f99a1c9f-f04f-4314-98d1-464b1628d6da rw loglevel=3 quiet
nvidia_drm.modeset=1 nvidia_drm.fbdev=1 nowatchdog
```

| Option | Purpose |
|---|---|
| `root=UUID=…` | Root ext4 by UUID |
| `rw` | Mount root read-write |
| `quiet` / `loglevel=3` | Quiet boot |
| `nvidia_drm.modeset=1` | KMS for NVIDIA on Wayland |
| `nvidia_drm.fbdev=1` | Framebuffer device for the NVIDIA DRM driver |
| `nowatchdog` | Disable watchdog (reduces overhead/instability) |

The `timeout 0` means the menu is effectively immediate; hold a key during boot
to get the systemd-boot menu.

## Secure Boot

`bootctl status` and `sbctl status`:

| Item | Value |
|---|---|
| Firmware | UEFI 2.70 (INSYDE) |
| Secure Boot | **enabled (user)** |
| Setup Mode | disabled |
| Vendor keys | Microsoft |
| `sbctl` | installed |
| TPM2 | supported |
| Measured UKI / OS | no (classic kernel + initramfs, not a UKI) |

Kernel and initramfs live on the ESP (`/vmlinuz-linux`,
`/initramfs-linux.img`), with `intel-ucode.img` loaded first. Since Secure Boot
is enabled in user mode, `sbctl` is the tool to inspect/re-enroll keys:

```sh
sbctl status
sbctl list-files
sudo sbctl verify
```

No unified kernel image (UKI) is configured.

## Kernel and initramfs

| Item | Value |
|---|---|
| Kernel | `linux 7.2.11.arch1-1` |
| Headers | `linux-headers 7.2.11.arch1-1` |
| Microcode | `intel-ucode 20260925-1` |
| Firmware | `linux-firmware 20260916-1` |

`/etc/mkinitcpio.conf`:

```ini
MODULES=()
BINARIES=()
FILES=()
HOOKS=(base udev autodetect microcode modconf kms keyboard keymap consolefont block filesystems fsck)
```

No custom modules or files. The `microcode` hook and the explicit
`intel-ucode.img` initrd provide CPU microcode updates.

## Storage and memory

`/etc/fstab`:

```fstab
UUID=f99a1c9f-f04f-4314-98d1-464b1628d6da  /      ext4  rw,relatime                        0 1
UUID=3C45-A0F4                             /boot  vfat  rw,relatime,fmask=0022,dmask=0022,codepage=437,iocharset=ascii,shortname=mixed,utf8,errors=remount-ro  0 2
```

- Root: ext4 on `nvme0n1p2`.
- ESP: vfat on `nvme0n1p1`.
- Data: 238.5 GB NTFS on `nvme1n1p2` (not auto-mounted in fstab).
- Swap: `zram0`, 4 GiB, zstd (`/etc/systemd/zram-generator.conf`:

  ```ini
  [zram0]
  compression-algorithm = zstd
  ```

  ).
- `fstrim.timer` is enabled for periodic SSD TRIM.
- `udisks2` + `udiskie` handle removable disks/automount.

## Network stack

There is **no NetworkManager**. The stack is:

| Component | Role | Config |
|---|---|---|
| `iwd` | Wi-Fi daemon (`iwctl`) | `/etc/iwd/main.conf`: `BandModifier5GHz=2.0` |
| `systemd-networkd` | DHCP, routes, links | `/etc/systemd/network/20-*.network` |
| `systemd-resolved` | DNS stub + cache | `/etc/resolv.conf` → `/run/systemd/resolve/stub-resolv.conf` |
| `systemd-timesyncd` | NTP | defaults |
| `avahi-daemon` | mDNS/DNS-SD | defaults |

networkd profiles use `DHCP=yes`, `MulticastDNS=yes`, and explicit route metrics
so Ethernet is preferred over Wi-Fi, and Wi-Fi over WWAN:

| Interface type | Route metric |
|---|---|
| Ethernet | 100 |
| Wi-Fi | 600 |
| WWAN | 700 |

Current link (observed): `wlan0` on `SnowgardenNew`, `192.168.94.57/20`,
gateway `192.168.80.1`, DNS `8.8.8.8` plus two ISP resolvers.

> `systemd-networkd-wait-online.service` is enabled but logged a failure
> (`status=1`) on one boot even though the link was routable. It only gates
> `network-online.target`; the network itself came up. If boot ordering starts
> to matter, check `journalctl -u systemd-networkd-wait-online`.

## Firewall

No firewall service (`ufw`, `firewalld`, `nftables`) was found enabled or
running. Network exposure is whatever the listening services expose — notably
`ollama` (local) and any dev servers started manually. Consider a firewall if
the machine is used on untrusted networks.

## Useful commands

```sh
bootctl status
sbctl status
cat /proc/cmdline
mkinitcpio -P                 # rebuild initramfs (as root)
systemctl status systemd-networkd systemd-resolved iwd
networkctl status
iwctl station wlan0 show
resolvectl status
timedatectl
```
