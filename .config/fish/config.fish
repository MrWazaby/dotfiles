set GOENV_ROOT $HOME/.goenv
set PATH $PATH $GOENV_ROOT/bin

if status is-interactive
    # Commands to run in interactive sessions can go here
    zoxide init fish | source
    source (goenv init -|psub)

    # Customs abbr
    abbr --add 'gc' 'cz c'
    abbr --add 'gco' 'git checkout'
    abbr --add 'gbr' 'git branch'
    abbr --add 'gs' 'git status'
    abbr --add 'gpu' 'git push'
    abbr --add 'gpl' 'git pull'
    abbr --add 'ga' 'git add .'
    abbr --add 'll' 'ls -la'
    abbr --add 'pcu' 'podman-compose up -d'
    abbr --add 'pcd' 'podman-compose down'

    # GPG
    set -x GPG_TTY (tty)
end

set PATH $PATH /home/alexandre/.local/bin
pyenv init - fish | source

fish_ssh_agent

set PATH $HOME/bin $PATH
set DOCKER_HOST unix:///run/user/(id -u)/docker.sock
