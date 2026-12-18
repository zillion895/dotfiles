# The rice

The desktop is built around a blue / sage / ember palette called **Ryuuko**,
with a warmer sunset layer on top from Noctalia and Rofi.

| Document | Contents |
|---|---|
| [`palette.md`](palette.md) | Every colour used across foot, Zellij, fish, Noctalia, GTK/Qt |
| [`desktop-look.md`](desktop-look.md) | Hyprland decorations, Noctalia bar/dock, wallpaper, fonts, cursors |
| [`apps-and-widgets.md`](apps-and-widgets.md) | Widgets, plugins, visualizers, prompt, terminal transparency |
| [`research-notes/`](research-notes/README.md) | Space for rice experiments |

## The layers

| Layer | Component | Flavour |
|---|---|---|
| Compositor | Hyprland | 2 px inner gaps, 5 px outer, square corners, blur off (low-VRAM profile) |
| Shell UI | Noctalia | Everforest community palette + custom sunset palette |
| Terminal | foot | Ryuuko theme, 85 % opacity |
| Multiplexer | Zellij | Ryuuko theme, rounded frames, compact bar |
| Prompt | fish | Ryuuko powerline bar |
| Editor | Neovim | Everforest (hard, darkened) |
| GTK | Orchis Orange Dark Compact | warm orange accents |
| Qt | qt5ct Fusion + darker palette | YAMIS icons |
| Launcher | Noctalia (Rofi theme available) | sunset orange/lavender |
| Fonts | JetBrainsMono / AtkynsonMono Nerd Font | Powerline + Nerd glyphs |

The result is intentionally layered rather than a single flat theme: the
terminal, bar, and prompt share Ryuuko's blue-grey base; Noctalia and Rofi add
sunset orange; GTK apps warm the edges further.

## Name

"Ryuuko" is used consistently as the theme name in foot, Zellij, and the fish
prompt. The Noctalia custom palette is `wp13196799-vib`, derived from the
wallpaper `forest civilization.jpg`.
