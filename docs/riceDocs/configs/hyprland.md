# Hyprland

Config root: `~/.config/hypr/`

This setup uses Hyprland's **Lua configuration** API. `hyprland.lua` sets
`package.path` and `require`s modules; a failure in one module sends a critical
`notify-send` and prints to stderr instead of aborting the whole config.

```
hyprland.lua          entry point; loads the modules below
lua/monitors.lua      outputs + workspace-to-monitor rules
lua/windows.lua       window rules
lua/lookfeel.lua      gaps, borders, blur, animations, layout, misc, env
lua/input.lua         keyboard layout, pointer, gestures, per-device
lua/keybinds.lua      every key binding
lua/autostart.lua     programs launched at Hyprland start
monitors.conf         EMPTY legacy file, not loaded
workspaces.conf       EMPTY legacy file, not loaded
```

`monitors.conf` and `workspaces.conf` are empty leftovers; the Lua modules are
the source of truth.

## Monitors and workspaces

`lua/monitors.lua`:

| Output | Mode | Position | Scale | Workspaces |
|---|---|---|---|---|
| `eDP-1` (internal) | `2560x1600@165` | `0x0` | `1.6` | 1–5 |
| `DP-2` (external) | `2560x1440@240` | `auto-right` | `1` | 6–10 |

Workspace 1 is the default on `eDP-1`; workspace 6 is the default on `DP-2`.
`nwg-displays` is installed for GUI output management.

## Look and feel

From `lua/lookfeel.lua`:

| Setting | Value |
|---|---|
| `gaps_in` | 3 |
| `gaps_out` | 5 |
| `border_size` | 3 |
| Active border | `rgba(D3C6AAaa)` (everforest cream), 45° gradient |
| Inactive border | `rgba(3C484100)` (transparent) |
| `rounding` | 4, power 2 |
| `active_opacity` / `inactive_opacity` | 1 / 1 |
| Shadows | **off** |
| Blur | **off** (size 8 / 2 passes / vibrancy 0.1696 kept for easy re-enable) |
| Animations | **on** (default curves and animation definitions) |
| Layout | `dwindle` (`preserve_split = true`) |
| Master layout | `new_status = master` |
| Scrolling layout | `fullscreen_on_one_column = true` |
| `allow_tearing` | false |
| `resize_on_border` | false |
| `vrr` | 0 |
| `no_hardware_cursors` | false (hardware cursor enabled) |
| `direct_scanout` | 1 |
| Logo/splash wallpaper | disabled (`disable_hyprland_logo = true`, `force_default_wallpaper = 0`, `disable_splash_rendering = true`) |

The custom bezier curves (`easeOutQuint`, `easeInOutCubic`, `linear`,
`almostLinear`, `quick`) and the `easy` spring are defined and used by the
animations, which are currently enabled.

### Low-VRAM profile

`lookfeel.lua` is tuned for the 4 GB RTX 3050 Mobile. Re-enable effects by
flipping these values back:

| Setting | Current | Effect if restored |
|---|---|---|
| `decorations.blur.enabled` | `false` | Backdrop blur |
| `animations.enabled` | `true` | Window/workspace animation |
| `decoration.rounding` | `4` | Rounded window corners |
| `render.direct_scanout` | `1` | Fullscreen apps can bypass an extra composition copy |
| `cursor.no_hardware_cursors` | `false` | GPU cursor plane instead of software cursor |
| `misc.disable_hyprland_logo` | `true` | Hyprland logo background |
| `misc.force_default_wallpaper` | `0` | Anime mascot wallpapers |

Restoring blur and animations costs GPU time and some VRAM; it is the first
thing to turn off when gaming on the 4 GB card.

Environment set by Hyprland:

```lua
QT_QPA_PLATFORMTHEME = qt5ct
XCURSOR_SIZE         = 24
HYPRCURSOR_SIZE      = 24
EDITOR               = nvim
VISUAL               = nvim
```

