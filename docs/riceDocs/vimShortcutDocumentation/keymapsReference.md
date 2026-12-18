# Neovim keymaps — reference

Source of truth: `~/.config/nvim/lua/config/keymaps.lua`,
`~/.config/nvim/init.lua`, and `~/.config/nvim/lua/config/cheatsheet.lua`.
Leader is `Space`. Mode legend: `n` normal, `i` insert, `x` visual,
`o` operator-pending.

For the keyboard diagrams and the stock-Vim defaults, see
[`keymapVisual.md`](keymapVisual.md).

## Custom mappings

### Movement

| Mode(s) | Key | Maps to | Action |
|---|---|---|---|
| `n`, `x` | `h` | — (native) | Left |
| `n`, `x` | `n` | `v:count == 0 ? 'gj' : 'j'` | Down (display line) |
| `n`, `x` | `e` | `v:count == 0 ? 'gk' : 'k'` | Up (display line) |
| `n`, `x`, `o` | `i` | `l` | Right |
| `o` | `n` | `j` | Down |
| `o` | `e` | `k` | Up |

Counts are respected: `5n` moves down 5 real lines (not 5 display lines).

### Displaced commands

| Mode(s) | Key | Maps to | Action |
|---|---|---|---|
| `n`, `x`, `o` | `j` | `e` | End of word |
| `n`, `x`, `o` | `J` | `E` | End of WORD |
| `n`, `x` | `<leader>cj` | `J` | Join lines |
| `n`, `x`, `o` | `k` | `'Nn'[v:searchforward]` + `zv` | Next search result (direction aware) |
| `n`, `x`, `o` | `m` | `'nN'[v:searchforward]` + `zv` | Previous search result (direction aware) |
| `n` | `u` | `i` | Insert before cursor |
| `n` | `U` | `I` | Insert at line start |
| `x`, `o` | `u` | `i` | Inner text object (`cuw`, `du"`, `yu(`) |
| `n` | `l` | `u` | Undo |
| `n` | `L` | `Ctrl+r` | Redo |
| `n` | `H` | `:bprevious` | Previous buffer |
| `n` | `I` | `:bnext` | Next buffer |

### Marks

