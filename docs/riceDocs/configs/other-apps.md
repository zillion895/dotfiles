# Other applications and defaults

## Default applications (`~/.config/mimeapps.list`)

The MIME map is large and explicit. The important defaults:

| Type | Default handler |
|---|---|
| Directories (`inode/directory`) | `yazi.desktop` |
| Plain text and most code/config types | `nvim.desktop` |
| Images (PNG, JPEG, GIF, WebP, SVG, TIFF, …) | `viewnior.desktop` |
| Aseprite files | `aseprite.desktop` |
| Audio | `mpv.desktop` |
| Video | `mpv.desktop` |
| Web pages / browser | `zen.desktop` |
| PDF | `zen.desktop` |
| Torrents | `org.qbittorrent.qBittorrent.desktop` |

There is a backup from 2026-11-05: `mimeapps.list.bak.20261105-135536`.
`xdg-mime query default <type>` and `xdg-settings get default-web-browser`
confirm the live values.

## App icons (YAMIS monochrome icon set)

Desktop entries use icon names from the **YAMIS** monochrome icon set
(`~/.local/share/icons/YAMIS`). User-level override files in
`~/.local/share/applications/` take precedence over `/usr/share/applications/`,
so the rice apps are pinned there with YAMIS icon names:

| Desktop file | Icon |
|---|---|
| `foot.desktop`, `footclient.desktop`, `foot-server.desktop` | `org.gnome.Terminal` |
| `spotify-launcher.desktop` | `spotify` |
| `dev.noctalia.Noctalia.desktop` (and the annotator) | `systemsettings` |
| `dev.noctalia.luciole.desktop`, `dev.noctalia.luciole-chooser.desktop` | `folder` |
| `dev.zellij.Zellij.desktop` | `org.gnome.Terminal` |
| `yazi.desktop` | `folder` |
| `aerc.desktop` | `applications-email-panel` |
| `aseprite.desktop` | `image` |
| `guvcview.desktop` | `video` |
| `Helix.desktop` | `accessories-text-editor` |
| `nvtop.desktop` | `org.gnome.SystemMonitor` |
| `nwg-displays.desktop` | `preferences-desktop-display` |
| `nwg-look.desktop` | `preferences-desktop-theme` |

## aerc (terminal email)

Config: `~/.config/aerc/`

- `accounts.conf`: a Gmail account over IMAPS (993) / SMTP submission (587).
  Credentials are fetched from the system keyring with
  `secret-tool lookup service aerc account gmail` — no password is stored in the
  file.
- `aerc.conf` (891 lines) and `binds.conf` (187 lines) are customised.
- `gnome-keyring` is installed, so `secret-tool` can retrieve the credential.

## Media

| App | Notes |
|---|---|
| `mpv` | Default audio/video player |
| `vlc` + `vlc-plugins-all` | Full VLC stack; `libdvdcss` enables encrypted DVDs |
| `spotify-launcher` | Grafical Spotify client (AUR/launcher) |
| `spotify-player` | Terminal Spotify client |
| `cava` | Console audio visualizer, also used in Noctalia widgets |
| `playerctl` | MPRIS control from Hyprland media keys |
| `ffmpeg` | Media conversion/recording |
| `Virtual Surround` | 3D sound for headphones |
| `imagemagick`, `resvg` | Image conversion / SVG rendering |
| `libretro-shaders-slang` | Shader collection for RetroArch/libretro |

## Browsers

| App | Notes |
|---|---|
| `zen-browser-bin` | Default browser (`zen.desktop`), privacy-focused Firefox fork |
| `vivaldi` | Secondary Chromium-based browser |
| `browsh` | Text-mode browser (config at `~/.config/browsh/config.toml`) |
| `chawan` | Terminal browser/pager |

## Files, disks, and printing

| App | Notes |
|---|---|
| `yazi` | Default file manager (see [`yazi.md`](yazi.md)) |
| `luciole` | Native Wayland file manager (replaces thunar) |
| `udisks2` + `udiskie` | Disk access and automount |
| `qbittorrent` | Torrent client (default torrent handler) |
| `cups`, `hplip`, `system-config-printer` | Printing stack and HP drivers |
| `poppler` | PDF rendering library/tools |
| `7zip` | Archive extraction |
| `viewnior` | Lightweight image viewer (default images) |

## Communication

| App | Notes |
|---|---|
| `discord` | Chat; window rule sends it to workspace 1. `enableHardwareAcceleration = false` in `~/.config/discord/settings.json` to keep its GPU process from using ~500 MB VRAM (restart Discord after changing). |
| `aerc` | Terminal email |
| `icefish/phone-connect` | Noctalia plugin for phone integration |

## System monitors and hardware tools

| App | Notes |
|---|---|
| `btop` | Terminal resource monitor |
| `mission-center` | GUI CPU/memory/disk/network/GPU monitor |
| `fastfetch` | System information (custom config) |
| `nwg-displays` | Wayland output layout GUI |
| `ddcutil` | External monitor brightness/DDC control (used by Noctalia) |
| `nvidia-settings` | NVIDIA configuration GUI |
| `nvidia-prime` | GPU offload (`prime-run`) |
| `guvcview` | Webcam capture/viewer |
| `stress` | CPU/memory/IO stress testing |

## Office and productivity

| App | Notes |
|---|---|
| `libreoffice-fresh` | Writer/Calc/Impress; also a Yazi "open with" entry |
| `calc` | Arbitrary-precision console calculator |
| `speedtest-cli` | Bandwidth test |
| `tldr` | Simplified man pages |
| `man-db` | `man` pages |
| `jq` | JSON processing |
| `fd`, `fzf`, `zoxide`, `repgrep` | File finding, fuzzy selection, smart `cd`, interactive replace |

## Gaming

| App | Notes |
|---|---|
| `steam` | Steam client, pinned in the dock |
| `gamescope` | SteamOS-style compositor for games |
| `prismlauncher` | Minecraft launcher |
| `godot` | Game engine |
| `aseprite` | Pixel-art/animation editor |
| `libretro-shaders-slang` | RetroArch shaders |
| Flatpak `Sober` | Roblox client |
| Flatpak `Modrinth App` | Minecraft launcher (Modrinth) |

## Notes

- `clipcat` and `wl-clipboard` provide clipboard history and Wayland
  copy/paste. Yazi and Zellij use `wl-copy`.
- `dunst` and `mako` are installed but not running; Noctalia owns
  notifications.
- `lightdm` is installed but not used; greetd is the display manager.
- `xorg-server-xephyr` provides a nested X server for testing X11 apps.
