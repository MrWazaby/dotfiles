# dotfiles

My personal dotfiles

## Pre-requisites

Install all the submodules:
```
git submodule update --init --recursive
```

## Gnome configuration

Install packages:
```
sudo apt install pinentry-curses ripgrep fd-find papirus-icon-theme
```

Install [JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads) and set it as the default font in Gnome Terminal.
You need to install the `JetBrainsMonoNerdFont-Regular.ttf`.

Install vim-plug:
```
sh -c 'curl -fLo "${XDG_DATA_HOME:-$HOME/.local/share}"/nvim/site/autoload/plug.vim --create-dirs \
       https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
```

Execute catppuccin themes:
```
python scripts/catppuccin/gnome-terminal/install.py
# Then set the theme font to JetBrainsMono Nerd Font
sudo cp -r scripts/catppuccin/papirus-folders/src/* /usr/share/icons/Papirus
mkdir -p ~/.local/share/themes
cp -r scripts/catppuccin/gtk/* ~/.local/share/themes
cp -r /usr/share/icons/Adwaita/ ~/.icons/Adwaita
flatpak install org.gtk.Gtk3theme.Adwaita-dark
```

And set the theme in Gnome Tweaks and flatseal:
```
ICON_THEME=Adwaita
GTK_THEME=Adwaita-dark
```

Joplin:  
You need the Rich Markdown Plugin and need to enable extra CSS options by going into Options -> Rich Markdown -> Add additional CSS classes for enhanced customization.  
Enable the dark theme from Appearance to use the theme

## Sway configuration

Install packages :
```
sudo apt install sway wlsunset dunst wofi swaylock grimshot waybar brightnessctl wdisplays wl-clipboard fzf
```

Fix gnome buttons :
```
gsettings set org.gnome.desktop.wm.preferences button-layout ""
```

## Zsh configuration
Install packages: 
```
apt install zsh zsh-antidote command-not-found xclip
```

## Nixpkgs configuration
```
sudo apt install nix-setup-systemd
sudo usermod -aG nix-users $(whoami)
sudo mkdir -p /nix/var/nix/profiles/per-user/$(whoami)/channels
sudo chown $(whoami):$(whoami) /nix/var/nix/profiles/per-user/$(whoami)
# reboot now
nix-channel --add https://nixos.org/channels/nixpkgs-unstable nixpkgs && \
nix-channel --update
```

And then install some needed packages:
```
nix-env -iA nixpkgs.neovim
nix-env -iA nixpkgs.tree-sitter
```
