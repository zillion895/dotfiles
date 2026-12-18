# Apps, widgets, and effects

## Noctalia widgets

| Widget | Placement | Notes |
|---|---|---|
| Audio visualizer | Inactive | 28 / 32-band desktop versions and the bar version are removed from the active widget order; definitions remain for easy re-enable |
| Digital clock | `eDP-1` desktop | FreeMono, `{:%H:%M}`, primary colour, shadow |
| Clock | `DP-2` desktop | Minimal, on-primary-container colour |
| Spotify media | Bar | `notfinaldev/spotify` + `azokyen/spotify-media` capsule, min length 82 |
| Discord voice | Bar | `raycursive/discord-voice`, backed by a Python bridge daemon |
| Battery | Bar | `piero-93/battery-power-management`, font scale 0.42 |
| Cat | Bar (disabled) | `dotnetrob/cat`, would show CPU percent |
| Clipboard | Bar (disabled) | — |
| Notifications | Bar (disabled) | Noctalia still owns notification display |
| Tray | Bar (disabled) | — |
| Wallpaper | Bar (disabled) | Wallpaper is set directly |
| Keybind cheatsheet | Control center | `kenn/keybind-cheatsheet` |
| File search | Control center | `nightwatch75/file-search` |
| Web search | Control center | `notfinaldev/web-search` |
| Phone connect | Control center | `icefish/phone-connect` |

The bar order still lists the disabled widgets, so they simply render nothing.

## Cava

- Installed and used both standalone and by Noctalia's audio-visualizer widget.
- `~/.config/cava/config` is effectively default: auto input, default bars,
  default colours.
- Noctalia supplied the visual style (28/32 bands, mirroring, primary palette).
  The visualizers are currently removed from the active widget order in the
  low-VRAM profile.

## Fastfetch

- Custom config at `~/.config/fastfetch/config.jsonc` renders a three-block
  hardware/session/system layout with Nerd Font glyphs.
- The fish greeting uses Fastfetch's bundled `examples/28.jsonc` instead, so the
  login screen shows the example layout, not the custom one. Remove the
  `--config` argument to show the custom layout.

## Fish prompt (Ryuuko)

- Two-line prompt: powerline bar + status/arrow.
- One Git call per prompt.
- Shows virtualenv/Conda, Git branch/dirty/ahead/behind, exit status.
- Battery segment is coded but dormant because `acpi` is not installed.
- Vi-mode segment only appears if fish vi bindings are enabled (they are
  commented out).

## foot effects

| Effect | Value |
|---|---|
| Theme | Ryuuko (`[colors-dark]`) |
| Opacity | `alpha=0.85` |
| Blur | requested by foot, a no-op because Hyprland lacks `ext-background-effect-v1` |
| Padding | `pad=4x4` |
| Startup | `zellij` |

The 15 % transparency lets the wallpaper read through. foot only blurs if the
compositor implements `ext-background-effect-v1`; Hyprland does not, so text
sits on a translucent background without blur. foot keeps
its own 0.85 opacity (alpha = 0.85) and blur is off (blur = no).

## Zellij look

- Ryuuko theme; active pane frame ember, inactive blue.
- Full pane frames with rounded corners, compact bar on the bottom.
- `rice` layout with `shell`, `dev`, and `files` tabs.
- 100 000-line scrollback; `copy_on_select` via `wl-copy`.

## Neovim look

- Everforest, `hard` background, darkened further by explicit palette
  overrides.
- Italic comments/strings enabled.
- Smear cursor enabled (animated cursor movement).
- `<leader>uC` opens the colorscheme picker; light and built-in schemes are
  filtered out.

## Zed look

- Vim mode, system clipboard, which-key at 200 ms.
- Theme: One Light (light) / Everforest Dark Hard material (dark).
- Minimal chrome: no minimap, no scrollbars, no status bar, hover-only tab close,
  no git/tab icons.
- Terminal shell: fish; non-blinking block cursor.

## Consistency notes

- foot, Zellij, tmux, fish, and the TTY palette all use Ryuuko.
- Noctalia and Rofi are warmer (sunset orange / lavender).
- GTK apps use Orchis Orange, which bridges the two.
- Neovim and Zed use Everforest, the same family Noctalia names as its community
  palette.

If you want a stricter single-palette look, the easiest convergence points are
Noctalia's `community_palette` (Everforest) and the custom
`wp13196799-vib` palette; both are documented in [`palette.md`](palette.md).
