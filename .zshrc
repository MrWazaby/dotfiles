# Path configuration
export PATH="$PATH:$HOME/.local/bin"
export PATH="$HOME/bin:$PATH"
export DOCKER_HOST="unix:///run/user/$(id -u)/docker.sock"

# Enable auto-completion
autoload -Uz compinit
compinit

# Enable color support
autoload -Uz colors
colors

# SSH Agent Management
zstyle :omz:plugins:ssh-agent lazy yes

# Load antidote plugin manager
source /usr/share/zsh-antidote/antidote.zsh
antidote load ${ZDOTDIR:-$HOME}/.zsh_plugins

# Initialize zoxide (directory jumping tool)
if command -v zoxide > /dev/null; then
  eval "$(zoxide init zsh)"
fi

# GPG configuration
export GPG_TTY=$(tty)

# Aliases
alias gc='cz c'
alias ls='ls --color'
alias ll='ls -la'
alias v='nvim'
alias k='kubectl'

# History configuration
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory
setopt sharehistory
setopt incappendhistory
fzf-history-widget() {
  local selected
  selected=$(fc -l 1 | awk '{$1=""; print substr($0,2)}' | fzf --height 40% --reverse --tac)
  if [[ -n $selected ]]; then
    # Replace literal \n with real newlines
    LBUFFER+=$(printf "%s" "$selected" | sed 's/\\n/\n/g')
  fi
  zle redisplay
}
zle     -N   fzf-history-widget
bindkey '^R' fzf-history-widget

# Set theme
ZSH_THEME="common"

### set PATH so it includes user's nix bin if it exists
if [ -d "$HOME/.nix-profile/bin" ] ; then
    PATH="$HOME/.nix-profile/bin:$PATH"
fi

### set XDG_DATA_DIR so it includes user's nix share if it exists
if [ -d "$HOME/.nix-profile/share" ] ; then
    XDG_DATA_DIRS="$HOME/.nix-profile/share:$XDG_DATA_DIRS"
fi

# Source the local sub zshrc file if it exists
if [ -f "$HOME/.zshrc.local" ]; then
  source "$HOME/.zshrc.local"
fi

# k8s configuration 
RPROMPT='$(git_super_status)$(kube_ps1)'
KUBE_PS1_HIDE_IF_NOCONTEXT=true

# Enable comments
setopt interactive_comments
