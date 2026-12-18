# User services

Source: `systemctl --user list-unit-files --state=enabled` and
`systemctl --user list-units --type=service --state=running`.

## Enabled

| Unit | Purpose / notes |
|---|---|
| `pipewire.service` | PipeWire media server |
| `pipewire.socket` | Socket activation for PipeWire |
| `pipewire-pulse.service` | PulseAudio compatibility server |
| `pipewire-pulse.socket` | Socket activation for the Pulse server |
| `wireplumber.service` | PipeWire session/policy manager |
| `hyprpolkitagent.service` | Hyprland polkit authentication agent |
| `xdg-user-dirs.service` | Creates/updates XDG user directories |
| `gnome-keyring-daemon.socket` | Keyring daemon socket activation |
| `p11-kit-server.socket` | PKCS#11 server socket |
| `ssh-agent.socket` | SSH agent socket at `$XDG_RUNTIME_DIR/ssh-agent.socket` |

## Running

| Unit | Purpose |
|---|---|
| `at-spi-dbus-bus.service` | Accessibility bus |
| `dbus-broker.service` (user) | Per-user D-Bus |
| `dconf.service` | dconf preferences database |
| `gnome-keyring-daemon.service` | Secret storage (used by aerc via `secret-tool`) |
| `hyprpolkitagent.service` | Polkit prompts inside Hyprland |
| `pipewire*` / `wireplumber` | Audio stack |
| `xdg-desktop-portal.service` | Desktop portal hub |
| `xdg-desktop-portal-gtk.service` | GTK portal implementation |
| `xdg-desktop-portal-hyprland.service` | Hyprland screencopy/window portal |
| `xdg-document-portal.service` | Flatpak document portal |
| `xdg-permission-store.service` | Flatpak permission store |

## Notes

- **Audio:** PipeWire handles ALSA, JACK, and PulseAudio clients
  (`pipewire-alsa`, `pipewire-jack`, `pipewire-pulse`). `wireplumber` is the
  session manager. `wpctl` is the control CLI.
- **SSH agent:** `ssh-agent.socket` creates the socket; fish exports
  `SSH_AUTH_SOCK`. GitHub uses `~/.ssh/git-ssh` with `AddKeysToAgent yes`.
- **Portals:** the three portal services plus the Hyprland backend are what make
  screen sharing, file pickers, and Flatpak (Sober) work.
- **Keyring:** `gnome-keyring` backs `secret-tool`; aerc stores its Gmail
  credential there rather than in `accounts.conf`.
- **No user units** exist in `~/.config/systemd/user/`; everything above comes
  from package-provided unit files.

## Logs

```sh
journalctl --user -b -u pipewire
journalctl --user -b -u wireplumber
journalctl --user -b -u hyprpolkitagent
journalctl --user -b -u xdg-desktop-portal-hyprland
```
