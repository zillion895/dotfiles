# Desktop look

## Hyprland decorations

Full details in [`../configs/hyprland.md`](../configs/hyprland.md).

| Element | Value |
|---|---|
| Inner gaps | 2 px |
| Outer gaps | 5 px |
| Border | 3 px |
| Active border | dusty rose `rgba(D6B5B4FF)`, 45° gradient |
| Inactive border | `rgba(595959aa)` |
| Corner radius | 0 px (`rounding_power = 2`) |
| Shadows | off |
| Blur | off (size 8 / 2 passes / vibrancy 0.1696 kept for re-enable) |
| Layout | dwindle with `preserve_split` |
| Animations | off (curves and definitions kept) |
| Hardware cursors | on (`no_hardware_cursors = false`) |
| Direct scanout | on |

Window animations are disabled in the low-VRAM profile; the spring (`easy`: mass
1, stiffness 238.12, dampening 24.21) and other curves are still defined. The
terminal (foot) gets `rounding = 0` and `border_size = 1`
so it sits flush.

## Noctalia bar and dock

### Bar

- Floating capsule-style bar, 26 px thick, scaled 1.3, 10 px radius, 3 px edge
  margin.
- Background opacity 0.58, 1 px `surface_container` border, contact shadow.
- Compositor blur request off (`compositor_blur = false`) in the low-VRAM
  profile.
- Right side: cat, Spotify capsule, media, tray, Discord voice, notifications,
  clipboard, session capsule, control center, keyboard layout.
- Left side: keybinds, launcher, wallpaper, workspaces, power profile, battery.
  The bar audio visualizer was removed in the low-VRAM profile.
- Clock format `{:%H:%M   %-m/%d}`.

### Dock

- 35 px icons, 1.55× magnification, 8 px spacing, 0.42 background opacity.
- Smart auto-hide, dots for running apps, no reserved space.
- Compositor blur request off (`compositor_blur = false`).
- Pinned: Zen, Discord, Steam, Luciole.

### Screen corners

Noctalia draws 34 px rounded screen corners. Hyprland window corners are square
in the low-VRAM profile, so only the screen edge stays rounded.

### Animation and desktop widgets

Noctalia shell animation speed is 0.45; panel transparency mode is `glass`.
Desktop audio visualizers, the bar visualizer, and the lockscreen visualizer
were removed from their active widget orders because they kept both high-refresh
displays repainting. Only the two static clocks remain as desktop widgets.

### Measured low-VRAM result

On the 4 GB RTX 3050 Mobile, with Discord software rendering, Hyprland effects
off, and Zen closed, idle `nvidia-smi` dropped from roughly 2.0–2.3 GiB / 80 %
GPU / 82 °C to about 0.9–1.0 GiB / 20–60 % GPU / 63–64 °C. Discord's GPU process
now holds 0 MiB; opening Zen with many tabs adds roughly 0.3 GiB, and Steam's CEF
UI adds roughly 0.2 GiB.

## Wallpaper

| Setting | Value |
|---|---|
| Directory | `~/media/images/wallpapers` |
| File | `forest civilization.jpg` (895 KB) |
| Applied to | `eDP-1`, `DP-2`, default, and last |
| Scheme | Noctalia `wallpaper_scheme = "soft"` |

The custom Noctalia palette `wp13196799-vib` is derived from this wallpaper.

## Fonts

| Use | Font |
|---|---|
| GTK / Qt UI, Noctalia shell | AtkynsonMono Nerd Font 11 |
| Rofi | JetBrainsMono Nerd Font 11 |
| Noctalia clock | FreeMono |
| Terminal / prompt glyphs | JetBrainsMono Nerd Font (Powerline + Nerd) |
| CJK fallback | Noto CJK |

## GTK and Qt

| Toolkit | Settings |
|---|---|
| GTK 3/4 | Theme `Orchis-Orange-Dark-Compact`, icons `YAMIS`, cursor `default` 24 px, dark preference, antialias on, hintstyle `hintslight`, RGBA `rgb` |
| Qt5 | `qt5ct`, Fusion style, `darker` palette, YAMIS icons, Sans Serif 9 |
| Kvantum | Installed as an SVG theme engine (available but not the active Qt style) |
| Cursor | `default`, 24 px both XCursor and Hyprcursor |
| xsettingsd | Mirrors the GTK theme/icon/cursor for X11 apps |

`lxappearance`, `nwg-look`, and `nwg-displays` are installed for GUI theme,
font, and display tweaking.

## Lockscreen

Noctalia provides the lockscreen and greeter:

- Login box on each output, radius 12, background `surface_container` at 0.88.
- Password reveal, media, session buttons, weather, caps-lock and keyboard
  layout hints.
- The greeter is synced to the shell theme (`shell.greeter_sync.auto_sync`).
- greetd runs `noctalia-greeter-session` (see
  [`../systemctlServices/greetd-and-login.md`](../systemctlServices/greetd-and-login.md)).

## Rofi

The optional Rofi theme is a centered 600 px card with a pill search bar, 22 px
radius, and sunset orange selection. It is not bound to a key; Noctalia's
launcher owns `SUPER + SUPER_L`. Full palette and layout in
[`../configs/noctalia-rofi.md`](../configs/noctalia-rofi.md).
