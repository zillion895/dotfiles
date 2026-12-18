# Editors and terminal tools

Neovim is documented separately in
[`../vimShortcutDocumentation/`](../vimShortcutDocumentation/README.md). This file
covers the other editors and the terminal utilities.

## Helix

Config: `~/.config/helix/config.toml`
Languages / formatters: `~/.config/helix/languages.toml`
Theme: `~/.config/helix/themes/everforest-dark-rice.toml`
Cheatsheet: `~/.config/helix/cheatsheet.md` (`Space h h` opens it in a vertical split)

Helix mirrors the Neovim/Zed Colemak layer where Helix allows it. Movement is
`h n e i`; the cheatsheet and config agree on that.

### Normal mode

| Key | Action |
|---|---|
| `h` / `n` / `e` / `i` | Left / down (visual line) / up (visual line) / right |
| `j` / `J` | End of word / end of WORD |
| `k` / `K` | Next / previous search match |
| `u` / `U` | Insert / insert at line start |
| `l` / `L` | Undo / redo |
| `H` / `I` | Previous / next buffer |
| `o` / `O` | Open line below / above |
| `A-j` / `A-k` | Join selections / keep selections |
| `C-w h/n/e/i` | Jump to view left/down/up/right |
| `Space w h/n/e/i` | Same window navigation |
| `C-w v` / `C-w s` | Vertical / horizontal split |
| `C-w q` / `C-w o` | Close window / only this window |

### Select mode

`h/n/e/i` extend the selection; `k/K` extend search; `j/J` extend to word end.

### Space menus

| Key | Action |
|---|---|
| `Space h h` | Cheatsheet in a vertical split |
| `Space h c` / `Space h l` | Edit `config.toml` / `languages.toml` |
| `Space h r` | Reload config |
| `Space h t` | `:tutor` |
| `Space q q` / `Space q a` | Quit / quit all |
| `Space q w` / `Space q b` | Write / close buffer |
| `Space l a/r/f` | Code action / rename / format |
| `Space l h/d/R` | Hover / definition / references |
| `Space l n/p` | Next / previous diagnostic |

Stock Helix pickers stay put: `Space f` file picker, `Space e` file explorer,
`Space b` buffers, `Space j` jumplist, `Space g` changed files, `Space /`
global search, `Space s`/`S` symbols, `Space d`/`D` diagnostics, `Space c`
comments, `Space a` code action, `Space r` rename.

### Theme and UI

- Everforest Dark Rice: Neovim's darkened hard palette (`bg0 #1d2429`,
  `bg_dim #14191c`, …) with curl-underlined diagnostics, a git diff gutter,
  coloured mode indicator, relative line numbers, indent guides, rulers at
  80/120, and a `multiple` bufferline.
- Statusline: mode, file name, modified flag, branch, diagnostics, selection
  count, position, file type.
- Soft wrap is off for code and on for Markdown, reStructuredText, and commit
  messages.
- Auto-format on save: Lua (`stylua`), shell (`shfmt`), C/C++ (`clang-format`).
  Lua LSP is Mason's `lua-language-server`; C/C++ uses system `clangd`.

### Helix limitations

