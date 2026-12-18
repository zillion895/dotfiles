# Service research notes

Reserved for systemd experiments and debugging notes.

## Questions to investigate

- `systemd-networkd-wait-online.service` failed with `status=1` on one boot even
  though `networkctl` reported routable. Find out whether a specific interface
  was late.
- Should networkd manage Wi-Fi directly, or should `iwd` own the link (current
  setup uses both: iwd connects, networkd DHCPs)?
- Duplicate notification daemons: `dunst` and `mako` are installed but not
  running. Confirm Noctalia is the only notification owner and remove the extras
  if desired.
- `lightdm` is installed but unused; safe to remove?
- `autovt@tty2.service` is manually symlinked to `kmsconvt@.service`. Document
  the upgrade path if a package changes that unit.
- Do the `nvidia-*` suspend/hibernate hooks fire correctly on this laptop? Check
  `journalctl -b -u nvidia-suspend -u nvidia-resume`.
- `ollama.service` is system-wide. Should it be a user service instead, and is it
  bound only to localhost?

## Debugging

```sh
systemctl status <unit>
systemctl cat <unit>
systemctl show <unit> -p <property>
systemctl list-dependencies <unit>
journalctl -b -u <unit> --no-pager
journalctl --user -b -u <unit> --no-pager
systemd-analyze blame
systemd-analyze critical-chain
systemd-analyze verify /etc/systemd/system/*.service
```

## Unit locations

| Scope | Paths |
|---|---|
| System packages | `/usr/lib/systemd/system/` |
| System admin | `/etc/systemd/system/` |
| User packages | `/usr/lib/systemd/user/` |
| User admin | `~/.config/systemd/user/` |
| Runtime | `/run/systemd/system/` |
