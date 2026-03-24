# ============================================================
# zshrc template — Developer Dotfiles
# https://github.com/vicnail1274-oss/developer-dotfiles
# Rename to .zshrc after reviewing
# ============================================================

# --- History ---
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY

# --- Navigation ---
alias ..='cd ..'
alias ...='cd ../..'

# --- ls ---
alias ll='ls -alF'
alias la='ls -A'

# --- Git shortcuts ---
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline'
alias gd='git diff'

# --- Docker ---
alias dps='docker ps'
alias dexec='docker exec -it'
alias dlogs='docker logs -f'

# --- Utilities ---
mkcd() { mkdir -p "$1" && cd "$1"; }
serve() { python3 -m http.server "${1:-8000}"; }
myip() { curl -s https://api.ipify.org && echo; }

export PATH="$HOME/.local/bin:$HOME/bin:$PATH"
export EDITOR="code --wait"

# Starship prompt (install: https://starship.rs)
command -v starship &>/dev/null && eval "$(starship init zsh)"
