#!/usr/bin/env bash

DOTFILES="$HOME/dotfiles"

mkdir -p "$HOME/.dotfiles_backup"

for file in .zshrc .tmux.conf .gitconfig
do
    if [ -e "$HOME/$file" ] && [ ! -L "$HOME/$file" ]; then
        mv "$HOME/$file" "$HOME/.dotfiles_backup/"
    fi

    ln -sf "$DOTFILES/$file" "$HOME/$file"
done

echo "Dotfiles installed!"
