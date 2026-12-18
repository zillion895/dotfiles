# System services

## Enabled units

Source: `systemctl list-unit-files --state=enabled`.

| Unit | State | Purpose / notes |
|---|---|---|
| `greetd.service` | enabled, running | Display manager; `display-manager.service` links to it |
| `autovt@tty2.service` | enabled | Symlink to `kmsconvt@.service`; gives tty2 a kmscon console |
| `getty@.service` | enabled | Stock getty template for other VTs |
| `iwd.service` | enabled, running | Wireless daemon (`iwctl`); replaces wpa_supplicant |
| `systemd-networkd.service` | enabled, running | Wired/wireless network configuration |
| `systemd-networkd-wait-online.service` | enabled | Blocks `network-online.target` until networkd is online |
| `systemd-network-generator.service` | enabled | Generates network config from kernel cmdline |
| `systemd-resolved.service` | enabled, running | DNS resolver and caching stub |
| `systemd-timesyncd.service` | enabled, running | NTP time sync |
| `bluetooth.service` | enabled, running | BlueZ Bluetooth stack |
| `cups.service` | enabled, running | Printing scheduler |
| `cups.path` | enabled | Socket/path activation for CUPS |
| `avahi-daemon.service` | enabled, running | mDNS/DNS-SD (network discovery) |
| `ollama.service` | enabled, running | Local LLM server (`ollama serve`) |
| `udisks2.service` | enabled, running | Disk/device management for udiskie, etc. |
| `lm_sensors.service` | enabled | Loads sensor modules for temperature monitoring |
| `power-profiles-daemon` | running | Power profile switching over D-Bus (not shown as enabled, but active) |
| `nvidia-suspend.service` | enabled | NVIDIA hooks before suspend |
| `nvidia-resume.service` | enabled | NVIDIA hooks after resume |
| `nvidia-hibernate.service` | enabled | NVIDIA hooks before hibernate |
| `fstrim.timer` | enabled | Periodic SSD TRIM |
| `systemd-userdbd.socket` | enabled | User database lookup service |
| `remote-fs.target` | enabled | Remote filesystem target |
| `avahi-daemon.socket` | enabled | Socket activation for Avahi |
| `cups.socket` | enabled | Socket activation for CUPS |
| `systemd-networkd.socket` | enabled | networkd Varlink/socket interface |
| `systemd-networkd-resolve-hook.socket` | enabled | networkd → resolved hook |
| `systemd-networkd-varlink.socket` | enabled | networkd Varlink |
| `systemd-networkd-varlink-metrics.socket` | enabled | networkd Varlink metrics |
| `systemd-resolved-monitor.socket` | enabled | resolved monitor interface |
| `systemd-resolved-varlink.socket` | enabled | resolved Varlink |

## Running units not necessarily "enabled"

These are active because of D-Bus activation, dependencies, or the boot path:

| Unit | Purpose |
|---|---|
| `accounts-daemon.service` | User account/avatar service (D-Bus) |
| `bolt.service` | Thunderbolt device authorization |
| `dbus-broker.service` | System D-Bus |
| `kmsconvt@tty2.service` | kmscon console on tty2 |
| `polkit.service` | Authorization manager |
| `systemd-journald.service` | Journal/logging |
| `systemd-logind.service` | Sessions, seats, power keys |
| `systemd-udevd.service` | Device event manager |
| `upower.service` | Battery/power information |
| `user@1000.service` | Per-user manager for UID 1000 |

## Notes

- **Network stack:** `iwd` manages Wi-Fi, `systemd-networkd` manages links,
  `systemd-resolved` provides DNS. There is no NetworkManager. `iwctl` is the
  Wi-Fi CLI.
- **Display manager:** `greetd` is enabled; `lightdm` is installed but unused.
- **Console:** `autovt@tty2.service` is overridden to
  `/usr/lib/systemd/system/kmsconvt@.service`, so tty2 is kmscon rather than a
  plain getty. `~/.bash_profile` then starts Zellij on that console.
- **NVIDIA:** the three `nvidia-*` units are standard hooks that save/restore
  GPU state across suspend and hibernate. They are required for reliable
  resume with `nvidia-open-dkms`.
- **Trim:** `fstrim.timer` handles periodic TRIM; `zram-generator` provides the
  4 GiB zram swap device (`zram0`).
- **Ollama:** enabled system-wide, listening locally; Zed uses it for its
  `qwen2.5:3b` model.

## Logs

```sh
journalctl -b -u greetd
journalctl -b -u iwd
journalctl -b -u ollama
journalctl -b -u bluetooth
journalctl -b -u cups
```
