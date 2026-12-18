# Palette

## Ryuuko (foot / Zellij / fish)

Source: Ryuuko palette (mirrored in foot's `[colors-dark]`, Zellij's
`themes/ryuuko.kdl` and the fish prompt's `set -l` variables.

| Name | Hex | Used for |
|---|---|---|
| Background | `#2c3941` | Terminal and Zellij pane background |
| Foreground | `#ececec` | Main text |
| Blue | `#6a8e95` | Inactive pane frames, virtualenv segment |
| Blue-grey | `#5d7079` | Zellij selected background, tmux status bar |
| Sage | `#66907d` | Success / clean git |
| Sage bright | `#88b2ac` | Hints, secondary accents, TTY cursor colour |
| Ember | `#b18a73` | Active pane frame, mode highlight, selected tab, prompt user segment |
| Rust | `#865f5b` | Conflicts, failed commands |
| Sand | `#b1a990` | Dirty git, warm neutral |
| Ember deep | `#6a5345` | Tab hover |
| Ember mid | `#8a6754` | Selected rows in lists/tables |
| Dark text | `#202a2f` | Text on light prompt segments |
| Cursor text | `#002831` | Character under the white block cursor; foot/Kitty selection background |

### Fish prompt mapping

| Segment | Colour |
|---|---|
| `user@host` | ember `b18a73` (red `865f5b` for root) |
| Path | slate `465660` |
| Vi mode N/I/R/V | red / green / yellow / blue |
| Virtualenv | blue `6a8e95` |
| Git clean / dirty / conflict | sage `66907d` / sand `b1a990` / rust `865f5b` |
| Battery | ember `b18a73` |
| Prompt arrow | blue `6a8e95` (red on non-zero exit) |

### TTY palette

`~/.bashrc` writes the same family into the Linux console with OSC `P0`–`PE`:

```
P0 #2c3941   P1 #865f5b   P2 #66907d   P3 #b1a990
P4 #6a8e95   P5 #b18a73   P6 #88b2ac   P7 #ececec
P8 #5d7079   P9 #865f5b   PA #66907d   PB #b1a990
PC #6a8e95   PD #b18a73   PE #ececec
```

## Everforest Dark Rice (Helix)

Source: `~/.config/helix/themes/everforest-dark-rice.toml`, built from Neovim's
`vim.g.everforest_colors_override` (everforest "hard", backgrounds darkened).
Zed's Everforest Dark Hard overrides use the same family.

| Name | Hex | Used for |
|---|---|---|
| `bg_dim` | `#14191c` | Window borders, inactive statusline, bufferline |
| `bg0` | `#1d2429` | Editor background, gutter |
| `bg1` | `#242e32` | Statusline, cursorline, rulers |
| `bg2` | `#2d373b` | Popups, menus, secondary selection |
| `bg3` | `#374146` | Indent guides |
| `bg4` | `#3f474c` | Whitespace, separators |
| `bg_visual` | `#422d39` | Primary selection |
| `fg` | `#d3c6aa` | Text |
| `red` | `#e67e80` | Keywords, errors |
| `orange` | `#e69875` | Operators, labels |
| `yellow` | `#dbbc7f` | Types, warnings |
| `green` | `#a7c080` | Functions, strings, success |
| `aqua` | `#83c092` | Strings, symlinks |
| `blue` | `#7fbbb3` | Members, info, links |
| `purple` | `#d699b6` | Constants, directives |
| `grey0` | `#7a8478` | Line numbers, dim text |
| `grey1` | `#859289` | Comments |
| `grey2` | `#9da9a0` | Punctuation, statusline text |

Mode indicator: normal `#a7c080` (green), insert `#d3c6aa` (fg), select
`#7fbbb3` (blue). Diagnostics use curl underlines in the matching accent.

## Noctalia sunset (`wp13196799-vib`)

Custom palette at `~/.config/noctalia/palettes/wp13196799-vib.json`. Dark
variant:

| Role | Hex |
|---|---|
| Primary | `#e49567` (sunset orange) |
| On primary | `#251d18` |
| Secondary | `#e1ce51` (warm yellow) |
| Tertiary | `#ace151` (acid green) |
| Surface | `#291c14` (warm brown-black) |
| On surface | `#f3f2f2` |
| Surface variant | `#452e21` |
| Outline | `#74675f` |
| Hover | `#ace151` |
| Error | `#de7c43` |

Terminal sub-palette: red `#de7c43`, green `#e49567`, yellow `#e1ce51`, blue
`#ace151`, magenta `#ecb393`, cyan `#ece092`, white `#f3f2f2`, background
`#291c14`.

Noctalia is set to the community **Everforest** palette with this custom palette
selected; Yazi's flavor is generated from it.

## Rofi sunset

`~/.config/rofi/noctalia-sunset.rasi`:

| Name | Hex |
|---|---|
| Base background | `#1c1620e6` (warm plum, 90 %) |
| Surface | `#251c2ae6` |
| Surface alt | `#2f2436cc` |
| Orange | `#f0954f` |
| Peach | `#f5b787` |
| Lavender | `#b6a0d6` |
| Text | `#ede4f0` |
| Text dim | `#b8aac2` |
| Text muted | `#8a7d94` |
| Danger | `#e8735a` |

## Hyprland accents

| Role | Colour |
|---|---|
| Active border | `rgba(D6B5B4FF)` (dusty rose), 45° gradient |
| Inactive border | `rgba(595959aa)` |
| Shadow | off |

## GTK / Qt

| Toolkit | Theme / palette |
|---|---|
| GTK 3/4 | `Orchis-Orange-Dark-Compact` |
| Icons | `YAMIS` |
| Cursor | `default`, 24 px |
| Qt5 | Fusion style, `darker` colour scheme, YAMIS icons |
| Fonts | AtkynsonMono Nerd Font 11 |

## Fonts

| Font | Where |
|---|---|
| JetBrainsMono Nerd Font | Rofi, powerline glyphs, general Nerd Font fallback |
| AtkynsonMono Nerd Font | GTK/Qt UI, Noctalia shell |
| FreeMono | Noctalia digital clock widget |
| Noto CJK | CJK fallback |

`noto-fonts-cjk` and `ttf-jetbrains-mono-nerd` are explicit packages.

AtkynsonMono is provided by `otf-atkinsonhyperlegiblemono-nerd` 3.5.1-2
(`pacman -Qo /usr/share/fonts/OTF/AtkynsonMonoNerdFont-Regular.otf`). That
package is a dependency, not an explicit package. The family is named
"AtkynsonMono Nerd Font" even though the package is Atkinson Hyperlegible Mono.
