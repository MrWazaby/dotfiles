# dotfiles

My personal dotfiles

## Pre-requisites

Install all the submodules:
```
git submodule update --init --recursive
```

## Setup firewall
```
sudo apt install ufw
sudo ufw enable 
sudo ufw default deny incoming
sudo ufw default allow outgoing
```

## Setup Quad9 DNS
```
sudo apt install systemd-resolved
sudo systemctl enable systemd-resolved
sudo systemctl start systemd-resolved
sudo ln -sf /run/systemd/resolve/stub-resolv.conf /etc/resolv.conf
```

Create or edit the file `/etc/systemd/resolved.conf` and add the following lines:
```
[Resolve]
DNS=DNS=9.9.9.9#dns.quad9.net 149.112.112.112#dns.quad9.net 2620:fe::fe#dns.quad9.net 2620:fe::9#dns.quad9.net
DNSOverTLS=opportunistic
FallbackDNS=
```

Then restart the service:
```
sudo systemctl restart systemd-resolved
```

Configure network manager to not override DNS settings by creating or editing the file `/etc/NetworkManager/NetworkManager.conf` and adding the following lines:
```
[main]
dns=none
systemd-resolved=false
```

Then restart the service:
```
sudo systemctl restart NetworkManager
```

Go to on.quad9.net and test if DNS is working correctly.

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

Install packages and enable services:
```
sudo apt install sway wlsunset dunst wofi swaylock grimshot waybar brightnessctl wdisplays wl-clipboard fzf kanshi pavucontrol xdg-desktop-portal-wlr swayidle
systemctl --user enable --now xdg-desktop-portal-wlr.service
```

Fix gnome buttons :
```
gsettings set org.gnome.desktop.wm.preferences button-layout ""
```

## Zsh configuration
Install packages: 
```
sudo apt install zsh zsh-antidote command-not-found xclip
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
