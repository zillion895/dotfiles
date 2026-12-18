# AUR, foreign packages, and Flatpak

## Foreign / AUR packages

```sh
pacman -Qm
```

| Package | Version | Purpose |
|---|---|---|
| `aseprite` | 1.3.18.3-1 | Animated sprite and pixel-art editor |
| `aseprite-debug` | 1.3.18.3-1 | Debug symbols for Aseprite |
| `cbonsai` | 1.4.2-1 | Terminal bonsai tree generator |
| `cbonsai-debug` | 1.4.2-1 | Debug symbols for cbonsai |
| `oatmeal-bin-debug` | 0.13.0-1 | Debug symbols only; the matching `oatmeal-bin` is not installed |
| `yay` | 13.0.1-1 | AUR helper / pacman wrapper |
| `yay-debug` | 13.0.1-1 | Debug symbols for yay |
| `zen-browser-bin` | 1.21.15b-1 | Zen Browser (Firefox-based, privacy-focused) |

Build directory: `~/.cache/yay`. The AUR URL is the default
`https://aur.archlinux.org`.

### Notes

- `yay` and `zen-browser-bin` are installed from the AUR; `yay` is itself needed
  to manage the others.
- `aseprite` and `cbonsai` are AUR builds. Their `-debug` companions can be
  removed unless you are actively debugging crashes.
- `oatmeal-bin-debug` is an orphan (no runtime package). Remove with
  `sudo pacman -Rns oatmeal-bin-debug` if the space matters.

## Flatpak

```sh
flatpak remotes        # flathub  system
flatpak list --app     # Sober, Modrinth App, Virtual Surround
flatpak list --runtime # GPU driver runtime extensions
```

| Application | Remote | Purpose |
|---|---|---|
| `org.vinegarhq.Sober` | flathub | Sober, a Linux Roblox client |
| `com.modrinth.ModrinthApp` | flathub | Modrinth App, Minecraft launcher |
| `de.berny23.Virtual Surround` | flathub | 3D sound for headphones |

### GPU driver runtime extensions

The host uses an NVIDIA proprietary driver (version from
`/sys/module/nvidia/version`). Flatpak sandboxes only see proprietary
drivers through matching runtime extensions
(`org.freedesktop.Platform.GL.nvidia-<version>`); otherwise OpenGL/Vulkan
inside the sandbox fall back to Mesa's software rasterizer (very low FPS
with the OpenGL backend, unusable Vulkan).

Installed (user):

| Extension | Remote | Purpose |
|---|---|---|
| `org.freedesktop.Platform.GL.nvidia-620-85-02` | flathub | NVIDIA GL/Vulkan driver runtime matching the host driver (620.85.02) |

A stale system copy for a different version is also installed
(`org.freedesktop.Platform.GL.nvidia-620-70-06`); it does not match the
host driver and is inert.

Flatpak portals are provided by the running user services:
`xdg-desktop-portal`, `xdg-desktop-portal-gtk`,
`xdg-desktop-portal-hyprland`, `xdg-document-portal`, and
`xdg-permission-store` (see the services section).

## Maintenance

```sh
# Update official packages + AUR
sudo pacman -Syu
yay -Sua

# Flatpak
flatpak update

# Remove orphans (review the list first)
pacman -Qdt
sudo pacman -Rns $(pacman -Qdtq)
```
