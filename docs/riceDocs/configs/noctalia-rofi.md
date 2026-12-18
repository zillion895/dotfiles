# Noctalia and Rofi

## Noctalia

Noctalia is the Wayland desktop shell: bar, dock, launcher, notifications,
lockscreen, wallpapers, widgets, and control center. It is started from the
Hyprland autostart and is the running notification owner (dunst/mako are
installed but idle).

Config: `~/.config/noctalia/noctalia-full-config.toml` is the checked/synced
export. The live state file is `~/.local/state/noctalia/settings.toml`; Noctalia
merges `~/.config/noctalia/*.toml` and then applies the state overrides, so the
state file wins for values the settings UI has touched.
Custom palette: `~/.config/noctalia/palettes/wp13196799-vib.json`

### Theme and wallpaper

| Setting | Value |
|---|---|
| `theme.builtin` | `Noctalia` |
| `theme.community_palette` | `Everforest` |
| `theme.custom_palette` | `wp13196799-vib` |
| `theme.mode` | `dark` |
| `theme.source` | `community` |
| `theme.wallpaper_scheme` | `soft` |
| Wallpaper directory | `~/media/images/wallpapers` |
| Wallpaper (default, last, `eDP-1`, `DP-2`) | `forest civilization.jpg` |
| Weather units | imperial |

### Bar

| Setting | Value |
|---|---|
| Thickness | 26 |
| Scale | 1.3 |
| Radius | 10 |
| Edge margin | 3 |
| Background opacity | 0.58 |
| Border | `surface_container`, width 1 |
| Contact shadow | on |
| `compositor_blur` | off (low-VRAM profile) |

Right-side widget order:
`cat`, `bar_2` (Spotify media), `media`, `tray`, `bar` (Discord voice),
`notifications`, `clipboard`, `group:g1` (session), `control-center`,
`keyboard_layout`.

Left-side start order:
`keybinds_2`, `launcher`, `wallpaper`, `workspaces`, `power_profile`, `battery`.
The audio visualizer was removed from this list in the low-VRAM profile.

The notifications and tray widgets are individually **disabled** elsewhere in
the config; the bar entries remain in the order list.

### Dock

| Setting | Value |
|---|---|
| Enabled | true |
| Icon size | 35 |
| Magnification | 1.55 |
| Item spacing | 8 |
| Background opacity | 0.42 |
| Border width | 1.5 |
| `compositor_blur` | off (low-VRAM profile) |
| Smart auto-hide | true |
| Pinned | Zen, Discord, Steam, Luciole |
| Reserve space | false |

### Shell UI

- UI scale: 1.05
- Shell font: **AtkynsonMono Nerd Font**
- Screen corners: 34 px
- Animation speed: 0.45
- Panel transparency mode: `glass`
- Launcher: simple compact layout, centered-right, icons only
- Settings windows translucent; greeter sync enabled (`auto_sync`)

### Desktop widgets

| Widget | Output | Notes |
|---|---|---|
| Digital clock | `eDP-1` | `FreeMono`, format `{:%H:%M}`, primary colour, shadow |
| Clock | `DP-2` | No explicit background/format |

The two desktop audio visualizers (28 bands on `eDP-1`, 32 bands on `DP-2`) are
still defined in the TOML but are no longer in `desktop_widgets.widget_order`,
so they are not instantiated. Re-add their IDs to that array to restore them.
They were continuously repainting both high-refresh displays and kept the GPU
busy at idle.

Lockscreen widgets include a login box for each detected output
(`eDP-1`, `DP-2`, `HDMI-A-1`, `Unknown-1`) with password reveal, media,
session buttons, weather, caps-lock, and keyboard-layout hints. The lockscreen
audio visualizer is also removed from `lockscreen_widgets.widget_order`.

### Enabled plugins

```
azokyen/spotify-media
notfinaldev/spotify
dotnetrob/cat
raycursive/discord-voice
icefish/phone-connect
piero-93/battery-power-management
kenn/keybind-cheatsheet
nightwatch75/file-search
notfinaldev/web-search
```

Plugin state is materialized under `~/.local/state/noctalia/plugins/`. The
Discord voice plugin runs a small Python bridge daemon.

### Widget details

| Widget | Setting |
|---|---|
| `clock` | `{:%H:%M   %-m/%d}` |
| `media` | Capsule, minimum length 82 |
| `bar_2` | Spotify media capsule, font scale 0.69 |
| `bar` | Discord voice bar |
| `network` | No label |
| `cat` | Disabled; size 31 if enabled |
| `clipboard` | Disabled |
| `notifications` | Disabled |
| `tray` | Disabled |
| `wallpaper` | Disabled |
| `battery` | Font scale 0.42 |
| `control-center` | `adjustments-filled` glyph, width 950 |
| `audio_visualizer` | Bar version removed from `bar.default.start`; `spectrum_frame_rate = 30` if re-added |

### Calendars

- An **ICS feed** calendar (server URL redacted — it contains a private token).
- A **Google** calendar account.

### Other settings

- `brightness.enable_ddcutil = true`, `minimum_brightness ≈ 0.06`
- `location.auto_locate = true`
- `calendar.refresh_minutes = 30`
- `accessibility.ui_scale = 1.05`
- `weather.effects = false` (low-VRAM profile; disables animated weather overlays)
- Wallpaper stays enabled (static image, no transition on startup)

## Rofi

Config: `~/.config/rofi/noctalia-sunset.rasi`

A standalone Noctalia-inspired launcher theme, **not** the default launcher.
No Hyprland binding currently opens Rofi; Noctalia's own launcher is bound to
`SUPER + SUPER_L`. To use the Rofi theme manually:

```sh
rofi -show drun -theme ~/.config/rofi/noctalia-sunset.rasi
```

Design:

| Element | Value |
|---|---|
| Palette | Sunset orange (`#f0954f`), peach (`#f5b787`), lavender (`#b6a0d6`), warm plum base (`#1c1620e6`) |
| Font | JetBrainsMono Nerd Font 11 |
| Window | Centered, 600 px, 22 px radius, 2 px orange-tinted border, `-40px` vertical offset |
| Input | Pill bar, 16 px radius, placeholder "Search apps…" |
| List | 8 lines, 14 px rows, orange selection with a 3 px left accent |
| Icons | 26 px, centered |

`rofi` is installed but the desktop's launcher UX comes from Noctalia. The Rofi
theme is useful as a fallback or for scripts.

## Reload

- Noctalia: `noctalia msg config-reload` reloads the merged config. Most settings
  apply live; `noctalia` can be restarted from a terminal or through its own
  control center/session UI.
- To refresh the checked-in export after changing the live state:
  `noctalia config export > ~/.config/noctalia/noctalia-full-config.toml`.
- Rofi: theme is read per invocation, so no reload is needed.
