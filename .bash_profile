#
# ~/.bash_profile
#

[[ -f ~/.bashrc ]] && . ~/.bashrc

# Start Zellij automatically on a console login. kmscon emulates a terminal, so
# it hands the shell a pty (/dev/pts/N) and identifies itself via TERM=kmscon; a
# bare Linux VT reports /dev/ttyN. Skipped inside an existing Zellij session and
# in GUI/SSH terminals.
if [[ -z "$ZELLIJ" && -t 0 && -t 1 ]] && command -v zellij >/dev/null 2>&1; then
  if [[ "$TERM" == "kmscon" || "$(tty)" == /dev/tty* ]]; then
    exec zellij attach --create main
  fi
fi
