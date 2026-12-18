# systemd services

Two managers are in play: the **system** manager (PID 1, root services) and the
**user** manager (`systemd --user`, per-login services).

| Document | Contents |
|---|---|
| [`system-services.md`](system-services.md) | Enabled and running system units and why they exist |
| [`user-services.md`](user-services.md) | User units: PipeWire, portals, keyring, SSH agent, polkit |
| [`greetd-and-login.md`](greetd-and-login.md) | Display manager, greeter, tty2/kmscon console path |
| [`research-notes/`](research-notes/README.md) | Space for service research |

## Inspect

```sh
systemctl list-unit-files --state=enabled
systemctl list-units --type=service --state=running
systemctl --user list-unit-files --state=enabled
systemctl --user list-units --type=service --state=running

systemctl status <unit>
systemctl --user status <unit>
journalctl -u <unit> -b
journalctl --user -u <unit> -b
```

## Manage

```sh
sudo systemctl enable --now <unit>
sudo systemctl disable --now <unit>
systemctl --user enable --now <unit>

sudo systemctl restart <unit>
systemctl --user restart <unit>
```

## Summary (2026-11-06)

- **Login:** `greetd` → `noctalia-greeter-session`; `kmscon` on tty2 for a
  graphical console.
- **Network:** `iwd` + `systemd-networkd` + `systemd-resolved` +
  `systemd-timesyncd`. There is **no NetworkManager**.
- **Audio:** PipeWire + WirePlumber + `pipewire-pulse`.
- **Desktop:** Hyprland (not a systemd unit — started by greetd), Noctalia
  (autostart), Hyprland polkit agent, XDG portals.
- **Hardware:** Bluetooth, CUPS, udisks2, upower, power-profiles-daemon,
  lm_sensors, NVIDIA suspend/hibernate hooks, fstrim timer.
- **AI:** `ollama.service` runs the local model server.
