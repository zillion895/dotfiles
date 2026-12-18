-- ~/.config/nvim/lua/config/cheatsheet.lua
-- The Colemak cheat sheet / hints popup, opened with <leader>hh.
-- Loaded from lua/config/keymaps.lua with require("config.cheatsheet").
--
-- Inside the popup:  h / i = previous / next page,  1-9 = jump to a page,
--                    q or <Esc> = close.

local cheat_pages = {
  {
    title = "1 · Start here",
    text = [==[
THE BIG IDEA
 Vim has modes. Most of the time you sit in Normal mode, where
 keys are commands (move, delete, copy), not typed letters.
 Insert mode is where you actually type text.

MODES
 Normal    the default. Move around, edit, run commands
 Insert    type text        enter: u          leave: zm or <Esc>
 Visual    select text      enter: v (chars)  V (lines)
 Command   run :commands    enter: :

 Lost or confused? Press <Esc> (or type zm while in Insert mode):
 that puts you back in Normal mode.

SAVE & QUIT
 :w  save        :q  quit        :wq  save and quit
 :q!  quit and discard changes
 <C-s>  save (LazyVim)        <leader>qq  quit everything

UNDO
 l  undo            L  redo

THE LEADER KEY
 <leader> is Space. Press it and wait a moment: a menu
 (which-key) shows everything you can press next.
 <leader>hh  this cheat sheet     <leader>sk  search all keymaps
]==],
  },
  {
    title = "2 · Moving around",
    text = [==[
THE ARROWS  (Colemak: h n e i instead of h j k l)
            e  ↑
      h  ←         i  →
            n  ↓
 Add a count first: 5n = down 5 lines, 3i = right 3 characters.

BY WORD
 w  start of next word          b  start of previous word
 j  end of word                 J  end of WORD
 (W B E also use space-separated chunks instead)

WITHIN A LINE
 0  start of line      ^  first non-blank      $  end of line
 f{c}  jump to next {c} in line    t{c}  jump to just before it
 ,  repeat that jump backwards    (forward repeat is now the mark prefix)

AROUND THE FILE
 gg  top of file       G  bottom of file      42G  go to line 42
 <C-d>  half page down            <C-u>  half page up
 {  }   previous / next blank-line gap (paragraph)
 %  jump to the matching bracket   ( ) [ ] { }

MARKS  (bookmark a spot, jump straight back)
 ;a  set mark a (a-z)            'a  jump to the exact spot
 ; is one key (it replaced ; repeat-find)     ''  back to last jump

JUMP ANYWHERE  (LazyVim "flash")
 s + one or two letters, then press the label that appears

 Gone: H / L (top / bottom of screen). Those keys do other things.
]==],
  },
  {
    title = "3 · Editing",
    text = [==[
ENTER INSERT MODE
 u  before the cursor        U  at start of line
 a  after the cursor         A  at end of line
 o  new line below           O  new line above

DELETE / COPY / PASTE
 x   delete char        dd  delete line      D  delete to line end
 yy  copy line            p   paste after      P  paste before
 Deleted text is also copied, so dd then p moves a line.

CHANGE  (delete, then start typing)
 cw  change word      cc  change line      C  change to line end
 r{c}  replace one character with {c}

VERB + MOVE
 Verbs: d delete, c change, y copy. Follow one with any move:
 dw  delete a word            d$  delete to end of line
 dj  delete to end of word    d0  delete to start of line
 dn  delete this line and the one below  (n = down)
 Doubling a verb means the whole line:  dd  yy  cc
 Add a count:  3dd  delete 3 lines      2p  paste twice

MORE
 .    repeat the last change  (huge time saver!)
 <leader>cj  join the next line onto this one  (gJ: no space)
 >>   indent     <<  unindent      ~  flip case of a character
 gcc  comment / uncomment the line
 <S-n> / <S-e>  move the line down / up  (insert: <A-n> / <A-e>)
]==],
  },
  {
    title = "4 · Text objects",
    text = [==[
THE PATTERN
 verb + u or a + object
   u = "inner"   (just the contents)
   a = "around"  (contents plus the delimiters)

 Tutorials write "i" for inner. On Colemak it's "u" because
 i is Right:  ciw → cuw      di" → du"      yi( → yu(

OBJECTS
 w  word            s  sentence          p  paragraph
 " ' `  quotes      ( ) or b  parens     { } or B  braces
 [ ]  brackets      < >  angle brackets  t  HTML/XML tag

EXAMPLES
 cuw   change the word under the cursor
 du"   delete everything inside "quotes"
 da"   delete the quotes as well
 yu(   copy what's inside the parentheses
 vup   select the paragraph (then d, y, c, ...)
 cut   change the contents of an HTML tag
 vuB   select inside { }  (handy for function bodies)
]==],
  },
  {
    title = "5 · Visual & search",
    text = [==[
VISUAL MODE  (select first, then act)
 v  select characters       V  select whole lines
 <C-v>  select a rectangle (block)
 Move with h n e i, or use text objects like vup.
 Then act: d delete  y copy  c change  > indent  gc comment
 o  jump to the other end of the selection
 <Esc> cancels

SEARCH
 /text<Enter>   search forward      ?text<Enter>   search backward
 k  next match            m  previous match
 *  search word under cursor      #  same, backwards
 <Esc>  clear the highlighting

FIND & REPLACE
 :%s/old/new/g     replace everywhere in the file
 :s/old/new/g      replace on the current line
 :%s/old/new/gc    confirm each one (y = yes, n = no, a = all)

SEARCH THE WHOLE PROJECT  (LazyVim)
 <leader>/         search text in all files
 <leader><space>   find a file by name
]==],
  },
  {
    title = "6 · Files & windows",
    text = [==[
FIND THINGS  (LazyVim)
 <leader><space>   find file by name    <leader>fr  recent files
 <leader>/         search text          <leader>,   switch buffer
 <leader>e         file explorer on/off

 In pickers and the explorer, use the arrow keys and Enter.
 They keep their own letter keys (not remapped); try ? inside.

VIM VOCABULARY
 buffer = an open file    window = a view of a buffer (a split)

BUFFERS
 H  previous buffer          I  next buffer
 <leader>bd  close this buffer
 <leader>bb  jump back to the last buffer

WINDOWS
 <leader>-   split below         <leader>|   split right
 <C-h/n/e/i>  jump to window ← ↓ ↑ →
 <leader>wd  close this window
 (<C-i> can't be told apart from Tab in most terminals. If it
  does nothing, use <C-w>l instead.)
]==],
  },
  {
    title = "7 · Code (LSP)",
    text = [==[
CODE INTELLIGENCE
 Needs a language server. LazyVim sets up common ones; add more
 with :LazyExtras (languages) or :Mason (servers).

 gd   go to definition          gr   find references
 K    hover documentation       <leader>ca  code actions / fixes
 <leader>cr  rename symbol      <leader>cf  format the file

PROBLEMS
 ]d / [d     next / previous diagnostic (error or warning)
 <leader>cd  show the diagnostic on this line
 <leader>xx  list all problems in a panel

PLUGINS & HEALTH
 <leader>l     plugin manager (same as :Lazy)
 :Mason        install language servers and formatters
 :checkhealth  diagnose problems with your setup

GETTING HELP
 :help {topic}    built-in docs, e.g. :help text-objects
 <leader>sk       search every keymap by name
 <leader>?        keymaps available in this buffer
]==],
  },
  {
    title = "8 · Tutorial translator",
    text = [==[
TRANSLATING TUTORIALS  (they assume QWERTY)
 Tutorial says     You press     What it does
 h j k l           h n e i       left down up right
 i  I              u  U          insert
 u  <C-r>          l  L          undo / redo
 e                 j             end of word
 E                 J             end of WORD
 J                 <leader>cj    join lines
 n                 k             next search match
 N                 m             previous search match
 'a                'a            jump to mark (exact spot)
 ciw diw yi(       cuw duw yu(   inner text objects
 H  L  (LazyVim)   H  I          previous / next buffer

UNCHANGED
 w b K  o O  a A  d y p c x r v V  gg G  f t ,
 / * %  .  0 ^ $  ...

LEAVING INSERT MODE
 In Insert mode, type zm quickly to get back to Normal mode.
 Backspace is just Backspace. Useful insert-mode extras:
 <C-w> delete previous word     <C-u> delete to start of line
]==],
  },
  {
    title = "9 · Defaults + your binds",
    text = [==[
DEFAULTS + YOUR BINDS
 This page is the stock Vim defaults that still work, plus a quick
 recap of your remaps. Full detail is on pages 1-8.

YOUR BINDS AT A GLANCE
 h n e i   left down up right      u / U   insert / at line start
 j / J     end of word / WORD      l / L   undo / redo
 k / m     next / previous match   ;a      set mark a
 'a        jump to mark (exact)    H / I   previous / next buffer
 S-n / S-e move line down / up     C-h/n/e/i  panes left/down/up/right
 zm        leave insert mode       <leader>hh  this cheat sheet

STOCK VIM DEFAULTS  (still live)
COUNTS & REPEAT
 3w   three words       5n  five lines       2dd  two lines
 .    repeat the last change (the best key in Vim)

OPERATORS  (verb + any motion)
 d  delete      c  change      y  yank/copy
 >> <<  indent / unindent          gcc  comment
 gu gU  lowercase / UPPERCASE      g~   swap case
 gq     reflow text to textwidth

REGISTERS
 "a   use register a:  "ayy copy line, "ap paste it
 "0   last yank        "+  system clipboard

MARKS & MACROS
 ;a      set mark a (see page 2)   'a  jump to the exact spot
 q a     record into a     @a  play     @@  repeat last
 q       stop recording

MORE MOTIONS
 w b  W B   word / WORD        f t ,   in-line jumps
 <C-d> <C-u>  half page     <C-f> <C-b>  full page
 zz zt zb  centre / top / bottom     za  fold toggle
 M  middle of screen       %  matching bracket

COMMANDS
 :!cmd   run a shell command       :r file  insert a file
 ZZ   save and quit                ZQ  quit, discard changes
 :earlier / :later  time travel through undo history
]==],
  },
}

local cheat = { win = nil, buf = nil, page = 1, height = 30 }
local cheat_ns = vim.api.nvim_create_namespace("colemak_cheatsheet")

local function cheat_close()
  if cheat.win and vim.api.nvim_win_is_valid(cheat.win) then
    vim.api.nvim_win_close(cheat.win, true)
  end
  cheat.win, cheat.buf = nil, nil
end

local function cheat_render()
  local total = #cheat_pages
  local lines = vim.split(cheat_pages[cheat.page].text, "\n", { plain = true })
  while #lines > 0 and lines[#lines] == "" do
    table.remove(lines)
  end
  while #lines < cheat.height - 2 do
    table.insert(lines, "")
  end
  table.insert(lines, "")
  table.insert(
    lines,
    string.format(" h ◀  page %d/%d  ▶ i   ·   1-%d jump   ·   q close", cheat.page, total, total)
  )

  vim.bo[cheat.buf].modifiable = true
  vim.api.nvim_buf_set_lines(cheat.buf, 0, -1, false, lines)
  vim.bo[cheat.buf].modifiable = false

  vim.api.nvim_buf_clear_namespace(cheat.buf, cheat_ns, 0, -1)
  for i, l in ipairs(lines) do
    if l:match("^%S") then -- section headings start in column 0
      vim.api.nvim_buf_set_extmark(cheat.buf, cheat_ns, i - 1, 0, { end_col = #l, hl_group = "Title" })
    end
  end
  local last = #lines
  vim.api.nvim_buf_set_extmark(cheat.buf, cheat_ns, last - 1, 0, { end_col = #lines[last], hl_group = "Comment" })

  vim.api.nvim_win_set_config(cheat.win, {
    title = " " .. cheat_pages[cheat.page].title .. " ",
    title_pos = "center",
  })
  vim.api.nvim_win_set_cursor(cheat.win, { 1, 0 })
end

local function cheat_goto(n)
  cheat.page = ((n - 1) % #cheat_pages) + 1
  cheat_render()
end

local function toggle_cheatsheet()
  if cheat.win and vim.api.nvim_win_is_valid(cheat.win) then
    cheat_close()
    return
  end

  local max_lines = 0
  for _, p in ipairs(cheat_pages) do
    max_lines = math.max(max_lines, #vim.split(p.text, "\n", { plain = true }))
  end
  cheat.height = math.max(5, math.min(max_lines + 2, vim.o.lines - 6))
  local width = math.min(68, vim.o.columns - 4)

  cheat.buf = vim.api.nvim_create_buf(false, true)
  vim.bo[cheat.buf].bufhidden = "wipe"
  cheat.win = vim.api.nvim_open_win(cheat.buf, true, {
    relative = "editor",
    width = width,
    height = cheat.height,
    row = math.max(0, math.floor((vim.o.lines - cheat.height) / 2) - 1),
    col = math.max(0, math.floor((vim.o.columns - width) / 2)),
    style = "minimal",
    border = "rounded",
    title = " Colemak ",
    title_pos = "center",
  })
  vim.wo[cheat.win].wrap = false
  cheat_render()

  local function bmap(key, fn)
    vim.keymap.set("n", key, fn, { buffer = cheat.buf, nowait = true, silent = true })
  end
  bmap("q", cheat_close)
  bmap("<Esc>", cheat_close)
  bmap("i", function()
    cheat_goto(cheat.page + 1)
  end)
  bmap("h", function()
    cheat_goto(cheat.page - 1)
  end)
  bmap("<Right>", function()
    cheat_goto(cheat.page + 1)
  end)
  bmap("<Left>", function()
    cheat_goto(cheat.page - 1)
  end)
  for i = 1, #cheat_pages do
    bmap(tostring(i), function()
      cheat_goto(i)
    end)
  end
end

vim.keymap.set("n", "<leader>hh", toggle_cheatsheet, { desc = "Colemak cheat sheet" })

return { toggle = toggle_cheatsheet }
