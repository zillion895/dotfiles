-- ~/.config/nvim/lua/config/keymaps.lua
-- Colemak keymaps for LazyVim (h n e i = left down up right)
-- LazyVim loads this after its own defaults, so these override them.
--
-- ===========================================================================
-- HOW TO WRITE A KEYMAP  (read this before editing)
-- ===========================================================================
--
-- The one function you need:
--
--   vim.keymap.set(mode, "<key>", "replacement", { options })
--
--   mode   "n" Normal, "i" Insert, "v" Visual, "x" Visual-block/select,
--          "o" Operator-pending, "t" Terminal, "c" Command-line.
--          Pass a table to map several at once: { "n", "x" }
--   <key>  The key you press. "<leader>" is Space.
--          "<C-x>" Ctrl+x   "<A-x>" Alt+x   "<S-x>" Shift+x
--          "<CR>" Enter     "<Esc>" Esc    "<Tab>" Tab  "<space>" Space
--   rhs    A key sequence to run ("dd", "<cmd>w<cr>") OR a Lua function.
--   opts   { desc = "what it does", silent = true, remap = false,
--            expr = false, buffer = bufnr, nowait = true }
--
-- Examples:
--   -- Normal mode: <leader>w saves the file
--   vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
--
--   -- Insert mode: type zm fast to leave insert mode
--   vim.keymap.set("i", "zm", "<Esc>", { desc = "Leave insert mode" })
--
--   -- Run a Lua function
--   vim.keymap.set("n", "<leader>p", function()
--     print("hello")
--   end, { desc = "Say hello" })
--
--   -- Map two modes at once
--   vim.keymap.set({ "n", "v" }, "<leader>d", '"_d', { desc = "Delete without yanking" })
--
-- Notes:
--   * Always set `desc`. which-key and <leader>sk use it to describe keys.
--   * `remap = true` lets the right-hand side trigger other mappings too.
--     Leave it off (the default) unless you specifically need chaining.
--   * `expr = true` means the right-hand side is evaluated as an expression
--     that returns the keys to run (see the "Down"/"Up" maps below).
--   * `buffer = bufnr` makes the map local to one buffer (see cheatsheet.lua).
--   * In a terminal <S-x> is the same key as capital X. Neovim stores it
--     as "X". That is fine in Normal/Visual mode, but avoid <S-x> in Insert
--     mode: it would stop you typing capital letters.
--   * To override a plugin's mapping, define it here: this file loads on
--     VeryLazy, after the plugins have set theirs. You can also use the
--     plugin spec's `keys` table.
--
-- Handy commands:
--   :map                 list all mappings        :nmap / :imap / :vmap
--   :verbose nmap <key>  show where a map was defined
--   :help vim.keymap.set built-in documentation
--   <leader>sk           search every mapping by its description
--
-- This file is the place for your own remaps. The Colemak cheat-sheet popup
-- lives in a separate file: lua/config/cheatsheet.lua (also <leader>hh).
-- ===========================================================================

local map = vim.keymap.set
-- custom user binds
map("i", "<S-CR>", "<Right>", { noremap = true, silent = true })
-- ── Movement: h n e i = ← ↓ ↑ → ───────────────────────────────────────────
-- h is already "left" natively, so it needs no mapping.
map({ "n", "x" }, "n", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true, desc = "Down" })
map({ "n", "x" }, "e", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true, desc = "Up" })
map("o", "n", "j", { desc = "Down" })
map("o", "e", "k", { desc = "Up" })
map({ "n", "x", "o" }, "i", "l", { desc = "Right" })

-- ── Displaced keys ─────────────────────────────────────────────────────────
-- j → end of word (was e). J → end of WORD (was E), so the capital form
-- follows its lowercase motion. Join lines moved to <leader>cj below.
map({ "n", "x", "o" }, "j", "e", { desc = "End of word" })
map({ "n", "x", "o" }, "J", "E", { desc = "End of WORD" })
map({ "n", "x" }, "<leader>cj", "J", { desc = "Join lines" })

-- k / m → next / previous search result (n / N were taken by movement).
-- v:searchforward is 1 after "/" and 0 after "?", so the expression picks
-- the right direction, then 'zv' opens any folds around the match.
map({ "n", "x", "o" }, "k", "'Nn'[v:searchforward].'zv'", { expr = true, desc = "Next search result" })
map({ "n", "x", "o" }, "m", "'nN'[v:searchforward].'zv'", { expr = true, desc = "Prev search result" })

-- ── Marks: ; sets a mark, ' jumps to the exact spot ───────────────────────
-- ; used to repeat f/t jumps, which we don't use, so it becomes the mark
-- prefix:   ;a  set mark a       'a  jump to the exact position
-- ' is remapped to ` (Vim's exact jump) because ` is awkward to type.
-- Normal mode only, so quote text objects (vi', ci', da") keep working.
map({ "n", "x" }, ";", "m", { desc = "Set mark" })
map("n", "'", "`", { desc = "Jump to mark (exact)" })

-- u → insert (was i), U → insert at line start (was I)
map("n", "u", "i", { desc = "Insert" })
map("n", "U", "I", { desc = "Insert at line start" })
-- ...and in visual/operator-pending, u is the "inner" text object prefix (duw, vup, ci")
map({ "x", "o" }, "u", "i", { desc = "Inner text object" })

-- l → undo (was u), L → redo
map("n", "l", "u", { desc = "Undo" })
map("n", "L", "<C-r>", { desc = "Redo" })

-- o / O (open line below / above) and K (hover) are stock Vim.
-- E is now "move line up" (see below); J still does end of WORD.
-- Join lines is <leader>cj.

-- H / I → prev/next buffer (LazyVim's <S-h>/<S-l>)
map("n", "H", "<cmd>bprevious<cr>", { desc = "Prev buffer" })
map("n", "I", "<cmd>bnext<cr>", { desc = "Next buffer" })

-- ── Window navigation: <C-h/n/e/i> ─────────────────────────────────────────
-- NOTE: <C-i> is the same as <Tab> in most terminals (jumplist forward).
-- Remove it if you rely on that. <C-o> (jumplist back) is back to normal.
map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map("n", "<C-n>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map("n", "<C-e>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
map("n", "<C-i>", "<C-w>l", { desc = "Go to Right Window", remap = true })

-- ── Move lines: <S-n> / <S-e> (Zed-style) ──────────────────────────────────
-- In a terminal <S-n>/<S-e> arrive as N/E, so these override stock N/E in
-- Normal and Visual mode. (J still does end-of-WORD, so nothing is lost.)
map("n", "<S-n>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
map("n", "<S-e>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
-- Insert mode can't use <S-n>/<S-e>: those are just capital N/E and would
-- stop you typing them. Keep the Alt variants for moving lines in Insert.
map("i", "<A-n>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
map("i", "<A-e>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
map("v", "<S-n>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
map("v", "<S-e>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })

-- ── Leave insert mode by typing "zm" quickly (Backspace stays Backspace) ────
-- Type z then m fast (within LazyVim's 300ms timeout) to get back to Normal
-- mode. Change "zm" to any pair you almost never type in a row.
map("i", "zm", "<Esc>", { desc = "Back to normal mode" })

-- ── Cheat sheet / hints ────────────────────────────────────────────────────
-- The whole popup implementation lives in its own file, so this file stays
-- focused on remaps. <leader>hh is defined there (see cheatsheet.lua).
require("config.cheatsheet")
