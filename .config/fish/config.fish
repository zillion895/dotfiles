if test -z "$SSH_AUTH_SOCK"
    set -gx SSH_AUTH_SOCK "$XDG_RUNTIME_DIR/ssh-agent.socket"
end
if status is-interactive
    # Commands to run in interactive sessions can go here
    # Prompt: Ryuuko powerline bar (defined in ~/.config/fish/functions/fish_prompt.fish)

    # Vi keybindings, remapped to the Colemak layout so the shell matches
    # ~/.config/nvim/lua/config/keymaps.lua (see docs/riceDocs/configs/shell.md)
    # The function is defined before fish_key_bindings is set and then called
    # explicitly: on fish 4.x naming the bindings does not run it, and the
    # reader's own lookup only happens once it starts. Calling it twice is
    # harmless because every bind above is idempotent.

    # fish_user_key_bindings: runs after the stock vi bindings load
    function fish_user_key_bindings
        # Movement: h n e i = left down up right (h is already left)
        for mode in default visual
            bind -M $mode n down-or-search
            bind -M $mode e up-or-search
            bind -M $mode i forward-char
        end

        # Displaced keys
        bind -M default j forward-word-end # was e
        bind -M default k history-search-forward # was n (N stays "prev history")
        bind -M default m history-search-backward # nvim's m = prev search result

        # u / U = insert / insert at line start (was i / I)
        bind -M default -m insert u repaint-mode
        bind -M default -m insert U beginning-of-line repaint-mode

        # l / L = undo / redo (was u)
        bind -M default l undo
        bind -M default L redo

        # zm leaves insert mode, same key pair as Neovim
        bind -M insert zm 'set fish_bind_mode default; commandline -f backward-char repaint-mode'
    end

    set -g fish_key_bindings fish_vi_key_bindings
    fish_user_key_bindings
end
function fish_greeting
    fastfetch --config examples/28.jsonc
end
