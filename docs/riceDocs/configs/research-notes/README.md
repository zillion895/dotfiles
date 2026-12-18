# Config research notes

Reserved for configuration experiments. Prefer one dated file per experiment,
e.g. `2026-11-10-hyprland-lua.md`.

## Questions to investigate

- Hyprland Lua config API: document every `hl.*` helper used here (`hl.config`,
  `hl.bind`, `hl.window_rule`, `hl.monitor`, `hl.curve`, `hl.animation`,
  `hl.env`, `hl.gesture`, `hl.device`, `hl.workspace_rule`).
- The Neovim `jk` vs `zm` question is resolved: `zm` is the mapping and the
  comments, cheat-sheet pages, and docs now agree.
- Helix cheatsheet (`~/.config/helix/cheatsheet.md`) and `config.toml` now
  agree: both use `h/n/e/i` for movement and `u/U` for insert.
- Fastfetch greeting loads `examples/28.jsonc` instead of the custom config.
  Decide whether to remove `--config`.
- Rofi theme is not bound anywhere; add a Hyprland bind or keep Noctalia only.
- Zellij `Alt` layer deliberately avoids keys Hyprland claims. Document any new
  conflicts when adding binds.
- Noctalia config precedence is resolved: `noctalia config export` merges every
  `~/.config/noctalia/*.toml` and then applies
  `~/.local/state/noctalia/settings.toml` overrides. The state file is
  authoritative for values touched by the settings UI; regenerate the
  `noctalia-full-config.toml` export after changing live state.

## Useful commands

```sh
hyprctl reload
hyprctl configerrors
zellij setup --check
fish -n ~/.config/fish/config.fish
stylua --check ~/.config/nvim
```

## Reference paths

- `~/.config/hypr/`
- `~/.config/noctalia/`
- `~/.config/zellij/`
- `~/.config/yazi/`
- `~/.config/fish/`
- `~/.config/helix/`
- `~/.config/zed/`
- `~/.config/rofi/`
- `~/.config/mimeapps.list`
