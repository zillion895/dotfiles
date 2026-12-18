# Terminal and multiplexer: foot + Zellij

## foot (primary)

Config: `~/.config/foot/foot.ini`

```ini
[main]
shell=/usr/bin/zellij
font=JetBrainsMono Nerd Font:size=12
dpi-aware=no
pad=4x4

[colors-dark]
# regular0..bright7, background, foreground, cursor 002831 ececec,
# selection-foreground/background  — Ryuuko
alpha=0.85
blur=no
```

| Setting | Effect |
|---|---|
| `[colors-dark]` palette | Ryuuko (`bg #2c3941`, `fg #ececec`) |
| `[colors-dark] cursor` | `cursor=002831 ececec`: foot's legacy pair is `<text> <block>`, so this is a white caret block with Ryuuko-dark text. The old `ececec 002831` was inverted and painted the caret itself dark blue |
| `alpha=0.85` | 15 % transparency over the wallpaper |
| `blur=no` | Requests no blur; Hyprland does not implement `ext-background-effect-v1`, so this is a no-op there |
| `shell=/usr/bin/zellij` | Every new foot window attaches to / creates a Zellij session |
| `font=JetBrainsMono Nerd Font:size=12` | JetBrainsMono Nerd Font at 12 pt, the terminal font for the prompt's Nerd Font icons |
| `dpi-aware=no` | Sizes the font with the monitor's scale factor instead of the panel DPI |
| `pad=4x4` | Symmetric padding keeps text clear of window edges and borders |

Scaling: foot uses 12 pt. On `eDP-1` (scale 1.6) the text renders at
1.6×, on `DP-2` (scale 1) at 1×. foot uses `fractional-scale-v1`, so 1.6 is
applied exactly rather than rounded. Cell and line height follow the 12 pt
font; padding is slightly larger (`pad=4x4`).

## Zellij

Config: `~/.config/zellij/config.kdl`
Theme: `~/.config/zellij/themes/ryuuko.kdl`
Layouts: `~/.config/zellij/layouts/rice.kdl`, `bare.kdl`

### Behaviour

| Setting | Value |
|---|---|
| `default_shell` | `/usr/bin/fish` |
| `default_mode` | `locked` (Ctrl g or Ctrl b drops to normal) |
| `default_layout` | `rice` |
| `theme` | `ryuuko` |
| `pane_frames` | on, full style, rounded corners |
| `hide_session_name` | true |
| `copy_command` | `wl-copy` (Wayland clipboard) |
| `copy_on_select` | true |
| `scroll_buffer_size` | 100000 lines |
| `scrollback_editor` | `nvim` |
| `session_serialization` | true |
| `support_kitty_keyboard_protocol` | true |
| `support_kitty_graphics_protocol` | true |
| `mouse_mode` | true, advanced actions, hover effects |
| `web_server` / `web_sharing` | false / off |

### Layouts

`rice.kdl` defines one bottom `compact-bar` and three tabs:

| Tab | Layout |
|---|---|
| `shell` | One fish pane |
| `dev` | `nvim` at 55 % on the left; two stacked shells on the right |
| `files` | `yazi` at 40 % on the left; one shell on the right |

`bare.kdl` is the minimal fallback layout.

### Keybinds (Colemak)

Default keys are cleared (`keybinds clear-defaults=true`), so these are the
complete maps.

| Mode | Entry | Keys |
|---|---|---|
| Pane | `Ctrl p` | `h n e i` / arrows = focus; `a` split, `v` split down, `r` split right, `s` stacked, `x` close, `z` fullscreen, `f` floating, `p` switch focus, `o` next pane, `w` toggle embed |
| Tab | `Ctrl t` | `c` new, `w`/`i` next, `h`/`b` previous, `x` close, `R` rename, `1`–`9` go to tab |
| Resize | `Ctrl n` | `h n e i` = increase left/down/up/right; `Shift` = decrease |
| Move | `Ctrl h` | `h n e i` = move pane |
| Scroll | `Ctrl s` | `n`/`e` scroll, `h`/`i` page, `d`/`u` half page, `s` search, `o` edit scrollback, `c` copy last command output |
| Session | `Ctrl o` | `d` detach |
| tmux prefix | `Ctrl b` | Same pane/tab letters as above; `Ctrl b` again passes through to a nested terminal |
| Locked | default | Start-up mode; every key goes to the shell. `Ctrl g`/`Ctrl b` returns to normal, `Ctrl g` in any other mode locks again |

Prefix-free `Alt` layer (only keys Hyprland does **not** claim):

| Binding | Action |
|---|---|
| `Alt ← ↓ ↑ →` | Focus pane |
| `Alt Shift ← ↓ ↑ →` | Resize pane |
| `Alt v` / `Alt y` | Split down / right |
| `Alt x` / `Alt z` / `Alt f` / `Alt p` | Close / fullscreen / floating / switch focus |
| `Alt c` / `Alt w` / `Alt b` / `Alt 1-9` | New / next / previous / go to tab |
| `Alt l` / `Alt m` / `Alt q` | Scrollback / resize mode / detach |

Hyprland owns `Alt + a r s t d h n e i o` (and Shift variants) for workspaces
1–10, so Zellij deliberately avoids those combinations.

## TTY / kiosk helper scripts

Both live in `~/.local/bin` and are **not referenced by any config** at the
moment. They are manual tools for a console-only or kiosk session.

### `tty-cage-session`

Runs as cage's only client. It waits for a Wayland output manager, uses
`tty-monitor` to keep exactly one output enabled, then starts:

```sh
foot zellij attach --create main
```

### `tty-monitor [--dry-run]`

Chooses one connected output and disables the rest with `wlr-randr`:

1. A connected `DP-*` output, else
2. `eDP-*`, else
3. `HDMI-*`.
4. Among candidates, the largest physical area wins.

| Environment variable | Effect |
|---|---|
| `TTY_MONITOR=DP-2` | Force a specific output |
| `TTY_SCALE=1.6` | Force a scale (default `1`) |
| `WLR_RANDR=/path` | Use a different `wlr-randr` binary |

`~/.local/bin/wlr-randr` is a local copy of the utility.

## Reload

- foot: config is read at launch. Validate edits with
  `foot --check-config --config=~/.config/foot/foot.ini`.
- Zellij: most theme/keybind changes reload live; `default_shell`/layout changes
  apply to new sessions. `zellij kill-session <name>` and reattach to rebuild.
