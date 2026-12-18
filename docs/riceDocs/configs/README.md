# Configs

All configuration is live in `~/.config`; there is no stow/chezmoi/symlink
management layer. Editing a file edits the running setup (after the relevant
reload/restart).

| Document | Config paths covered |
|---|---|
| [`shell.md`](shell.md) | `~/.config/fish/`, `~/.bashrc`, `~/.bash_profile`, `~/.tmux.conf` |
| [`terminal-and-multiplexer.md`](terminal-and-multiplexer.md) | `~/.config/foot/`, `~/.config/zellij/`, `~/.local/bin/tty-*` |
| [`hyprland.md`](hyprland.md) | `~/.config/hypr/` |
| [`noctalia-rofi.md`](noctalia-rofi.md) | `~/.config/noctalia/`, `~/.config/rofi/` |
| [`git-and-ssh.md`](git-and-ssh.md) | `~/.gitconfig`, `~/.ssh/` |
| [`editors-and-tools.md`](editors-and-tools.md) | Helix, Zed, micro, btop, fastfetch, cava, lazygit |
| [`yazi.md`](yazi.md) | `~/.config/yazi/` |
| [`other-apps.md`](other-apps.md) | MIME defaults, aerc, media apps, misc |
| [`research-notes/`](research-notes/README.md) | Space for config research |

OpenCode has its own folder: [`../opencode/`](../opencode/README.md).
Neovim has its own folder: [`../vimShortcutDocumentation/`](../vimShortcutDocumentation/README.md).

## Environment variables

| Source | Variables |
|---|---|
| `~/.config/environment.d/10-editor.conf` | `EDITOR=nvim`, `VISUAL=nvim`, `SUDO_EDITOR=nvim` |
| `~/.bashrc` | Same editor variables, exported for interactive bash |
| `~/.config/fish/config.fish` | `SSH_AUTH_SOCK=$XDG_RUNTIME_DIR/ssh-agent.socket` |
| Hyprland `lookfeel.lua` | `QT_QPA_PLATFORMTHEME=qt5ct`, `XCURSOR_SIZE=24`, `HYPRCURSOR_SIZE=24`, `EDITOR`/`VISUAL=nvim` |
| `~/.local/state` / XDG | Used by OpenCode, Noctalia, Zellij, and the friction gate |
