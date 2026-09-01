# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# This MUST be blank so OMZ doesn't override your Dracula setup
ZSH_THEME=""

# Make sure these are in the plugins list
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

# Source Oh My Zsh core
source $ZSH/oh-my-zsh.sh

# ==========================================
# CUSTOM DRACULA OVERRIDE
# ==========================================
# This kills the green arrow and builds a custom Nerd Font prompt
# PROMPT="%F{#bd93f9}╭─[%F{#50fa7b}%n%F{#f8f8f2}@%F{#ff79c6}%m%F{#bd93f9}]─[%F{#8be9fd} %~%F{#bd93f9}]%f
# %F{#bd93f9}╰─%F{#50fa7b}❯%f "

# Ensure git status still shows up on the right side
RPROMPT="%F{#ff79c6}\$(git_prompt_info)%f"

# ==========================================
# HELGAARD'S HACKER ALIASES
# ==========================================
alias v='vim'
alias ls='ls --color=auto'
alias ..='cd ..'
alias gs='git status'
alias d='docker'
alias dc='docker-compose'
# Mamba OS Custom Aliases
alias update="sudo pacman -Syu"
alias md2pdf='function _md2pdf(){ pandoc "$1" -o "${1%.*}.pdf"; }; _md2pdf'
alias php-serve="php -S localhost:8000"
alias ports="sudo netstat -tulpn | grep LISTEN"

# ==========================================
# WAYLAND & SWAY ENVIRONMENT VARIABLES
# ==========================================
# Force apps to use Wayland natively
export XDG_SESSION_TYPE=wayland
export XDG_CURRENT_DESKTOP=sway
export MOZ_ENABLE_WAYLAND=1
export QT_QPA_PLATFORM="wayland;xcb"

export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

alias cdac="cd ~/Projects/Academic"
alias cdtut="cd ~/Projects/Tutoring"
alias cddev="cd ~/Projects/Dev"

# ==========================================
# Modern CLI Tool Replacements
# ==========================================

# Replace cat with bat
alias cat='bat'

# Replace ls with eza
alias ls='eza --icons=always --color=always --group-directories-first'
alias ll='eza -alF --icons=always --color=always --group-directories-first'
alias la='eza -a --icons=always --color=always --group-directories-first'

# Initialize zoxide (the smart cd command)
eval "$(zoxide init zsh)"

# Initialize fzf bindings for command history and file search
source /usr/share/fzf/key-bindings.zsh
source /usr/share/fzf/completion.zsh

# Optional: Make Neovim your default editor for everything
export VISUAL=nvim
export EDITOR="$VISUAL"

unset zle_bracketed_paste

# ---------------------------------------------------------
# SYSTEM RECON (STARTUP SPLASH)
# ---------------------------------------------------------
fastfetch

# ---------------------------------------------------------
# IDE LAUNCHERS
# ---------------------------------------------------------
# Launch VS Code in the current directory
alias c="code ."
alias vsc="code ."

# Launch PhpStorm in the current directory
# (Assuming JetBrains Toolbox generated the script in ~/.local/bin)
alias pstorm="phpstorm ."
alias ps="phpstorm ."

export FILEMANAGER="thunar"
# Inherit global Bitwarden session from systemd
export BW_SESSION=$(systemctl --user show-environment | grep '^BW_SESSION=' | cut -d= -f2)

eval "$(starship init zsh)"

export PATH="$HOME/.local/bin:$PATH"

export XDG_SESSION_TYPE=wayland
export XDG_CURRENT_DESKTOP=sway
