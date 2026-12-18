# Rice Docs

Documentation of the current desktop setup on **archlinux**, written 2026-11-06.
It describes what is installed and configured, where the files live, and how the
pieces fit together. It is a snapshot, not an installer guide.

## Machine

| Item | Value |
|---|---|
| Host | Lenovo Legion 5 Pro 16ITH6 |
| OS | Arch Linux (rolling) |
| Kernel | `7.2.11-arch1-1` |
| CPU | 11th Gen Intel Core i7-11800H (8 cores / 16 threads) |
| GPU | NVIDIA GA107BM / GeForce RTX 3050 Mobile (`nvidia-open-dkms`) |
| Memory | 16 GiB (15 GiB usable) + 4 GiB zram swap |
| Disks | 476.9 GB NVMe (ext4 `/`, vfat `/boot`), 238.5 GB NVMe (NTFS data) |
| Session | Hyprland 0.57.0 on Wayland |
| Shell | fish interactive, bash login |
| Terminal | foot |
| Multiplexer | Zellij (tmux also installed) |
| Bar / shell UI | Noctalia |
| Login | greetd + noctalia-greeter |
| Keyboard | US Colemak (`us` / `colemak`) |

## Documentation map

| Folder | What it covers |
|---|---|
| [`opencode/`](opencode/README.md) | Every change made to OpenCode: friction gate, helper commands, auth, state, logging |
| [`packages/`](packages/README.md) | All 117 explicit pacman packages, AUR and Flatpak, grouped by purpose |
| [`configs/`](configs/README.md) | Hyprland, Noctalia, foot, Zellij, fish, bash, tmux, Yazi, Helix, git, SSH, and more |
| [`systemctlServices/`](systemctlServices/README.md) | Enabled/running system and user units, greetd, login path |
| [`vimShortcutDocumentation/`](vimShortcutDocumentation/README.md) | Neovim/LazyVim config, visual keyboard maps, and full keybinding reference |
| [`rice/`](rice/README.md) | Palette, look and feel, wallpaper, widgets, fonts, prompt, terminal theme |
| [`system/`](system/README.md) | Hardware, monitors, boot, kernel, network stack, power |

Each folder contains a `research-notes/` subfolder reserved for future notes,
experiments, and "how do I configure this" research.

## Conventions

- `~` means `/home/zillion895`.
- Paths are absolute or start with `~`; no path is relative to this document.
- **Secrets are deliberately omitted.** Redacted examples: the OpenCode service
  password, SSH private keys, calendar feed tokens, and the live friction code.
- "Generated" files were produced from the live system: `pacman -Qe`,
  `systemctl list-unit-files`, and direct reads of the config files.
- Config changes in OpenCode and Hyprland are picked up live; most other apps
  need a restart or reload of their own.

## Fast reference

```sh
# Current OpenCode friction code (also sent as a desktop notification)
cat ~/.local/state/opencode/friction/code
gate show                 # fish helper
opencode-friction status  # gate on/off, notifications on/off

# OpenCode service status and API
opencode service status
opencode api get /api/info

# Reload / inspect the desktop
hyprctl reload
systemctl --user status
```

## Updating these docs

The package table can be regenerated with:

```sh
pacman -Qe
```

The service lists can be regenerated with:

```sh
systemctl list-unit-files --state=enabled
systemctl --user list-unit-files --state=enabled
systemctl list-units --type=service --state=running
```

Everything else is a manual snapshot of the files linked in each section.
