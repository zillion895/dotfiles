# Yazi

Config root: `~/.config/yazi/`

| File | Purpose |
|---|---|
| `yazi.toml` | Openers and MIME rules |
| `keymap.toml` | Colemak keymap and Space leader |
| `theme.toml` | Points at the Noctalia-generated flavor |
| `flavors/noctalia.yazi/flavor.toml` | Generated palette (Noctalia `Everforest`) |
| `theme.toml.bak.*` | Previous hand-written palette |

`theme.toml` deliberately contains **no explicit colours**; Noctalia regenerates
the flavor when the palette changes, and explicit overrides would win over it.
Both `dark` and `light` use the `noctalia` flavor.

## Openers

`o` runs the first matching opener; `O` (Shift+O) or Shift+Enter opens the
"open with" picker with every entry. Every editor opener is `block = true`; GUI
apps are `orphan = true`.

`edit` list, in order:

1. `nvim %s` — Neovim
2. `micro %s` — Micro
3. `vim %s` — Vim
4. `helix %s` — Helix
5. `zeditor %s` — Zed
6. `libreoffice --writer %s` — LibreOffice Writer

`default-app`: `xdg-open %s1`.

Rules are prepended so they beat Yazi's defaults:

| MIME | Behaviour |
|---|---|
| `folder/*` | Open / reveal (stay in Yazi) |
| `text/*` | Editor list, then system default, then reveal |
| JSON, JS/TS, TOML, YAML, XML, shell, PowerShell, desktop, PHP, Ruby, Perl, SQL, notebooks, empty files | Editor list, system default, reveal |
| `inode/{empty,x-empty}` | Editor list, system default, reveal |

## Keymap

Space is the leader, matching Neovim. `h` stays "left/parent"; `n/e/i` replace
`j/k/l`.

### Manager (`[mgr]`)

| Key | Action |
|---|---|
| `Space f n` | New file |
| `Space f N` | New folder |
| `Ctrl+Space` | Toggle selection and move down |
| `n` / `e` | Next / previous entry |
| `i` | Enter directory |
| `L` | Back to previous directory |
| `Ctrl+l` | Forward to next directory |
| `N` / `E` | Seek down / up in the preview |
| `Ctrl+n` / `Ctrl+p` | Next / previous find result |
| `l` | Enter directory (default, unchanged) |

### Other modes

| Mode | Keys |
|---|---|
| Input | `l` undo; `Ctrl+g` back to normal (insert mode stays insert) |
| Tasks | `n` / `e` next / previous task |
| Spot | `n` / `e` next / previous line; `i` next file |
| Pick | `n` / `e` next / previous option |
| Confirm | `n` / `e` next / previous line |
| Completion | `Alt+n` / `Alt+e` next / previous item |
| Help | `n` / `e` next / previous line |

Yazi's own `?` help and arrow keys remain available.

## Launch

```sh
yazi                 # standalone
foot yazi            # Hyprland SUPER + F
```

The Zellij `files` tab starts Yazi at 40 % width with a shell on the right
(see [`terminal-and-multiplexer.md`](terminal-and-multiplexer.md)).