Helix has no marks (`;`/`'`), no move-line command (`S-n`/`S-e`), and no
multi-key insert mapping (so Neovim's `zm` escape cannot be bound). Use `C-s`
then `Space j` for a marks-like jumplist, and `Esc` to leave insert mode.

## Zed

Config: `~/.config/zed/settings.json`
Keymap / cheat sheet: `~/.config/zed/keymap.json` (`Space h h` inside Zed)

Highlights:

| Setting | Value |
|---|---|
| Vim mode | on |
| System clipboard | always (matches Neovim `unnamedplus`) |
| Which-key | on, 200 ms delay |
| AI | `disable_ai = true` |
| Agent default model | Ollama `qwen2.5:3b` (thinking off) |
| Edit predictions | Ollama |
| Theme | system: One Light / Everforest Dark Hard (material) |
| UI / buffer font | 16 / 15 |
| Relative line numbers | on |
| Integrated terminal shell | fish |
| Panel toggles | close when pressed again (`close_panel_on_toggle`) |

Chrome is deliberately reduced: no minimap, no scrollbars, no status bar, no
tab icons/git status, hover-only close buttons, no quick actions or
breadcrumbs-driven toolbar, and a minimal title bar. Tab-bar colours are
overridden for One Light and Everforest Dark Hard so the tab strip blends into
the editor.

### Vim parity with Neovim

Zed mirrors the Neovim Colemak layer:

| Key | Action |
|---|---|
| `h` / `n` / `e` / `i` | Left / down / up / right |
| `u` / `U` | Insert / insert at line start |
| `j` / `J` | End of word / end of WORD |
| `l` / `L` | Undo / redo |
| `k` / `m` | Next / previous search match |
| `H` / `I` | Previous / next buffer |
| `;a` | Set mark `a` |
| `'a` | Jump to the exact mark (Normal mode only) |
| `N` / `E` | Move line down / up (Normal and Visual) |
| `Alt+n` / `Alt+e` | Move line down / up (Insert) |
| `zm` | Leave Insert mode |
| `Space h h` | Open the Zed cheat-sheet header |

`'` is Normal-only so quote text objects (`vu'`, `cu'`, `da'`) keep working;
the around prefix `a` is unchanged.

### Multiple cursors

Zed has no keyboard action that drops a cursor at an arbitrary spot and leaves
it there while you move elsewhere — once more than one cursor exists, every
movement command moves all of them. For arbitrary positions, use `Alt+click`
(controlled by Zed's `multi_cursor_modifier` setting, default `alt`).

The keyboard group is `Space m`, available in Normal and Visual mode:

| Key | Action |
|---|---|
| `Space m n` / `Space m e` | Add a cursor below / above |
| `Space m k` / `Space m K` | Add a cursor at the next / previous occurrence |
| `Space m j` | Add a cursor at every occurrence |
| `Space m s` | Split the selection into one cursor per line |
| `Space m a` | Align the cursors in one column |
| `Space m d` | Duplicate the selection at every cursor |
| `Space m r` / `Space m R` | Make the next / previous cursor primary |
| `Space m p` | Drop all but the newest cursor (rotate first to choose which survives) |
| `Space m o` | Open every cursor in a multibuffer |
| `Space m c` | Show cursor names |
| `g l` / `g L` | Next / previous occurrence (Zed's native vim binding) |
| `g a` / `g >` / `g <` | All occurrences / skip to next / skip to previous |

Zed's vim macros stay on `q` (record) and `Q` (replay).

## Micro

- `~/.config/micro/bindings.json` is `{}` (default bindings).
- Backups and buffer history exist under `~/.config/micro/`.
- Used as an alternative terminal editor (also in Yazi's opener list).

## btop

Config: `~/.config/btop/btop.conf` (btop 1.4.7)

Notable settings:

| Setting | Value |
|---|---|
| Theme | Default |
| Update interval | 2000 ms |
| Graph symbols | braille |
| Boxes shown | cpu, mem, net, proc |
| Custom presets | CPU+proc, CPU+mem+net, CPU+net (block/tty variants) |
| Rounded corners | on |
| Vim keys | off |
| Process sorting | `cpu lazy` |
| Memory/disk units | bytes, binary (base 2) |
| GPU info | auto, NVIDIA + AMD + Intel shown |
| CPU watts / temp | on, auto sensor, celsius |
| Battery | on, auto |
| NVIDIA PCIe / AMD RSMI | on |
| Save on exit | on |

## Fastfetch

Config: `~/.config/fastfetch/config.jsonc`

Three visual blocks with Nerd Font glyph keys:

1. **Hardware** (green): host, CPU, GPU, disk, memory, swap, display,
   brightness, battery, power adapter, gamepad, Bluetooth, sound.
2. **Session** (yellow): shell, terminal, font, desktop environment, WM, theme,
   icons, wallpaper.
3. **System** (blue): user@host, distro, kernel, package count, uptime, media,
   local/public IP, Wi-Fi SSID, locale.

> The fish greeting runs `fastfetch --config examples/28.jsonc`, which loads
> Fastfetch's bundled example layout, **not** the custom
> `~/.config/fastfetch/config.jsonc`. Running plain `fastfetch` uses the custom
> config. If the greeting should show the custom layout, drop the `--config`
> argument in `~/.config/fish/config.fish`.

## cava

Config: `~/.config/cava/config`

Every active section is at its defaults; all tweakable lines are commented out.
That means cava auto-detects the audio backend (PipeWire first on this system)
and uses the default monitor source, 60 fps, automatic bar count, and the
default colour/smoothing settings.

## lazygit

`~/.config/lazygit/config.yml` exists but is **empty** (0 bytes), so lazygit
runs entirely on defaults. It inherits `$EDITOR`/`$VISUAL` (`nvim`) for editing.

## Misc notes

- `vim`, `micro`, `helix`, `neovim`, and `zed` are all installed. Default MIME
  handlers point text and code at `nvim.desktop` (see
  [`other-apps.md`](other-apps.md)).
- `repgrep` is installed for interactive ripgrep-based replacement.
- `python-pipx` and `go` support installing/running small tools without touching
  system Python.
