#!/usr/bin/env bash

set -e

ROOT="$(cd "$(dirname "$0")" && pwd)"

mkdir -p ~/.config

ln -sf "$ROOT/.zshrc" ~/.zshrc
ln -sf "$ROOT/.tmux.conf" ~/.tmux.conf

ln -sfn "$ROOT/alacritty" ~/.config/alacritty
ln -sfn "$ROOT/nvim" ~/.config/nvim
ln -sfn "$ROOT/yazi" ~/.config/yazi
ln -sfn "$ROOT/lazygit" ~/.config/lazygit

ln -sf "$ROOT/starship/starship.toml" ~/.config/starship.toml
ln -sf "$ROOT/git/gitconfig" ~/.gitconfig

echo "✔ Dotfiles installed"
