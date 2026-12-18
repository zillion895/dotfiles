# Neovim config and plugins

## Bootstrap

`~/.config/nvim/init.lua`:

```lua
require("config.lazy")
vim.keymap.set("i", "<S-CR>", "<Right>", { noremap = true, silent = true })
vim.opt.clipboard = "unnamedplus"
```

`lua/config/lazy.lua`:

- Clones `lazy.nvim` into `stdpath("data") .. "/lazy/lazy.nvim"` if missing.
- Loads `{ "LazyVim/LazyVim", import = "lazyvim.plugins" }` and `{ import = "plugins" }`.
- `lazy = false`, `version = false` (track latest commits), install fallback
  colorscheme `tokyonight`, then `habamax`.
- Update checker enabled, desktop notifications disabled.
- Disables the runtime plugins `gzip`, `tarPlugin`, `tohtml`, `tutor`,
  `zipPlugin` (keeps `matchit`, `matchparen`, `netrwPlugin`).

## Options

`lua/config/options.lua` adds only:

```lua
vim.opt.shell = "/usr/bin/fish"
```

Everything else is LazyVim's default option set. `lua/config/autocmds.lua` is
empty (LazyVim defaults only).

## LazyVim extras

`lazyvim.json` enables:

```json
"lazyvim.plugins.extras.lang.clangd",
"lazyvim.plugins.extras.lang.rust"
```

That pulls in `clangd_extensions.nvim`, `crates.nvim`, `rustaceanvim`, and their
LSP/treesitter setup. `install_version` is 8.

## Colorschemes

`lua/plugins/colorscheme.lua` installs many themes and sets **Everforest** as the
default.

### Everforest (active)

```lua
vim.g.everforest_background = "hard"
vim.g.everforest_enable_italic = true
vim.g.everforest_better_performance = 1
```

Background shades are overridden darker than the stock "hard" palette
(`bg_dim #14191c`, `bg0 #1d2429`, `bg1 #242e32`, …), with matching visual and
diff backgrounds.

### Other installed themes

| Theme | Variant / notes |
|---|---|
| Kanagawa | `wave` (also `dragon`, `lotus`) |
| Catppuccin | `mocha` |
| Gruvbox | `medium` contrast |
| Gruvbox Material | `medium`, italic, performance mode |
| Rose Pine | `main` (moon/dawn available) |
| Nightfox | `:colorscheme nightfox` / carbonfox / duskfox / nordfox / terafox / dayfox / dawnfox |
| OneDark | `warm` |
| Matrix | green on black, high contrast, no italic |
| Evangelion | Eva-01 purple/green/orange |
| Cyberdream | neon cyberpunk |
| Synthwave '84 (`synthweave`) | pink/cyan glow |
| Neofusion | retro blues/teals with custom syntax overrides (purple strings, pink numbers, orange types) |

### Picker

`<leader>uC` opens the colorscheme picker. The custom finder hides:

- every built-in Neovim colorscheme (anything under `$VIMRUNTIME`),
- light variants (`*-light`, `*-day`, `*-dawn`, `*-lotus`, `*-latte`).

Plugin dark themes remain listed.

## Plugin list

From `lazy-lock.json`, grouped by role:

### Core / UI

`lazy.nvim`, `LazyVim`, `plenary.nvim`, `nui.nvim`, `snacks.nvim`,
`which-key.nvim`, `noice.nvim`, `lualine.nvim`, `bufferline.nvim`,
`mini.ai`, `mini.icons`, `mini.pairs`, `tokyonight.nvim`

### LSP, completion, AI

`nvim-lspconfig`, `mason.nvim`, `mason-lspconfig.nvim`, `blink.cmp`,
`blink-copilot`, `copilot.lua`, `friendly-snippets`, `lazydev.nvim`

### Treesitter

`nvim-treesitter`, `nvim-treesitter-textobjects`, `nvim-ts-autotag`,
`ts-comments.nvim`

### Git

`gitsigns.nvim`, `neogit`, `diffview.nvim`

### Search, lint, format, diagnostics

`flash.nvim`, `grug-far.nvim`, `nvim-lint`, `conform.nvim`, `trouble.nvim`,
`todo-comments.nvim`, `persistence.nvim`

### Language extras

`clangd_extensions.nvim`, `crates.nvim`, `rustaceanvim`

### Colors

`everforest`, `kanagawa.nvim`, `catppuccin`, `gruvbox.nvim`,
`gruvbox-material`, `rose-pine`, `nightfox.nvim`, `onedark.nvim`,
`matrix-nvim`, `evangelion.nvim`, `cyberdream.nvim`, `synthweave.nvim`,
`neofusion.nvim`

### Cursor effect

`smear-cursor.nvim`

## Custom plugin files

### `lua/plugins/smear.lua`

Enables the animated smear cursor for buffer/window switches, neighbor-line
movement, scrolling in buffer space, and insert mode. Legacy computing symbols
are **off** (the font supports them, but they are not enabled).

### `lua/plugins/multicursor.lua`

The entire `multicursor.nvim` spec is commented out; the file returns `{}` so
`import = "plugins"` stays valid. Multiple cursors are **not active**.

### `lua/plugins/example.lua`

Starts with `if true then return {} end`, so none of the sample LazyVim
overrides in it apply (no pyright, no tsserver/typescript.nvim, no extra
treesitter parsers, no added Mason tools, no mini-starter). It is a reference
file only.

## Mason / LSP

`mason.nvim` and `mason-lspconfig.nvim` are installed by LazyVim. Because
`example.lua` is disabled, the `ensure_installed` list in it
(`stylua`, `shellcheck`, `shfmt`, `flake8`, `pyright`, `tsserver`) does **not**
run. Language servers come from LazyVim's defaults plus the enabled
`clangd` and `rust` extras.

Useful commands:

```vim
:Mason
:LazyExtras
:Lazy
:checkhealth
```

## Formatting and linting

- `conform.nvim` formats on LazyVim's defaults.
- `nvim-lint` provides linters.
- `stylua.toml`: 2-space indent, 120-column width, used for Lua files.
- `.neoconf.json` enables `neodev`/`lua_ls` plugin awareness for editing this
  config.

## Updating

```vim
:Lazy update      " update plugins (writes lazy-lock.json)
:Lazy sync        " install missing + clean removed
:Lazy restore     " return to the pinned lock file
```

The lock file pins exact commits, so `:Lazy restore` reproduces the recorded
plugin set.
