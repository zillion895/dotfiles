# Shell: fish, bash, tmux

## Which shell runs when

| Context | Shell |
|---|---|
| Login shell (`getent passwd`) | `/usr/bin/bash` |
| foot / Zellij panes | `fish` (`default_shell "/usr/bin/fish"`) |
| tmux windows | `fish` (`set -g default-shell /usr/bin/fish`) |
| Neovim `:!` / `:terminal` | `fish` (`vim.opt.shell = "/usr/bin/fish"`) |
| Bare Linux TTY | bash, which then `exec`s Zellij (see below) |

So bash is the account's login shell, but fish is the interactive shell for
almost everything you actually type into.

## fish

### `~/.config/fish/config.fish`

- Sets `SSH_AUTH_SOCK` to `$XDG_RUNTIME_DIR/ssh-agent.socket` if unset. This
  matches the `ssh-agent.socket` user unit.
- Defines `fish_greeting` to run `fastfetch --config examples/28.jsonc`.
- Enables vi mode (`set -g fish_key_bindings fish_vi_key_bindings`) and defines
  `fish_user_key_bindings`, which remaps the stock vi bindings to the same
  Colemak layout as Neovim — see [Vi remap](#vi-remap-colemak) below. The
  function is defined before `fish_key_bindings` is set and is then called
  explicitly: on fish 4.x naming the bindings does not run it, so without the
  explicit call the remap is lost.
- No aliases or abbreviations are defined here.

#### Vi remap (Colemak)

Shell muscle memory follows `~/.config/nvim/lua/config/keymaps.lua`
([reference](../vimShortcutDocumentation/keymapsReference.md)).

| Key (normal mode) | Action | Neovim equivalent |
|---|---|---|
| `h` `n` `e` `i` | left / down / up / right char | same |
| `j` | end of word | `j` → `e` |
| `k` / `m` | next / previous history search | `k` / `m` → next / prev search result |
| `u` / `U` | insert / insert at line start | `u` / `U` → `i` / `I` |
| `l` / `L` | undo / redo | `l` / `L` → `u` / `<C-r>` |
| `zm` (typed in insert mode) | leave insert mode | `<Esc>` alias |

`N` keeps its stock "previous history search" behaviour. Arrows, `Esc` and the
other stock vi bindings are untouched. Neovim-only binds with no shell analogue
(`;`/`'` marks, text objects, `H`/`I` buffer switching, `<S-n>`/`<S-e>` line
moving) are deliberately not ported.

The `N`/`I`/`R`/`V` badge in the prompt comes from `fish_prompt`, and
`functions/fish_mode_prompt.fish` is empty so fish does not print its own mode
indicator.

### `~/.config/fish/functions/fish_prompt.fish`

A custom powerline prompt called **Ryuuko**. Line 1 is a continuous bar built
from Nerd Font Powerline glyphs; line 2 is the exit status and a `▶` arrow.

Segments, left to right:

| Segment | Meaning | Colour |
|---|---|---|
| `user@host` | Current user and hostname | orange (`b18a73`), red for root |
| path | `prompt_pwd --full-length-dirs=2` | slate (`465660`) |
| `N`/`I`/`R`/`V` | Vi mode (vi bindings are enabled) | red/green/yellow/blue |
| venv | `$VIRTUAL_ENV` or non-base Conda env | blue (`6a8e95`) |
| git | branch + dirty count + ahead/behind | green clean, yellow dirty, red conflict |
| battery | Charge percentage on battery | orange |
| exit status | Non-zero status as a red capsule | red (`865f5b`) |

Git info comes from one `git status --porcelain=v2 --branch` call. The prompt is
purely display; it does not require a plugin framework.

> Note: the battery segment is guarded by `type -q acpi`, but `acpi` is **not
> installed**, so the battery segment never appears. Either install `acpi` or
> switch the prompt to read `/sys/class/power_supply`.

### `~/.config/fish/functions/gate.fish`

```fish
function gate --description 'Show or toggle the opencode friction gate'
    ~/.local/bin/opencode-friction $argv
end
```

`~/.local/bin` is **not** on the fish `PATH` (only `~/.cargo/bin` is added via
`fish_user_paths`), which is why the wrapper calls the script by absolute path.
Full OpenCode details: [`../opencode/changes.md`](../opencode/changes.md).

### Other fish files

| File | Purpose |
|---|---|
| `functions/fish_greeting.fish` | Duplicate greeting definition (same fastfetch call) |
| `functions/fish_mode_prompt.fish` | Empty; hides fish's default mode prompt |
| `functions/fish_prompt.fish.nim.bak` | Backup of an earlier prompt |
| `config.fish.bak` | Backup |

## bash

### `~/.bashrc`

- Sets `EDITOR`, `VISUAL`, `SUDO_EDITOR` to `nvim`.
- Colour aliases: `ls`, `grep`.
- `alias zed='zeditor'`.
- A custom two-tone/gradient prompt (`__gradient_prompt`, `__set_ps1`) with a
  sunset palette (orange → lavender).
- When `$TERM` is `linux` (bare TTY), it writes a 16-colour palette with OSC
  escape codes and clears the screen. The palette matches the Ryuuko theme.
- `PROMPT_COMMAND=__set_ps1` rebuilds the prompt each command.

### `~/.bash_profile`

- Sources `~/.bashrc`.
- On a bare console login (`TERM=kmscon` or `/dev/tty*`), and not already inside
  Zellij, it runs `exec zellij attach --create main`.
- This is how tty2 (kmscon) gives a usable terminal without a graphical session.

## tmux

`~/.tmux.conf` is intentionally tiny:

```tmux
set -g default-shell /usr/bin/fish
setw synchronize-panes off
set -g status-style "bg=#5d7079,fg=#ececec"
```

The status bar uses the Ryuuko blue-grey (`#5d7079`) with light text
(`#ececec`). Zellij is the daily multiplexer; tmux is kept as a fallback and for
tools that expect it.

## PATH

```
~/.cargo/bin /usr/local/sbin /usr/local/bin /usr/bin
/var/lib/flatpak/exports/bin /usr/bin/site_perl
/usr/bin/vendor_perl /usr/bin/core_perl
```

Notable consequences:

- Rust tools in `~/.cargo/bin` are available.
- Flatpak apps are exported on `PATH`.
- `~/.local/bin` requires an explicit path (the `gate` function does this).
- `acpi` and `brightnessctl` are referenced by configs but are **not** installed.

## Reload

```fish
source ~/.config/fish/config.fish
exec fish          # cleanest way to reload functions/prompt
```

```sh
source ~/.bashrc
tmux source-file ~/.tmux.conf
```
