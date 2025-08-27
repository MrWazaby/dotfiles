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
if command -v pyenv > /dev/null; then
  eval "$(pyenv init -)"
fi

# GPG configuration
export GPG_TTY=$(tty)

# Aliases (equivalent to Fish abbreviations)
alias gc='cz c'
alias gco='git checkout'
alias gbr='git branch'
alias gs='git status'
alias gpu='git push'
alias gpl='git pull'
alias ga='git add .'
alias ll='ls -la'
alias pcu='podman-compose up -d'
alias pcd='podman-compose down'

# SSH Agent Management
export SSH_ENV="$HOME/.ssh/environment"

# History configuration
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory
setopt sharehistory
setopt incappendhistory

# Set theme
ZSH_THEME="common"

# RPROMPT='%{$fg[blue]%}($ZSH_KUBECTL_PROMPT)%{$reset_color%}'
