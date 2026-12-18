# Neovim keymap — visual map

A keyboard-first map of **every key that matters**, not just the remaps. It is
written like the printable Vim cheat sheets: diagrams first, tables second.

- **Leader** is `Space`. Press it and pause; which-key lists what can follow.
- **Movement is Colemak:** `h n e i` = left / down / up / right.
- Stock Vim is `h j k l`. Tutorials are written for QWERTY, so use the
  [translator](#10-translating-qwerty-tutorials) at the end.

**Legend used in the diagrams**

| Mark | Meaning |
|---|---|
| `*` | Your custom remap — different from stock Vim |
| (no mark) | Stock Vim or LazyVim default — not one of your remaps |
| `+` | LazyVim or plugin default (used in the tables) |
| ✕ | Overridden — the stock command is no longer on that key |

---

## 1. Base layer — what the keys type

```
┌─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┐
│  q  │  w  │  f  │  p  │  g  │  j  │  l  │  u  │  y  │  ;  │
├─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┤
│  a  │  r  │  s  │  t  │  d  │  h  │  n  │  e  │  i  │  o  │
├─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┤
│  z  │  x  │  c  │  v  │  b  │  k  │  m  │  ,  │  .  │  /  │
└─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┘
```

Shift the same keys for capitals and symbols: `Q W F P G J L U Y :`, `A R S T
D H N E I O`, `Z X C V B K M < > ?`.

---

## 2. Normal mode — full keyboard diagram

The top line of each cell is the key; the bottom line is what it does.
`*` means you remapped it; unmarked keys are stock Vim (or LazyVim where noted
in the tables).

```
┌─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┐
│  q  │  w  │  f  │  p  │  g  │  j  │  l  │  u  │  y  │  ;  │
│ rec │word │find │paste│ go  │end* │undo*│ ins*│yank │mark*│
├─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┤
│  a  │  r  │  s  │  t  │  d  │  h  │  n  │  e  │  i  │  o  │
│ app │ repl│flash│ till│ del │  ←  │ ↓*  │ ↑*  │ →*  │open │
├─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┤
│  z  │  x  │  c  │  v  │  b  │  k  │  m  │  ,  │  .  │  /  │
│ fold│ cut │ chg │ vis │ back│next*│prev*│ rev │ rep │find │
└─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┘
```

| Label | What it does | Stock command |
|---|---|---|
| `← ↓* ↑* →*` | Move by **display** line (`gj`/`gk`); counts use real lines | `h j k l` |
| `end*` | End of word | `e` |
| `undo*` | Undo | `u` |
| `ins*` | Insert before the cursor | `i` |
| `mark*` | Mark prefix (`;a` sets mark `a`) | `m` |
| `flash+` | Jump anywhere with Flash | — |
| `next*` / `prev*` | Next / previous search match | `n` / `N` |
| `rec` | Record a macro | `q` |
| `word` / `back` | Next / previous word | `w` / `b` |
| `find` / `till` / `rev` | Find char / just before it / repeat backward | `f` / `t` / `,` |
| `paste` / `yank` | Paste / yank | `p` / `y` |
| `del` / `cut` / `chg` | Delete / delete char / change | `d` / `x` / `c` |
| `app` | Append after the cursor | `a` |
| `repl` | Replace one character / replace mode | `r` / `R` |
| `open` | Open a line below | `o` |
| `vis` | Visual mode | `v` |
| `rep` | Repeat the last change | `.` |
| `fold` / `go` | Fold / `g` prefix commands | `z` / `g` |

---

## 3. Shift layer — Normal mode

```
┌─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┐
│  Q  │  W  │  F  │  P  │  G  │  J  │  L  │  U  │  Y  │  :  │
│ rec │WORD │fin← │pstB │ bot │endW*│redo*│ ins*│yank$│ cmd │
├─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┤
│  A  │  R  │  S  │  T  │  D  │  H  │  N  │  E  │  I  │  O  │
│app$ │ repl│flash│til← │del$ │pbuf*│mv↓* │mv↑* │nbuf*│open↑│
├─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┤
│  Z  │  X  │  C  │  V  │  B  │  K  │  M  │  <  │  >  │  ?  │
│ZZ/ZQ│del← │chg$ │visL │backW│hover│ mid │outd │ ind │srch←│
└─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┴─────┘
```

| Label | What it does | Stock command |
|---|---|---|
| `endW*` | End of WORD | `E` |
| `redo*` | Redo | `Ctrl+r` |
| `ins*` | Insert at the start of the line | `I` |
| `pbuf*` / `nbuf*` | Previous / next buffer | LazyVim `H` / `L` |
| `mv↓*` / `mv↑*` | Move the current line down / up | — |
| `pstB` | Paste before the cursor | `P` |
| `fin←` / `til←` | Find / till the previous character | `F` / `T` |
| `bot` / `mid` | Bottom / middle of the screen | `G` / `M` |
| `app$` / `del$` / `chg$` | Append / delete / change to end of line | `A` / `D` / `C` |
| `open↑` | Open a line above | `O` |
| `yank$` | Yank to end of line (`Y` is not `yy`) | `Y` |
| `rec` | Repeat the last recorded register | `Q` |
| `del←` | Delete the character before the cursor | `X` |
| `visL` | Visual line mode | `V` |
| `hover+` | Hover documentation (LazyVim) | `K` |
| `outd` / `ind` | Outdent / indent | `<` / `>` |
| `srch←` | Search backward | `?` |
| `ZZ/ZQ` | Save-quit / quit without saving | `ZZ` / `ZQ` |
| `cmd` | Command line | `:` |

---

## 4. Insert mode — special keys

Insert mode is mostly just typing. These are the non-typing keys.

```
                        ┌───────────────┐
   leave insert          │  Esc   or zm* │
                        └───────────────┘

   move cursor right     Shift+Enter*        (same as the → key)
   move line down/up     Alt+n* / Alt+e*
   delete previous word  Ctrl+w
   delete to line start  Ctrl+u
   backspace             Ctrl+h  or  Backspace
   paste a register      Ctrl+r {register}
   run one normal cmd    Ctrl+o {command}
   completion            Ctrl+n / Ctrl+p
   indent / dedent       Ctrl+t / Ctrl+d
   literal next char     Ctrl+v {char}
```

| Key | Action |
|---|---|
| `u` | Insert before the cursor (stock `i`) |
| `U` | Insert at the start of the line (stock `I`) |
| `a` / `A` | Append after the cursor / at the end of the line |
| `o` / `O` | Open a line below / above |
| `zm` | Leave Insert mode (**not** `jk`; there is no `jk` mapping) |
| `Shift+Enter` | Move the cursor right — mapped to `<Right>` in `init.lua` |
| `Alt+n` / `Alt+e` | Move the current line down / up |
| `Ctrl+w` | Delete the previous word |
| `Ctrl+u` | Delete to the start of the line |
| `Ctrl+r{reg}` | Paste a register, e.g. `Ctrl+r"` |
| `Ctrl+o{cmd}` | Run one Normal-mode command, then return to Insert |
| `Ctrl+n` / `Ctrl+p` | Next / previous completion item |
| `Ctrl+t` / `Ctrl+d` | Indent / dedent the current line |
| `Ctrl+v{char}` | Insert the next character literally |

> Why not `Shift+n` / `Shift+e` in Insert mode? In a terminal those are simply
> capital `N` and `E`. Using them for line moves would stop you typing those
> letters. `Alt+n` / `Alt+e` avoid that.

---

## 5. Visual and operator-pending

Visual mode uses the same movement keys. The differences are the object prefix
and the line moves.

```
   v      select characters             V      select whole lines
   Ctrl+v select a rectangle (block)    o      jump to the other end
   Esc    cancel

   movement   h n e i   (or any motion)
   text obj   u = inner      a = around
   line move  Shift+n / Shift+e   (move selection down / up)
   act        d delete   y yank   c change   > indent   gc comment
```

| Key | Action |
|---|---|
| `h` / `n` / `e` / `i` | Move / extend the selection left / down / up / right |
| `j` / `J` | End of word / end of WORD |
| `k` / `m` | Next / previous search match |
| `u` | Inner text object (`uw`, `u"`, `u(`) — stock `i` |
| `a` | Around text object (`aw`, `a"`, `a(`) — stock |
| `v` / `V` / `Ctrl+v` | Character / line / block selection |
| `Shift+n` / `Shift+e` | Move the selection down / up |
| `<leader>cj` | Join the selected lines |
| `gcc` / `gc` | Comment / uncomment (LazyVim) |
| `>` / `<` | Indent / outdent the selection |
| `gU` / `gu` / `g~` | UPPERCASE / lowercase / swap case |
| `~` | Swap the case of the selection |
| `o` | Jump to the other end of the selection |
| `Esc` | Cancel |

> In Visual mode, `u` is the **inner text object**, not undo. Undo is `l`, and
> only in Normal mode. Likewise `U` still uppercases a selection, but in Normal
> mode `U` inserts at the start of the line.

---

## 6. Stock Vim defaults that still work

These are the built-in commands your remaps did not take. They are written the
**stock Vim way**; the translation table for the moved ones is in
[§10](#10-translating-qwerty-tutorials).

### 6.1 Command clusters

```
MOTIONS                          OPERATORS (verb + motion)
 w  W    next word / WORD          d  delete        c  change
 b  B    previous word / WORD      y  yank          p  paste
 e  E    end word / WORD           >  <   indent    =  autoindent
 ge gE   previous end              ~       flip case
 0  ^ $  line start / first / end  gu gU g~  case operators
 g_      last non-blank            gq gw     reflow text
 gg G    file top / bottom
 f t ,   in-line find              TEXT OBJECTS (stock: i = inner, a = around)
 %       matching bracket            iw aw  word       iW aW  WORD
 { }     paragraph                   is as  sentence   ip ap  paragraph
 ( )     sentence                    i" a"  "..."      i' a'  '...'
 |       go to column                i( a(  ( )        i{ a{  { }
                                     i[ a[  [ ]        i< a<  < >
                                     it at  tag
```

### 6.2 Movement

| Stock Vim | You press | Action |
|---|---|---|
| `h` | `h` | Left |
| `j` / `k` | `n` / `e` | Down / up (display line with no count; real line with a count) |
| `l` | `i` | Right |
| `w` / `W` | `w` / `W` | Next word / WORD |
| `b` / `B` | `b` / `B` | Previous word / WORD |
| `e` / `E` | `j` / `J` | End of word / WORD |
| `ge` / `gE` | `ge` / `gE` | Previous word end / WORD end |
| `0` / `^` / `$` / `g_` | same | Line start / first non-blank / line end / last non-blank |
| `gg` / `G` | same | Top / bottom of the file |
| `{n}G` | same | Go to line `n` |
| `f{char}` / `F{char}` | same | Jump to a character forward / backward |
| `t{char}` / `T{char}` | same | Jump to just before / after a character |
| `;` / `,` | `,` only | Repeat the find backward (`;` is now the mark prefix) |
| `%` | same | Matching bracket |
| `(` / `)` | same | Previous / next sentence |
| `{` / `}` | same | Previous / next paragraph |
| `H` / `M` / `L` | `M` only | Middle of the screen (`H`/`L` are buffers/redo) |
| `Ctrl+d` / `Ctrl+u` | same | Half page down / up |
| `Ctrl+f` / `Ctrl+b` | same | Full page down / up |
| `Ctrl+e` / `Ctrl+y` | `Ctrl+y` only | Scroll one line up (`Ctrl+e` is window up) |
| `zz` / `zt` / `zb` | same | Centre / top / bottom this line |
| `Ctrl+o` / `Ctrl+i` | `Ctrl+o` only | Jump back in the jumplist (`Ctrl+i` is window right / Tab) |
| `''` | `''` | Back to the last jump (now the exact position) |
| `*` / `#` | same | Search the word under the cursor forward / backward |
| `gd` / `gr` | same | Go to definition / references (LSP) |
| `g;` / `g,` | same | Previous / next change position |
| `gi` | same | Insert at the last insert position |
| `|` | same | Go to a column |

Counts work everywhere: `5n` is five lines down, `3w` three words, `42G` line
42.

### 6.3 Editing and operators

| Stock Vim | You press | Action |
|---|---|---|
| `d{motion}` | same | Delete |
| `dd` | same | Delete the line |
| `D` | same | Delete to the end of the line |
| `c{motion}` | same | Change |
| `cc` / `C` | same | Change the line / to the end of the line |
| `y{motion}` / `yy` | same | Yank |
| `Y` | same | Yank to the end of the line (`y$` — Neovim's default) |
| `p` / `P` | same | Paste after / before |
| `x` / `X` | same | Delete the character under / before the cursor |
| `r{char}` | same | Replace one character |
| `R` | same | Replace mode |
| `s` / `S` | `r`, `cl`, `cc` | Substitute char / line — **Flash** now owns `s`/`S` |
| `~` | same | Flip the case of one character |
| `g~{motion}` | same | Swap-case operator |
| `gu{motion}` / `gU{motion}` | same | Lowercase / UPPERCASE |
| `gq{motion}` / `gw{motion}` | same | Reflow text |
| `>{motion}` / `<{motion}` | same | Indent / outdent |
| `>>` / `<<` | same | Indent / outdent the line |
| `==` / `={motion}` | same | Auto-indent |
| `gcc` / `gc{motion}` | same | Toggle comment (`+` LazyVim / ts-comments) |
| `.` | same | Repeat the last change |
| `u` | `l` | Undo |
| `Ctrl+r` | `L` | Redo |
| `U` | `l` | Undo line is gone; `U` inserts at line start |
| `J` | `<leader>cj` | Join lines with a space |
| `gJ` | same | Join lines without a space |
| `Ctrl+a` / `Ctrl+x` | same | Increment / decrement the number under the cursor |
| `&` | same | Repeat the last `:s` on this line |
| `q{reg}` / `q` | same | Start / stop recording a macro |
| `@{reg}` / `@@` | same | Play a macro / repeat the last one |
| `Q` | same | Repeat the last recorded register |

### 6.4 Registers

| Key | Register |
|---|---|
| `"a` … `"z` | Named registers |
| `"0` | Last yank |
| `"-` | Last small delete |
| `"+` / `"*` | System clipboard (`clipboard=unnamedplus` is on, so normal yanks use it) |
| `"_` | Black hole (delete without saving) |
| `"%` | Current file name |
| `".` | Last inserted text |
| `":` | Last command |
| `"/` | Last search |
| `:registers` | List every register |

Example: `"ayy` copies the line into register `a`, `"ap` pastes it.

### 6.5 Text objects

Pattern: **operator + inner/around + object**. In this config inner is `u`
(stock `i`); around stays `a`.

| Stock | You press | Object |
|---|---|---|
| `iw` / `aw` | `uw` / `aw` | Word |
| `iW` / `aW` | `uW` / `aW` | WORD |
| `is` / `as` | `us` / `as` | Sentence |
| `ip` / `ap` | `up` / `ap` | Paragraph |
| `i"` / `a"` | `u"` / `a"` | Double quotes |
| `i'` / `a'` | `u'` / `a'` | Single quotes |
| `` i` `` / `` a` `` | `` u` `` / `` a` `` | Backticks |
| `i(` / `a(` or `ib` / `ab` | `u(` / `a(` | Parentheses |
| `i{` / `a{` or `iB` / `aB` | `u{` / `a{` | Braces |
| `i[` / `a[` | `u[` / `a[` | Brackets |
| `i<` / `a<` | `u<` / `a<` | Angle brackets |
| `it` / `at` | `ut` / `at` | HTML / XML tag |

Examples: `cuw` change the word, `du"` delete inside the quotes, `da"` delete
the quotes too, `vu'` select inside single quotes, `yu(` copy inside the
parentheses, `vup` select the paragraph. The inner prefix is always `u`, so
`vi'` / `ci'` do not work — use `vu'` / `cu'`.

### 6.6 Search and replace

| Key | Action |
|---|---|
| `/text` / `?text` | Search forward / backward |
| `k` / `m` | Next / previous match |
| `*` / `#` | Search the word under the cursor forward / backward |
| `gn` / `gN` | Select the next / previous match (stock `g` command) |
| `:noh` | Clear search highlighting |
| `:s/old/new/g` | Replace on the current line |
| `:%s/old/new/g` | Replace in the whole file |
| `:%s/old/new/gc` | Replace with confirmation (`y` yes, `n` no, `a` all) |
| `:g/pattern/command` | Run a command on matching lines |

### 6.7 Files, save, quit, command line

| Key | Action |
|---|---|
| `:` | Command line |
| `:w` / `:q` / `:wq` / `:x` | Save / quit / save and quit |
| `:q!` / `ZQ` | Quit without saving |
| `ZZ` | Save and quit |
| `:e file` | Edit a file |
| `:r file` | Insert a file below the cursor |
| `:!cmd` | Run a shell command (uses fish) |
| `Ctrl+s` | Save (`+` LazyVim) |
| `q:` / `q/` | Command-line / search history |
| `@:` | Repeat the last command-line command |
| `:earlier` / `:later` | Travel through undo history |
| `gt` / `gT` | Next / previous tab |
| `:tabnew` | New tab |

### 6.8 Windows (stock `Ctrl+w` layer)

| Key | Action |
|---|---|
| `Ctrl+w s` | Split horizontally |
| `Ctrl+w v` | Split vertically |
| `Ctrl+w h/j/k/l` | Focus left / down / up / right |
| `Ctrl+w w` | Cycle windows |
| `Ctrl+w c` / `Ctrl+w q` | Close / quit a window |
| `Ctrl+w o` | Keep only this window |
| `Ctrl+w =` | Equalise sizes |
| `Ctrl+w r` | Rotate windows |

Your direct window keys are in [§7](#7-your-remap-summary); LazyVim's split
shortcuts are in [§8](#8-lazyvim--plugin-defaults).

---

## 7. Your remap summary

Every custom binding, in one table. Source of truth:
`~/.config/nvim/lua/config/keymaps.lua`, `init.lua`, and
`~/.config/nvim/lua/config/cheatsheet.lua`.

### Movement

| Mode | Key | Becomes | Action |
|---|---|---|---|
| `n`, `x` | `n` | `v:count == 0 ? 'gj' : 'j'` | Down |
| `n`, `x` | `e` | `v:count == 0 ? 'gk' : 'k'` | Up |
| `o` | `n` | `j` | Down |
| `o` | `e` | `k` | Up |
| `n`, `x`, `o` | `i` | `l` | Right |
| `n`, `x`, `o` | `j` | `e` | End of word |
| `n`, `x`, `o` | `J` | `E` | End of WORD |

### Search, marks, insert, undo

| Mode | Key | Becomes | Action |
|---|---|---|---|
| `n`, `x`, `o` | `k` | `'Nn'[v:searchforward]` + `zv` | Next search match |
| `n`, `x`, `o` | `m` | `'nN'[v:searchforward]` + `zv` | Previous search match |
| `n`, `x` | `;` | `m` | Mark prefix (`;a` sets mark `a`) |
| `n` | `'` | `` ` `` | Jump to the exact mark position |
| `n` | `u` | `i` | Insert |
| `n` | `U` | `I` | Insert at line start |
| `x`, `o` | `u` | `i` | Inner text object |
| `n` | `l` | `u` | Undo |
| `n` | `L` | `Ctrl+r` | Redo |
| `n` | `H` | `:bprevious` | Previous buffer |
| `n` | `I` | `:bnext` | Next buffer |
| `n`, `x` | `<leader>cj` | `J` | Join lines |
| `n` | `<leader>hh` | `toggle_cheatsheet()` | Toggle the 9-page cheat sheet |

### Windows and line moves

| Mode | Key | Action |
|---|---|---|
| `n` | `Ctrl+h` / `Ctrl+n` / `Ctrl+e` / `Ctrl+i` | Focus window left / down / up / right |
| `n` | `Shift+n` / `Shift+e` | Move line down / up |
| `x` | `Shift+n` / `Shift+e` | Move selection down / up |
| `i` | `Alt+n` / `Alt+e` | Move line down / up |
| `i` | `Shift+Enter` | Move cursor right |
| `i` | `zm` | Leave Insert mode |

Counts work on the line moves: `3Shift+n` moves three lines.

---

## 8. LazyVim / plugin defaults

| Key | Action |
|---|---|
| `s` | Flash jump — type 1–2 characters, then press the label |
| `S` | Flash Treesitter — select a syntax node |
| `K` | Hover documentation |
| `gcc` / `gc` | Toggle comment (line / selection) |
| `<C-s>` | Save |
| `<leader><space>` | Find a file by name |
| `<leader>/` | Search text in the project |
| `<leader>,` | Switch buffer |
| `<leader>e` | File explorer |
| `<leader>fr` | Recent files |
| `<leader>bd` | Close buffer |
| `<leader>bb` | Last buffer |
| `<leader>-` | Split below |
| `<leader>\|` | Split right |
| `<leader>wd` | Close window |
| `<leader>ca` | Code action / fix |
| `<leader>cr` | Rename symbol |
| `<leader>cf` | Format file |
| `<leader>cd` | Diagnostic on the current line |
| `<leader>xx` | Problems panel (Trouble) |
| `]d` / `[d` | Next / previous diagnostic |
| `<leader>uC` | Colorscheme picker |
| `<leader>l` | Plugin manager (Lazy) |
| `<leader>sk` | Search every keymap |
| `<leader>?` | Buffer-local keymaps |
| `<leader>qq` | Quit everything |
| `<leader>hh` | This cheat sheet (custom) |

---

## 9. Keys that moved, and what is gone

| Key | Stock meaning | Now |
|---|---|---|
| `i` | Insert before | Right ✕ → insert is `u` |
| `I` | Insert at line start | Next buffer ✕ → insert at line start is `U` |
| `j` | Down | End of word ✕ → down is `n` |
| `k` | Up | Next search match ✕ → up is `e` |
| `l` | Right | Undo ✕ → right is `i` |
| `n` | Next search | Down ✕ → next search is `k` |
| `e` | End of word | Up ✕ → end of word is `j` |
| `u` | Undo | Insert ✕ → undo is `l` |
| `U` | Undo line | Insert at line start ✕ |
| `N` | Previous search | Move line down ✕ → previous search is `m` |
| `E` | End of WORD | Move line up ✕ → end of WORD is `J` |
| `H` | Top of screen | Previous buffer ✕ → top is `gg` |
| `L` | Bottom of screen | Redo ✕ → bottom is `G` |
| `J` | Join lines | End of WORD ✕ → join is `<leader>cj` |
| `;` | Repeat find | Mark prefix ✕ |
| `'` | Jump to mark (line) | Jump to mark (exact) ✕ |
| `m` | Set mark | Previous search ✕ → set mark is `;` |
| `s` | Substitute char | Flash jump ✕ |
| `S` | Substitute line | Flash Treesitter ✕ |
| `Ctrl+h` / `Ctrl+n` / `Ctrl+e` | Left / down / scroll down | Window left / down / up ✕ |
| `Ctrl+i` | Jumplist forward / Tab | Window right ✕ |
| `M` | Middle of screen | Unchanged (`;` freed it) |
| `Y` | Yank to end of line | Unchanged (`y$`, not `yy`) |
| `K` | Keyword program | Hover documentation (+ LazyVim) |

Other things you might look for:

- **`jk` does not leave Insert mode.** Use `zm`, or `Esc`.
- **Forward `;` repeat of `f`/`t` is gone.** `f`/`t` still work, and `,`
  still repeats them backward.
- **Linewise mark jump is gone.** `'a` (and `` `a ``) go to the exact spot.
  Use `;a` to set the mark.
- **`s` and `S` are not substitute.** Use `r` for one character, `cl` to
  change one character, `cc` to change the line.

---

## 10. Translating QWERTY tutorials

| Tutorial says | You press | Action |
|---|---|---|
| `h j k l` | `h n e i` | Left down up right |
| `i` / `I` | `u` / `U` | Insert / insert at line start |
| `u` / `Ctrl+r` | `l` / `L` | Undo / redo |
| `e` / `E` | `j` / `J` | End of word / WORD |
| `J` | `<leader>cj` | Join lines |
| `n` / `N` | `k` / `m` | Next / previous search match |
| `s` / `S` | `r`, `cl`, `cc` | Substitute (Flash owns `s`/`S`) |
| `m{a-z}` / `'a` | `;a` / `'a` | Set mark / jump to the exact spot |
| `H` / `L` (screen) | `gg` / `G` | Top / bottom (H/L are buffers/redo) |
| `H` / `L` (LazyVim buffers) | `H` / `I` | Previous / next buffer |
| `ciw diw yi(` | `cuw duw yu(` | Inner text objects (`i` → `u`) |
| `jk` (leaving insert) | `zm` | Back to Normal mode |

Unchanged examples: `w b W B o O a A d y p c x r v V gg G f t , / * % . 0 ^ $`
and the `g` commands (`gg`, `gJ`, `gd`, `gr`, `gu`, `gU`, `g~`, `gq`, `gcc`,
`ge`, `gE`).

---

## 11. Leader layer (Space)

```
Space (leader)
├── <Space>   find file by name
├── /         search text in the project
├── ,         switch buffer
├── ?         buffer-local keymaps
├── e         file explorer
├── -         split below
├── |         split right
├── b b       last buffer
├── b d       close buffer
├── c a       code action / fix
├── c f       format file
├── c j       join lines            *
├── c r       rename symbol
├── f r       recent files
├── h h       Colemak cheat sheet   *
├── l         plugin manager (Lazy)
├── q q       quit everything
├── s k       search all keymaps
├── u C       colorscheme picker
├── w d       close window
└── x x       problems panel (Trouble)
```

`*` = custom. Everything else is LazyVim.

---

## 12. Cheat sheet in the editor

`<leader>hh` opens the 9-page popup. It is generated from
`~/.config/nvim/lua/config/cheatsheet.lua`, so the pages and this document
describe the same keys.

| Page | Title |
|---|---|
| 1 | Start here |
| 2 | Moving around |
| 3 | Editing |
| 4 | Text objects |
| 5 | Visual & search |
| 6 | Files & windows |
| 7 | Code (LSP) |
| 8 | Tutorial translator |
| 9 | Defaults + your binds |

Inside the popup: `h` / `i` or the left/right arrows change page, `1`–`9` jump
straight to a page, and `q` or `Esc` closes it.

---

## 13. Windows, buffers and tabs at a glance

```
WINDOWS                         BUFFERS
 Ctrl+w s   split below          H        previous buffer   *
 Ctrl+w v   split right          I        next buffer       *
 Ctrl+w h   focus left           <leader>bd  close buffer
 Ctrl+w j   focus down           <leader>bb  last buffer
 Ctrl+w k   focus up             <leader>,   switch buffer
 Ctrl+w l   focus right
 Ctrl+w c   close                TABS
 Ctrl+w o   only this window     gt / gT  next / previous tab
 Ctrl+w =   equalise             :tabnew  new tab
```

Your direct focus keys (`Ctrl+h` / `Ctrl+n` / `Ctrl+e` / `Ctrl+i`) are shortcuts
for `Ctrl+w h/j/k/l`.

> `Ctrl+i` is the same byte as `Tab` in most terminals. If it does nothing, use
> `Ctrl+w l` for the right window. `Ctrl+o` (jumplist back) is unaffected.

---

## 14. The one-minute version

```
MOVE     h n e i        WORD     w b  j J        LINE   0 ^ $  f t ,
FILE     gg G  42G      SCROLL   C-d C-u  C-f C-b  zz zt zb
INSERT   u U  a A  o O  LEAVE    zm  or Esc
UNDO     l  L           REPEAT   .
COPY     yy  p  P       DELETE   dd  x  D  dw
CHANGE   cc  C  cw  r   VISUAL   v  V  C-v
SEARCH   /  ?  k m  * #  REPLACE  :s  :%s
MARKS    ;a  'a         MACRO    q a  @a  @@
WINDOWS  C-h C-n C-e C-i        BUFFERS  H I
LINES    S-n S-e  (insert: A-n A-e)
LEADER   Space  then wait       CHEAT    Space h h
```
