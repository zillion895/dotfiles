# Helix cheatsheet — Colemak (h n e i)

Everything here matches `~/.config/helix/config.toml`.
`Space h h` opens this file in a vertical split. `Space h r` reloads the config.

## Movement
h / n / e / i     left / down / up / right (visual lines)
j / J             end of word / end of WORD
w / W             next word / WORD start
b / B             previous word / WORD start
f<c> / t<c>       find / till char (F / T = backwards)
k / K             next / previous search match
gg / ge           file start / file end
gh / gl           line start / line end
gs                first non-blank
C-u / C-d         half page up / down
%                 select whole file
mm                jump to matching bracket
C-o / C-i         jumplist back / forward
C-s               save position to jumplist (marks replacement)

## Editing (select first, then act)
u / U             insert / insert at line start
a / A             append / append at line end
o / O             open line below / above
l / L             undo / redo
d / c / y         delete / change / yank
p / P             paste after / before
>  <  =           indent / dedent / format selection (LSP)
~                 toggle case
A-j / A-k         join lines / keep selections
.                 repeat last insert
Esc               leave insert mode

## Selections
x                 select line (repeat to extend)
v                 select mode (movement extends)
s                 select regex matches within selection
S                 split selection on regex
C                 add cursor on line below
,                 keep only primary selection
A-,               remove primary selection
A-k               keep selections matching regex
mi<obj> / ma<obj> select inside / around (w, (, ", f, c ...)

## Search & files
/  ?              search forward / backward
*                 use selection as search
Space f           file picker
Space e           file explorer
Space b           buffer picker
Space j           jumplist picker
Space g           changed files (git)
Space /           global search
Space s / S       symbols in file / workspace

## LSP
gd / gD           definition / declaration
gr / gi / gy      references / implementation / type definition
Space k           hover docs
Space r           rename symbol
Space a           code action
Space d / D       diagnostics / workspace diagnostics
]d / [d           next / previous diagnostic
=                 format selection
Space l ...       aliases: la action, lr rename, lf format, lh hover,
                  ld definition, lR references, ln / lp diagnostics

## Windows & buffers
C-w h/n/e/i       focus left / down / up / right
Space w h/n/e/i   same
C-w v / C-w s     vertical / horizontal split
C-w q / C-w o     close window / only this window
H / I             previous / next buffer
gn / gp           next / previous buffer
:q  :w  :wq  :bc  quit / write / both / close buffer
Space q ...       quit menu: q quit, a quit-all, w write, b close buffer

## Help
Space h h         this cheatsheet (vertical split)
Space h c         edit config.toml
Space h l         edit languages.toml
Space h r         reload config
Space h t         :tutor (built-in tutorial; QWERTY, translate)

## Not in Helix (nvim-only)
;  /  '           marks — use C-s then Space j (jumplist) instead
S-n / S-e         move line down / up — no Helix equivalent
zm                leave insert — Helix keymaps are single keys; use Esc