## Input

```lua
kb_layout   = "us"
kb_variant  = "colemak"
sensitivity = 0.5
touchpad.natural_scroll = true
```

- Three-finger horizontal swipe switches workspaces.
- Example per-device rule: `epic-mouse-v1` with sensitivity `-0.5`.
- The Colemak layout is isolated in `input.lua`; other modules do not touch it.

## Autostart

`lua/autostart.lua` launches on `hyprland.start`:

```lua
noctalia
spotify-launcher
zen
discord
systemctl --user start hyprpolkitagent
flatpak run de.berny23.virtual_surround_mananger
```

The terminal line is present but commented out.

## Window rules

| Rule | Effect |
|---|---|
| `spotify` | Opens on workspace 2 |
| `discord` | Opens on workspace 1 |
| Empty-class XWayland float | `no_focus = true` (fixes drag issues) |
| `hyprland-run` | Floats at `20 monitor_h-120` |
| `foot` | `rounding = 0`, `border_size = 1` so decorations do not clip the terminal |

## Keybinds

`SUPER` is the main modifier. `h n e i` are the Colemak arrows
(left/down/up/right).

### Applications and windows

| Binding | Action |
|---|---|
| `SUPER + Q` | `foot` |
| `SUPER + F` | `foot yazi` |
| `SUPER + SUPER_L` | Noctalia launcher |
| `SUPER + C` | Close active window |
| `SUPER + M` | `hyprshutdown` if present, else exit Hyprland |
| `SUPER + V` | Toggle floating |
| `SUPER + P` | Toggle pseudotiling |
| `SUPER + J` | Toggle dwindle split direction |

### Focus and movement

| Binding | Action |
|---|---|
| `SUPER + H/N/E/I` | Focus left/down/up/right |
| `SUPER + SHIFT + H/N/E/I` | Move window left/down/up/right |

### Workspaces

| Binding | Action |
|---|---|
| `ALT + A R S T D` | Workspaces 1–5 (internal panel) |
| `ALT + SHIFT + A R S T D` | Move window to 1–5 |
| `ALT + H` | Workspace 6 |
| `ALT + N E I O` | Workspaces 7, 8, 9, 10 |
| `ALT + SHIFT + H` | Move window to 6 |
| `ALT + SHIFT + N E I O` | Move window to 7, 8, 9, 10 |
| `SUPER + S` | Toggle `special:magic` scratchpad |
| `ALT + SHIFT + S` | Move window to scratchpad |
| `SUPER + mouse_down` / `mouse_up` | Next / previous workspace (`e+1` / `e-1`) |

> The `SUPER + mouse_down/up` workspace bindings are unusual; most mice do not
> emit those wheel directions with `SUPER` held. Test before relying on them.

### Mouse

| Binding | Action |
|---|---|
| `SUPER + left drag` | Move window |
| `SUPER + right drag` | Resize window |

### Media, volume, brightness

| Binding | Command |
|---|---|
| `XF86AudioRaiseVolume` | `wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+` |
| `XF86AudioLowerVolume` | `wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-` |
| `XF86AudioMute` | `wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle` |
| `XF86AudioMicMute` | `wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle` |
| `XF86MonBrightnessUp/Down` | `brightnessctl -e4 -n2 set 5%±` |
| `XF86AudioNext/Prev` | `playerctl next/previous` |
| `XF86AudioPlay/Pause` | `playerctl play-pause` |

> `brightnessctl` is **not installed**; the brightness keys currently do
> nothing. `wpctl`, `playerctl`, and `ddcutil` are available.

## Reload

```sh
hyprctl reload
```

Because the keybinds claim much of the `Alt` layer, Zellij and other terminals
must avoid `Alt + a r s t d h n e i o` (and Shift variants). See
[`terminal-and-multiplexer.md`](terminal-and-multiplexer.md).
