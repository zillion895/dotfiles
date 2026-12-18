function fish_prompt
    # ── Ryuuko powerline prompt ───────────────────────────────────────────
    #
    #     zillion895@host  ~/dev/proj  main ●2  (venv)  
    #   ▶
    #
    # Segments are drawn as one continuous bar: a half-circle cap on the
    # left, solid triangles between segments, half-circle cap on the right.
    # All glyphs are from JetBrainsMono Nerd Font (Powerline range U+E0B0).
    #
    # To swap the shape:
    #   triangle separators + rounded caps  -> what's here
    #   all-sharp                           -> use \ue0b2 / \ue0b0 for caps
    #   thin separators                     -> \ue0b1 instead of \ue0b0
    # ──────────────────────────────────────────────────────────────────────

    set -l last_status $status

    # ── Palette (Ryuuko) ──────────────────────────────────────────────────
    set -l c_dark 202a2f # text on light segments
    set -l c_fg ececec # text on dark segments
    set -l c_accent 5d7079 # user@host
    set -l c_slate 465660 # working directory
    set -l c_blue 6a8e95 # virtualenv
    set -l c_green 66907d # git: clean
    set -l c_yellow b1a990 # git: dirty
    set -l c_red 865f5b # git: conflicts / failed command
    set -l c_orange b18a73 # battery

    # ── Glyphs ────────────────────────────────────────────────────────────
    # (the caps are inlined in the helpers below; fish escapes only work
    #  unquoted, so keep these as bare \uXXXX tokens)
    set -l g_sep \ue0b0 # solid right triangle
    set -l g_cap_l \ue0b6 # left half circle
    set -l g_arrow \u25b6 # prompt triangle (swap for \u276f or \ue0b0)

    # ── Drawing helpers ───────────────────────────────────────────────────
    # __rice_add paints one segment, auto-inserting the separator (or the
    # left cap on the first call). __rice_end closes the bar.
    set -g __rice_prev ''

    function __rice_add --argument-names bg fg text
        if test -n "$__rice_prev"
            set_color -b $bg $__rice_prev
            printf '%s' \ue0b0
        else
            set_color -b normal $bg
            printf '%s' \ue0b6
        end
        set_color -b $bg $fg
        printf ' %s ' $text
        set -g __rice_prev $bg
    end

    function __rice_end
        test -n "$__rice_prev"; or return
        set_color -b normal $__rice_prev
        printf '%s' \ue0b4
        set_color normal
    end

    # Compact git info in a single git call.
    # Prints two lines: state (clean|dirty|conflict) then the label.
    function __rice_git
        set -l out (command git status --porcelain=v2 --branch --ignore-submodules=dirty 2>/dev/null)
        or return

        set -l head (string match -r '^# branch\.head (.*)$' -- $out)[2]
        if test -z "$head"; or test "$head" = '(detached)'
            set head (string sub -l 7 -- (string match -r '^# branch\.oid (.*)$' -- $out)[2])
        end
        test -n "$head"; or return

        set -l dirty (count (string match -rv '^#' -- $out))
        set -l state clean
        test $dirty -gt 0; and set state dirty
        string match -qr '^u ' -- $out; and set state conflict

        set -l text \ue0a0" $head"
        test $dirty -gt 0; and set text "$text ●$dirty"

        set -l ab (string match -r '^# branch\.ab \+([0-9]+) -([0-9]+)$' -- $out)
        if set -q ab[2]
            test $ab[2] -gt 0; and set text "$text ↑$ab[2]"
            test $ab[3] -gt 0; and set text "$text ↓$ab[3]"
        end

        printf '%s\n%s\n' $state $text
    end

    # ── Collect the pieces ────────────────────────────────────────────────
    set -l path (prompt_pwd --full-length-dirs=2)

    set -l venv
    set -q VIRTUAL_ENV; and set venv (path basename $VIRTUAL_ENV)
    set -q CONDA_DEFAULT_ENV; and test "$CONDA_DEFAULT_ENV" != base
    and set venv $CONDA_DEFAULT_ENV

    set -l mode_txt
    set -l mode_bg $c_accent
    if test "$fish_key_bindings" = fish_vi_key_bindings
        or test "$fish_key_bindings" = fish_hybrid_key_bindings
        switch $fish_bind_mode
            case default
                set mode_txt N
                set mode_bg $c_red
            case insert
                set mode_txt I
                set mode_bg $c_green
            case replace replace_one
                set mode_txt R
                set mode_bg $c_yellow
            case visual
                set mode_txt V
                set mode_bg $c_blue
            case '*'
                set mode_txt N
        end
    end

    set -l bat
    if type -q acpi; and acpi -a 2>/dev/null | string match -qr off
        set bat (acpi -b 2>/dev/null | string replace -rf '.*?(\d+%).*' '$1')
    end

    # ── Line 1: the bar ───────────────────────────────────────────────────
    set -l user_bg $c_orange
    test $EUID -eq 0; and set user_bg $c_red

    __rice_add $user_bg $c_dark "$USER@"(prompt_hostname)
    __rice_add $c_slate $c_fg $path
    test -n "$mode_txt"; and __rice_add $mode_bg $c_dark $mode_txt
    test -n "$venv"; and __rice_add $c_blue $c_dark $venv

    set -l g (__rice_git)
    if set -q g[1]
        set -l gbg $c_green
        switch $g[1]
            case dirty
                set gbg $c_yellow
            case conflict
                set gbg $c_red
        end
        __rice_add $gbg $c_dark $g[2]
    end

    test -n "$bat"; and __rice_add $c_orange $c_dark $bat

    __rice_end
    echo

    # ── Background jobs ───────────────────────────────────────────────────
    for job in (jobs)
        set_color $c_accent
        printf '  %s\n' $job
    end

    # ── Line 2: exit status + prompt arrow ────────────────────────────────
    set -l arrow $c_green
    test $last_status -ne 0; and set arrow $c_red

    if test $last_status -ne 0
        set_color -b normal $c_red
        printf '%s' $g_cap_l
        set_color -b $c_red $c_dark
        printf ' %s ' $last_status
        set_color -b normal $c_red
        printf '%s' $g_sep
    end

    set_color --bold -b normal $c_blue
    printf '%s ' $g_arrow
    set_color normal
end
