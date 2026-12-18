# System

Hardware, display layout, boot, kernel, and network.

| Document | Contents |
|---|---|
| [`hardware-and-monitors.md`](hardware-and-monitors.md) | Laptop specs, GPU, disks, monitor modes, workspace mapping, TTY monitor policy |
| [`boot-and-kernel.md`](boot-and-kernel.md) | systemd-boot, Secure Boot, kernel cmdline, mkinitcpio, zram, network stack |
| [`research-notes/`](research-notes/README.md) | Space for hardware/boot research |

## Snapshot

| Item | Value |
|---|---|
| Model | Lenovo Legion 5 Pro 16ITH6 |
| CPU | Intel Core i7-11800H, 8C/16T |
| GPU | NVIDIA RTX 3050 Mobile (GA107BM), `nvidia-open-dkms` |
| RAM | 16 GiB + 4 GiB zram |
| Root disk | 476.9 GB NVMe, ext4 |
| Data disk | 238.5 GB NVMe, NTFS |
| Boot | 1 GB vfat ESP, systemd-boot |
| Secure Boot | Enabled, keys managed by `sbctl` (Microsoft vendor keys retained) |
| Kernel | `7.2.11-arch1-1` |
| Network | `iwd` + `systemd-networkd` + `systemd-resolved` |
| Firewall | None configured (no `ufw`/`nftables` service) |
| Display | Hyprland on Wayland, two outputs |
