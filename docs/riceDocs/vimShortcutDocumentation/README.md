# Neovim

Neovim **0.12.6** with **LazyVim**, configured around a Colemak movement scheme
(`h n e i` = left/down/up/right).

| Document | Contents |
|---|---|
| [`keymapVisual.md`](keymapVisual.md) | Keyboard diagrams for every mode, custom binds + stock Vim defaults |
| [`keymapsReference.md`](keymapsReference.md) | Complete custom keymap tables + important LazyVim defaults |
| [`configAndPlugins.md`](configAndPlugins.md) | Bootstrap, options, colorschemes, plugins, LSP, extras |
| [`researchNotes/`](researchNotes/README.md) | Space for Neovim experiments |

## Files

```
~/.config/nvim/
├── init.lua                 entry point; requires config.lazy
├── lazyvim.json             enabled LazyVim extras (clangd, rust)
├── lazy-lock.json           pinned plugin commits
├── stylua.toml              Lua formatting (2 spaces, 120 cols)
├── .neoconf.json            lua_ls / neodev settings
├── lua/config/
│   ├── lazy.lua             lazy.nvim bootstrap + LazyVim spec
│   ├── options.lua          extra options (`shell = fish`)
│   ├── keymaps.lua          all custom keymaps
│   ├── cheatsheet.lua       9-page <leader>hh popup
│   └── autocmds.lua         empty (defaults only)
└── lua/plugins/
    ├── colorscheme.lua      many themes; Everforest default
    ├── smear.lua            animated cursor
    ├── multicursor.lua      disabled (returns {})
    └── example.lua          LazyVim sample, short-circuited
```

`README.md`, `LICENSE`, `.gitignore`, and an `Untitled` file (`foo foo foo`) are
leftovers from the LazyVim starter and do not affect runtime.

## Quick start

| Action | Key |
|---|---|
| Open the built-in cheat sheet | `<leader>hh` (leader = Space) |
| Search all keymaps | `<leader>sk` |
| Buffer-local keymaps | `<leader>?` |
| Plugin manager | `<leader>l` or `:Lazy` |
| Health check | `:checkhealth` |

## Leaving Insert mode

The config uses **`zm`**, not `jk`, to leave Insert mode:

```lua
map("i", "zm", "<Esc>", { desc = "Back to normal mode" })
```

`Esc` always works too. There is no `jk` mapping. The cheat sheet and the docs
now say `zm` consistently.

## Marks and search

- `;a` sets mark `a` (`;` is the mark prefix; it no longer repeats `f`/`t`).
- `'a` jumps to the exact spot; `` `a `` does the same.
- `k` / `m` are next / previous search match; `n` / `e` are down / up.
- `Shift+n` / `Shift+e` move lines in Normal/Visual; `Alt+n` / `Alt+e` do it in
  Insert.

See [`keymapsReference.md`](keymapsReference.md) for the tables and
[`keymapVisual.md`](keymapVisual.md) for the diagrams.

## Related config

- `vim.opt.clipboard = "unnamedplus"` — system clipboard for yanks/deletes.
- `vim.opt.shell = "/usr/bin/fish"` — `:!` and `:terminal` use fish.
- Default `EDITOR`/`VISUAL` is `nvim` (bashrc, environment.d, Hyprland).
- Yazi, Zellij, Helix, and Zed all follow the same Colemak movement idea.
