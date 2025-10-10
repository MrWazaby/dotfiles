# Path configuration
export GOENV_ROOT="$HOME/.goenv"
export PATH="$PATH:$GOENV_ROOT/bin"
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

# Initialize goenv
if command -v goenv > /dev/null; then
  eval "$(goenv init -)"
fi

# Initialize pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

# GPG configuration
export GPG_TTY=$(tty)

# Aliases
alias gc='cz c'
alias ls='ls --color'
alias ll='ls -la'
alias pcu='podman-compose up -d'
alias pcd='podman-compose down'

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

# Source the local sub zshrc file if it exists
if [ -f "$HOME/.zshrc.local" ]; then
  source "$HOME/.zshrc.local"
fi
