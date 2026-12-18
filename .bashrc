# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Default editor (vim/vi is not installed; Yazi falls back to it without this)
export EDITOR=nvim
export VISUAL=nvim
export SUDO_EDITOR=nvim

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias zed='zeditor'
PS1='[\u@\h \W]\$ '
# --- Sunset gradient prompt ---

# Easy-to-edit color variables (RGB format: "R G B")
PATH_COLOR="154 163 214"  # burnt sienna
INPUT_COLOR="255 234 214" # mauve (for $ and typed commands)

# Sunset gradient palette for username@host (vibrant orange -> lavender)
# Brackets now inherit from this: opening bracket = first color, closing bracket = last color
GRADIENT_COLORS=(
  "230 100 30"  # vibrant orange
  "235 120 60"  # orange-coral
  "240 140 90"  # coral peach
  "235 150 110" # peach pink
  "225 160 120" # dusty peach
  "214 165 130" # muted amber
  "214 181 180" # dusty rose
  "196 170 199" # mauve
  "175 165 209" # soft lavender
  "154 163 214" # periwinkle
)

# Helper: convert "R G B" into an ANSI 24-bit color escape code
__rgb() {
  local rgb="$1"
  echo "\[\033[38;2;${rgb// /;}m\]"
}

__gradient_prompt() {
  local text="${USER}@${HOSTNAME%%.*}"
  local len=${#text}
  local ncolors=${#GRADIENT_COLORS[@]}
  local out=""
  for ((i = 0; i < len; i++)); do
    local idx=$((i * ncolors / len))
    out+="$(__rgb "${GRADIENT_COLORS[$idx]}")${text:$i:1}"
  done
  out+="\[\033[00m\]"
  echo "$out"
}

__set_ps1() {
  local ncolors=${#GRADIENT_COLORS[@]}
  local open_bracket="$(__rgb "${GRADIENT_COLORS[0]}")"
  local close_bracket="$(__rgb "${GRADIENT_COLORS[$((ncolors - 1))]}")"
  local path="$(__rgb "$PATH_COLOR")"
  local input="$(__rgb "$INPUT_COLOR")"
  PS1="${open_bracket}[$(__gradient_prompt)${close_bracket} ${path}\w${close_bracket}]${input}\$ "
}
if [[ "$TERM" = "linux" ]]; then
  echo -en "\e]PE88b2ac"
  #colors Copyright tty
  echo -en "\e]P02c3941"
  echo -en "\e]P1865f5b"
  echo -en "\e]P266907d"
  echo -en "\e]P3b1a990"
  echo -en "\e]P46a8e95"
  echo -en "\e]P46a8e95"
  echo -en "\e]P5b18a73"
  echo -en "\e]P688b2ac"
  echo -en "\e]P7ececec"
  echo -en "\e]P85d7079"
  echo -en "\e]P9865f5b"
  echo -en "\e]PA66907d"
  echo -en "\e]PBb1a990"
  echo -en "\e]PC6a8e95"
  echo -en "\e]PDb18a73"
  echo -en "\e]PFececec"
  clear
fi

PROMPT_COMMAND=__set_ps1
