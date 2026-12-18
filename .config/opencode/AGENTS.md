# User preferences

## Rice documentation

This user calls their editor/desktop setup their "rice".

- Whenever you change a rice config file (Neovim, Zed, terminal, etc.), check
  whether its documentation needs updating and update it in the same change.
- Keep documentation in sync with the actual config. Never document a
  keybinding or behavior that is no longer present.
- if the documentation does not fully line up with the current config
use the config file as the truth and update config this will happen
if i edited the file myself

## Neovim <-> Zed keybinding parity and vim app parity

- Whenever the user asks to edit, add, or remove a Neovim keybinding, first ask
  how they want to keep parity with Zed, unless they already specified the Zed
  behavior in that request.
- check if it keeps parity between any vim-like app eg yazi ect 
if there needs to be an update to any of those programs ask on how to 
keeep parity
- When a keybinding change affects both editors, update Neovim and Zed together.
- If the same key has a conflicting meaning, or one editor cannot represent the
  binding, stop and ask the user how to resolve the conflict. Do not guess.

## Documentation to update with any config change

- documentation directory: `~/docs/riceDocs`
- Neovim cheat sheet: `~/.config/nvim/lua/config/cheatsheet.lua`
- vim-keybinds guide(update both):
    - `~/docs/riceDocs/vimShortcutDocumentation/keymapVisual.md`
    - `~/docs/riceDocs/vimShortcutDocumentation/keymapsReference.md`
- Neovim cheatsheet: `~/.config/nvim/lua/config/cheatsheet.lua`
- Zed cheatsheet/config: `~/.config/zed/keymap.json`
- Any README or other rice docs that list keybindings
