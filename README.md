# dotfiles

## Required packages

```bash
sudo pacman -Syu alacritty base base-devel brightnessctl btop clang cmake discord fastfetch fd feh git librewolf lua-language-server luarocks neovim ninja pasystray pavucontrol picom polybar redshift renderdoc ripgrep rofi rust steam tailscale tree-sitter-cli ttf-adwaitamono-nerd xclip
```

## Required AUR packages

```bash
yay -Syu hotspot i3lock-color pi-bin
```

## How to install

Clone into the home folder:

```bash
cd ~
git clone https://github.com/Jan-Stangelj/dotfiles.git
```

Then run the install script:

```bash
cd dotfiles/
./install_dotfiles.sh
```

If you change the pallete, you must run:

```bash
~/dotfiles/gen_colors.sh
```

Then reload i3 and polybar.
