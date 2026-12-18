# Hardware and monitors

## Machine

| Item | Value |
|---|---|
| Vendor / model | Lenovo Legion 5 Pro 16ITH6 (`82JF`) |
| Firmware | `H1CN58WW`, 2024-04-11 |
| CPU | 11th Gen Intel Core i7-11800H, 8 cores / 16 threads, 2.30 GHz base |
| GPU | NVIDIA GA107BM / GeForce RTX 3050 Mobile (`01:00.0`) |
| Memory | 15.46 GiB usable |
| Swap | 4 GiB zram (`zram0`, zstd) |
| Root | `nvme0n1p2`, 475.9 GB ext4, mounted `/` |
| Boot | `nvme0n1p1`, 1 GB vfat, mounted `/boot` |
| Data | `nvme1n1p2`, 238.5 GB NTFS (not mounted in `lsblk` output) |
| Input | US Colemak (`us` / `colemak`) |

The NVIDIA GPU is driven by `nvidia-open-dkms`. The kernel cmdline sets
`nvidia_drm.modeset=1` and `nvidia_drm.fbdev=1`. `nvidia-prime` provides PRIME
offload (`prime-run`), and `nvidia-settings` is available for configuration.

## Monitors

Configured in `~/.config/hypr/lua/monitors.lua`:

| Output | Mode | Position | Scale | Workspaces |
|---|---|---|---|---|
| `eDP-1` | `2560x1600@165` | `0x0` | `1.6` | 1–5 |
| `DP-2` | `2560x1440@240` | `auto-right` | `1` | 6–10 |

- `eDP-1` is the internal 16" panel; fractional scaling at 1.6.
- `DP-2` is the external 27" panel at native scale.
- Workspace 1 and workspace 6 are the defaults for their monitors.
- `nwg-displays` is installed for a GUI layout editor.
- `ddcutil` can control external monitor brightness/DDC settings; Noctalia has
  `brightness.enable_ddcutil = true`.

### Workspace map

```
eDP-1 (internal)                 DP-2 (external)
┌─────┬─────┬─────┬─────┬─────┐  ┌─────┬─────┬─────┬─────┬─────┐
│  1  │  2  │  3  │  4  │  5  │  │  6  │  7  │  8  │  9  │ 10  │
└─────┴─────┴─────┴─────┴─────┘  └─────┴─────┴─────┴─────┴─────┘
  ALT+A R S T D                    ALT+H N E I O
```

`ALT + SHIFT + <key>` moves the active window to the corresponding workspace.
`SUPER + S` toggles the `special:magic` scratchpad.

### TTY monitor policy

`~/.local/bin/tty-monitor` (manual, not wired in) picks one output for a
cage/kiosk session:

1. A connected `DP-*` output, else
2. `eDP-*`, else
3. `HDMI-*`.
4. Largest physical area wins.

Overrides: `TTY_MONITOR`, `TTY_SCALE`, `WLR_RANDR`. See
[`../configs/terminal-and-multiplexer.md`](../configs/terminal-and-multiplexer.md).

## GPU notes

- `nvidia-open-dkms`, `nvidia-utils`, `nvidia-settings`, `nvidia-prime` are
  explicit packages.
- Suspend/resume/hibernate hooks are enabled as systemd units
  (`nvidia-suspend`, `nvidia-resume`, `nvidia-hibernate`).
- `nvidia_drm.modeset=1` is required for Wayland and is set in the boot entry.
- The desktop runs on the NVIDIA GPU. The Intel iGPU is handled by the in-kernel
  `i915` driver; there is no explicit Intel GPU userspace package. Do not assume
  hybrid graphics is configured beyond the PRIME offload tooling.

## Thermal / power

| Tool | Role |
|---|---|
| `lm_sensors` | Temperature sensors (`lm_sensors.service`) |
| `power-profiles-daemon` | Power profile switching over D-Bus |
| `upower` | Battery/power reporting |
| `btop` | Live CPU/GPU temps, watts, battery |
| `stress` | Stress testing |
| `bolt` | Thunderbolt device authorization |

No custom fan curve or undervolt configuration was found.
