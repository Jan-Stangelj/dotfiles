#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$HOME/dotfiles"

"$DOTFILES_DIR/gen_colors.sh"

config_folders=(i3 picom polybar rofi alacritty nvim)

link() {
    local src="$1"
    local dst="$2"

    if [ ! -e "$src" ]; then
        echo "ERROR: source $src does not exist" >&2
        exit 1
    fi

    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
        echo "ERROR: $dst exists and is not a symlink, refusing to delete it" >&2
        exit 1
    fi

    ln -sfn "$src" "$dst"
    echo "Linked $dst -> $src"
}

mkdir -p "$HOME/.config"

for folder in "${config_folders[@]}"; do
    link "$DOTFILES_DIR/$folder" "$HOME/.config/$folder"
done

echo "Done."