| Mode(s) | Key | Maps to | Action |
|---|---|---|---|
| `n`, `x` | `;` | `m` | Mark prefix: `;a` sets mark `a` |
| `n` | `'` | `` ` `` | Jump to the exact mark position |

`'` is Normal-only, so it stays available as a quote text object after the
`u`/`a` prefix (Visual and Operator-pending). Set marks with `;a`, then jump
with `'a` in Normal mode.
`'a` and `` `a `` both jump to the exact spot. The linewise mark jump is gone.
`''` jumps back to the exact position of the last jump.

`;` used to repeat `f`/`t` jumps. That repeat is gone; `f`/`t` themselves still
work, and `,` still repeats them backward.

### Windows

| Mode | Key | Action |
|---|---|---|
| `n` | `Ctrl+h` | Window left |
| `n` | `Ctrl+n` | Window down |
| `n` | `Ctrl+e` | Window up |
| `n` | `Ctrl+i` | Window right |

These use `remap = true` onto `Ctrl+w h/j/k/l`.

### Moving lines

| Mode | Key | Action |
|---|---|---|
| `n` | `Shift+n` / `Shift+e` | Move line down / up |
| `x` | `Shift+n` / `Shift+e` | Move selection down / up |
| `i` | `Alt+n` / `Alt+e` | Move line down / up |

In a terminal `Shift+n` / `Shift+e` arrive as capital `N` / `E`, so these
override the stock `N` (previous search) and `E` (end of WORD) in Normal and
Visual mode. Previous search is `m`; end of WORD is `J`.

Insert mode cannot use `Shift+n` / `Shift+e` without blocking capital letters,
so Insert uses `Alt+n` / `Alt+e`. Counts are honoured (`3Shift+n` moves three
lines; `3Alt+n` does the same in Insert).

### Insert mode

| Key | Action |
|---|---|
| `Shift+Enter` | Move the cursor right (mapped to `<Right>` in both `init.lua` and `keymaps.lua`) |
| `zm` | Return to Normal mode |
| `Alt+n` / `Alt+e` | Move line down / up |

**There is no `jk` mapping.** Use `zm` or `Esc`. The header comment in
`cheatsheet.lua` and all pages now say `zm`.

### Cheat sheet

| Key | Action |
|---|---|
| `<leader>hh` | Toggle the 9-page Colemak cheat sheet |

Inside the popup: `h`/`i` or left/right arrows page, `1`–`9` jump, `q`/`Esc`
close.

## Options that affect keys and editing

From `init.lua` and `lua/config/options.lua`:

```lua
vim.opt.clipboard = "unnamedplus"   -- system clipboard
vim.opt.shell = "/usr/bin/fish"     -- :! and :terminal
```

LazyVim's defaults are otherwise untouched (`timeoutlen`, `which-key`, etc.).

## Important stock Vim defaults

These are not custom mappings. They still work unless a custom row above
displaces them.

### Movement

| Key | Action |
|---|---|
| `w` / `W` | Next word / WORD |
| `b` / `B` | Previous word / WORD |
| `0` / `^` / `$` | Line start / first non-blank / line end |
| `gg` / `G` | Top / bottom of the file |
| `{n}G` | Go to line `n` |
| `f` / `t` / `,` | In-line find and reverse repeat |
| `%` | Matching bracket |
| `{` / `}` | Previous / next paragraph |
| `(` / `)` | Previous / next sentence |
| `M` | Middle of the screen |
| `Ctrl+d` / `Ctrl+u` | Half page down / up |
| `Ctrl+f` / `Ctrl+b` | Full page down / up |
| `Ctrl+y` | Scroll one line up |
| `zz` / `zt` / `zb` | Centre / top / bottom this line |
| `Ctrl+o` | Jump back in the jumplist |
| `*` / `#` | Search the word under the cursor forward / backward |

`H` and `L` are **not** top/bottom of the screen any more; they are previous
buffer and redo. `Ctrl+e` and `Ctrl+i` are window keys, so scroll-down and
jumplist-forward moved out of the way.

### Editing

| Key | Action |
|---|---|
| `d` / `c` / `y` | Delete / change / yank operators |
| `dd` / `cc` / `yy` | Whole-line forms |
| `D` / `C` | Delete / change to end of line |
| `Y` | Yank to end of line (`y$`) |
| `p` / `P` | Paste after / before |
| `x` / `X` | Delete character under / before the cursor |
| `r` / `R` | Replace one character / replace mode |
| `~` | Flip case |
| `gu` / `gU` / `g~` | Lowercase / UPPERCASE / swap case |
| `>>` / `<<` | Indent / unindent |
| `gq` | Reflow text |
| `.` | Repeat the last change |
| `J` (stock) | Join lines — now `<leader>cj` |
| `gJ` | Join lines without a space |
| `Ctrl+a` / `Ctrl+x` | Increment / decrement number |
| `q{reg}` / `qw` … | Record a macro |
| `@{reg}` / `@@` | Play / repeat a macro |
| `Q` | Repeat the last recorded register |

### Text objects

In this config the inner prefix is `u` (stock `i`); around is still `a`.
`iw` → `uw`, `i"` → `u"`, `i(` → `u(`, and so on. This applies to quotes too:
`vu'`, `cu'`, `du'`, `va'`, `ca'`, `da'`, `du"`, `da"`. The stock `vi'` / `ci'`
forms do **not** work, because `i` is Right in this config. Use `u` for inner.

### Registers

`"a` named, `"0` last yank, `"+`/`"*` clipboard, `"_` black hole, `"%` file
name, `".` last insert, `":` last command, `"/` last search.

### Search and replace

