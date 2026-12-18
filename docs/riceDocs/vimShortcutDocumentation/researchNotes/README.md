# Neovim research notes

Reserved for keymap/plugin experiments.

## Questions to investigate

- `zm` vs `jk`: resolved — `zm` is the only Insert-mode escape mapping, and
  the comments, cheat-sheet pages, and docs now agree.
- The cheat-sheet footer no longer claims `n`/`e` scroll; the popup maps only
  page/number/close keys. Decide separately whether scroll maps are worth
  adding.
- `Ctrl+i` == `Tab` in most terminals. `Ctrl+w l` is documented as the reliable
  right-window fallback. Still worth checking whether Zellij can forward
  `Ctrl+i` distinctly.
- Visual-mode `u` is "inner text object", not undo. Consider whether that
  surprises users coming from stock Vim.
- Evaluate re-enabling `multicursor.nvim`; the spec is fully commented out.
- `example.lua` is disabled, so its Mason/LSP list does not run. Decide whether
  to move `ensure_installed` into a real plugin file.
- Colorscheme picker filters light and built-in schemes. Check that no desired
  dark plugin theme is accidentally filtered.
- Consider whether `<leader>hh` should be discoverable via which-key.

## Useful commands

```vim
:checkhealth
:Lazy
:LazyExtras
:Mason
:map
:verbose map <leader>cj
:verbose imap zm
:Inspect
```

Lua formatting:

```sh
stylua --check ~/.config/nvim
stylua ~/.config/nvim
```

## Reference

- LazyVim: <https://lazyvim.github.io/>
- Neovim docs: `:help`, `:help text-objects`, `:help map-modes`
- Config: `~/.config/nvim/`
- Lock file: `~/.config/nvim/lazy-lock.json`
