# ==========================================
# 1. BASE ENVIRONMENT & PATHS
# ==========================================
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
export VISUAL="nvim"
export EDITOR="nvim"
export SUDO_EDITOR="nvim"
export MANPAGER="nvim +Man!"
export FILEMANAGER="thunar"
export ZSH_COMPDUMP="$HOME/.cache/zsh/zcompdump-${HOST}-${ZSH_VERSION}"
export PATH="/usr/lib/ccache/bin:$PATH"

# ==========================================
# 2. WAYLAND, SWAY & TOOLKIT THEMING
# ==========================================
export XDG_SESSION_TYPE=wayland
export XDG_CURRENT_DESKTOP=sway
export MOZ_ENABLE_WAYLAND=1
export GDK_BACKEND="wayland,x11,*"
export SDL_VIDEODRIVER=wayland
export CLUTTER_BACKEND=wayland

# Qt6ct & Kvantum Engine
export QT_QPA_PLATFORM="wayland;xcb"
export QT_QPA_PLATFORMTHEME="qt6ct"
export QT_WAYLAND_DISABLE_WINDOWDECORATION=1
export QT_AUTO_SCREEN_SCALE_FACTOR=1

# Cursor Theming
export XCURSOR_THEME="Bibata-Modern-Classic"
export XCURSOR_SIZE=24

# ==========================================
# 3. OH MY ZSH SETUP
# ==========================================
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)
source $ZSH/oh-my-zsh.sh

# ==========================================
# 4. INITIALIZE MODERN CLI TOOLS
# ==========================================
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
source /usr/share/fzf/key-bindings.zsh 2>/dev/null || true
source /usr/share/fzf/completion.zsh 2>/dev/null || true

# ==========================================
# 5. ALIASES & FUNCTIONS
# ==========================================
# Strict Neovim Overrides with Mimalloc Acceleration
alias nvim='LD_PRELOAD=/usr/lib/libmimalloc.so nvim'
alias vim='nvim'
alias vi='nvim'
alias v='nvim'
alias nano='nvim'

# Modern CLI Replacements
alias ls='eza --icons=always --color=always --group-directories-first'
alias ll='eza -alF --icons=always --color=always --group-directories-first'
alias la='eza -a --icons=always --color=always --group-directories-first'
alias cat='bat'
alias ..='cd ..'

# Tooling & Compilers
alias cargo='LD_PRELOAD=/usr/lib/libmimalloc.so cargo'
alias gs='git status'
alias d='docker'
alias dc='docker-compose'
alias c="code ."
alias vsc="code ."
alias pstorm="phpstorm ."

# Directory Shortcuts
alias cdac="cd ~/Projects/Academic"
alias cdtut="cd ~/Projects/Tutoring"
alias cddev="cd ~/Projects/Dev"

# Mamba OS Shortcuts & Functions
alias update="sudo pacman -Syu"
alias php-serve="php -S localhost:8000"
alias ports="sudo netstat -tulpn | grep LISTEN"
alias md2pdf='function _md2pdf(){ pandoc "$1" -o "${1%.*}.pdf"; }; _md2pdf'
alias hp="bluetoothctl connect 88:92:CC:4A:E0:5D"

tsort() {
  python3 ~/Projects/Tutoring/sort_tutoring.py --execute
}

# ==========================================
# 6. STARTUP & DAEMONS
# ==========================================
export BW_SESSION=$(systemctl --user show-environment | grep '^BW_SESSION=' | cut -d= -f2)

fastfetch

# Dracula Theme for FZF
export FZF_DEFAULT_OPTS='--color=fg:#f8f8f2,bg:#282a36,hl:#bd93f9 --color=fg+:#f8f8f2,bg+:#44475a,hl+:#50fa7b --color=info:#ffb86c,prompt:#50fa7b,pointer:#ff79c6 --color=marker:#ff79c6,spinner:#ffb86c,header:#6272a4 --layout=reverse --border=rounded --inline-info'
alias lg="lazygit"

# Mise runtime manager
eval "$(mise activate zsh)"