| Key | Action |
|---|---|
| `/text` / `?text` | Search forward / backward |
| `k` / `m` | Next / previous match |
| `gn` / `gN` | Select next / previous match |
| `:noh` | Clear search highlighting |
| `:s/old/new/g` | Replace on the current line |
| `:%s/old/new/g` | Replace in the file |
| `:%s/old/new/gc` | Replace with confirmation |

### Save, quit, command line

| Key | Action |
|---|---|
| `:w` / `:q` / `:wq` / `:x` | Save / quit / save and quit |
| `:q!` / `ZQ` | Quit without saving |
| `ZZ` | Save and quit |
| `:e file` / `:r file` | Edit / insert a file |
| `:!cmd` | Run a shell command (fish) |
| `q:` / `q/` | Command / search history |
| `@:` | Repeat the last command |
| `:earlier` / `:later` | Undo time travel |

## Important LazyVim defaults

### Files and search

| Key | Action |
|---|---|
| `<leader><space>` | Find file by name |
| `<leader>/` | Search text in the project |
| `<leader>fr` | Recent files |
| `<leader>,` | Switch buffer |
| `<leader>e` | File explorer |
| `<leader>bd` | Close buffer |
| `<leader>bb` | Last buffer |
| `s` | Flash jump (type 1–2 chars, press the label) |
| `S` | Flash Treesitter |

### Windows

| Key | Action |
|---|---|
| `<leader>-` | Split below |
| `<leader>\|` | Split right |
| `<leader>wd` | Close window |

### Editing

| Key | Action |
|---|---|
| `gcc` | Toggle line comment |
| `gc` (visual) | Toggle comment on selection |
| `>>` / `<<` | Indent / unindent |
| `.` | Repeat last change |
| `~` | Toggle case |
| `Ctrl+d` / `Ctrl+u` | Half page down / up |
| `%` | Matching bracket |
| `{` / `}` | Previous / next paragraph |
| `Ctrl+s` | Save |

### LSP / code

| Key | Action |
|---|---|
| `gd` | Go to definition |
| `gr` | Find references |
| `K` | Hover documentation |
| `<leader>ca` | Code action / fix |
| `<leader>cr` | Rename symbol |
| `<leader>cf` | Format file |
| `]d` / `[d` | Next / previous diagnostic |
| `<leader>cd` | Diagnostic on current line |
| `<leader>xx` | Problems panel |

### Managers and help

| Key | Action |
|---|---|
| `<leader>l` | Plugin manager (Lazy) |
| `:Mason` | Language servers / formatters |
| `:LazyExtras` | Enable LazyVim extras |
| `:checkhealth` | Diagnostics |
| `<leader>sk` | Search all keymaps |
| `<leader>?` | Buffer-local keymaps |
| `<leader>uC` | Colorscheme picker (light themes filtered out) |
| `<leader>qq` | Quit everything |

## Conflicts to remember

- `Ctrl+i` == `Tab` in most terminals. Window-right may not work; use
  `Ctrl+w l`. `Ctrl+o` (jumplist back) is unaffected.
- `Ctrl+e` / `Ctrl+i` also displace stock scroll-down / jumplist-forward.
- `Alt` is a real modifier in Zellij, but Hyprland also claims many
  `Alt` combinations. Zellij avoids them; Neovim's `Alt+n`/`Alt+e` should reach
  the terminal because Hyprland does not bind those two.
- `H`/`I` provide previous/next buffer. They replace LazyVim's `H`/`L` pair;
  `I` also displaces stock insert-at-line-start (now `U`), and `L` is redo.
- `k` / `m` (search) override the native up motion and the native mark prefix.
- In Visual mode, `u` is "inner", not undo. Undo is `l` (Normal mode only).
- `s` / `S` are Flash, not substitute. Use `r`, `cl`, or `cc`.
- `J` is end of WORD; join lines is `<leader>cj`.
- `Y` is still `y$` (Neovim's default), not `yy`.
