# Login path: greetd, greeter, tty2

## Graphical login

`greetd.service` is the display manager. `/etc/systemd/system/display-manager.service`
is a symlink to `/usr/lib/systemd/system/greetd.service`, so boot reaches the
graphical login through greetd.

`/etc/greetd/config.toml`:

```toml
[terminal]
vt = 1

[default_session]
command = "/usr/bin/noctalia-greeter-session"
user = "greeter"
```

| Piece | Role |
|---|---|
| `greetd` | Minimal login daemon; authenticates and starts a session |
| `noctalia-greeter-session` | Noctalia-styled greeter (package `noctalia-greeter`) |
| `user = "greeter"` | Greeter runs unprivileged as the `greeter` account |
| `vt = 1` | Greeter owns VT 1 |

After authentication, greetd starts the user's session (Hyprland). The running
process tree shows `/usr/bin/start-hyprland`, `Hyprland --watchdog-fd 4`, and
`noctalia` as the shell.

## Console login: tty2 / kmscon

`autovt@tty2.service` is symlinked to
`/usr/lib/systemd/system/kmsconvt@.service` (in
`/etc/systemd/system/autovt@tty2.service`). That means VT 2 is a **kmscon**
console, not a plain kernel VT.

- `kmscon --vt=tty2 --no-switchvt` is running.
- `~/.bash_profile` detects `TERM=kmscon` (or a `/dev/tty*` login) and, if not
  already inside Zellij, runs `exec zellij attach --create main`.
- The result is a graphical-console terminal with fish, Zellij, and the Ryuuko
  theme, independent of the Wayland session.

```sh
# Switch to the console
Ctrl+Alt+F2

# Return to the graphical session
Ctrl+Alt+F1
```

## Not wired in: cage TTY scripts

`~/.local/bin/tty-cage-session` and `tty-monitor` are available but not
referenced by greetd, kmscon, systemd, or any shell config. They are manual
tools for running foot + Zellij as a single cage kiosk client, with one
monitor enabled. See
[`../configs/terminal-and-multiplexer.md`](../configs/terminal-and-multiplexer.md).

## Not used: LightDM

`lightdm` is installed but **not enabled** and not linked as the display
manager. greetd is authoritative. If LightDM was installed while experimenting,
it can be removed unless another session needs it.

## Inspect / change

```sh
# Current display manager
readlink -f /etc/systemd/system/display-manager.service
systemctl status greetd

# greeter config
cat /etc/greetd/config.toml

# Session / greeter logs
journalctl -b -u greetd
journalctl -b _COMM=greetd
```

To change the greeter, edit `/etc/greetd/config.toml` `[default_session]`
`command`, then `sudo systemctl restart greetd`. To use a different display
manager, enable it (which rewrites the `display-manager.service` symlink) and
disable greetd.
