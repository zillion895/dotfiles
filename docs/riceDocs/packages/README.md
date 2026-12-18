# Packages

Package management on this machine is **pacman** (official repos) with **yay**
as the AUR helper, plus Flatpak applications.

| Document | Contents |
|---|---|
| [`explicit-packages.md`](explicit-packages.md) | All 117 explicitly installed packages, grouped by purpose |
| [`aur-and-flatpak.md`](aur-and-flatpak.md) | AUR/foreign packages and the Flatpak remote |
| [`research-notes/`](research-notes/README.md) | Space for package research and experiments |

## Counts (2026-11-06)

| Scope | Count |
|---|---|
| Explicitly installed (`pacman -Qe`) | 117 |
| Total installed (`pacman -Q`) | 1089 |
| Foreign / AUR (`pacman -Qm`) | 8 entries (incl. `-debug` packages) |
| Flatpak apps | 3 (`org.vinegarhq.Sober`, `com.modrinth.ModrinthApp`, `de.berny23.Virtual Surround`) |

The gap between 117 and 1089 is normal: most packages are dependencies.

## pacman settings

`/etc/pacman.conf` (active options):

```ini
[options]
HoldPkg     = pacman glibc
Architecture = auto
Color
CheckSpace
ParallelDownloads = 5
DownloadUser = alpm
SigLevel    = Required DatabaseOptional
LocalFileSigLevel = Optional

[core]
Include = /etc/pacman.d/mirrorlist
[extra]
Include = /etc/pacman.d/mirrorlist
[multilib]
Include = /etc/pacman.d/mirrorlist
```

| Setting | Meaning |
|---|---|
| `Color` | Colored pacman output |
| `ParallelDownloads = 5` | Five simultaneous package downloads |
| `DownloadUser = alpm` | Downloads as the unprivileged `alpm` user |
| `SigLevel = Required DatabaseOptional` | Package signatures required; database signature optional |
| `[multilib]` | Enabled, needed for 32-bit Steam/Wine libraries |
| Mirrors | US mirror list in `/etc/pacman.d/mirrorlist` |

There are no `IgnorePkg`, `NoExtract`, or custom repositories.

## yay settings

`~/.config/yay/config.json` is mostly defaults. Non-default or noteworthy values:

| Key | Value | Effect |
|---|---|---|
| `bottomup` | `true` | Newest packages at the bottom of search results |
| `combinedupgrade` | `true` | One combined upgrade prompt for repo + AUR |
| `doubleconfirm` | `true` | Extra confirmation before installing |
| `maxconcurrentdownloads` | `1` | Serial AUR downloads |
| `devel` | `false` | Do not rebuild VCS packages automatically |
| `cleanAfter` | `false` | Keep build artifacts after install |
| `devel`/`rebuild` | `false` / `no` | No automatic VCS rebuilds |
| `sudoloop` | `false` | No background sudo keep-alive |
| `removemake` | `ask` | Ask whether to remove make dependencies |

## Useful queries

```sh
pacman -Qe                 # explicitly installed
pacman -Qm                 # foreign / AUR
pacman -Qdt               # orphaned dependencies
pacman -Qi <pkg>          # full package metadata
pacman -Ql <pkg>          # files owned by a package
pacman -Fy && pacman -F <file>   # which package owns a file
yay -Ss <query>           # search repo + AUR
flatpak list --app
```

## Notes and oddities

- `lightdm` is installed **but not used**; the active display manager is
  `greetd` (see [`../systemctlServices/greetd-and-login.md`](../systemctlServices/greetd-and-login.md)).
- `dunst` and `mako` are both installed, but neither is running. **Noctalia**
  owns notifications on this setup.
- `brightnessctl` is **not installed**, yet the Hyprland config binds
  `XF86MonBrightnessUp/Down` to `brightnessctl`. Those two keys will do nothing
  until the package is installed. `ddcutil` is installed for external monitors.
- Several `-debug` packages are installed alongside AUR builds
  (`aseprite-debug`, `cbonsai-debug`, `yay-debug`, `oatmeal-bin-debug`). They
  contain detached debug symbols and are not needed at runtime.
- `oatmeal-bin-debug` is present without the corresponding `oatmeal-bin`
  package, so it is effectively an orphan.
