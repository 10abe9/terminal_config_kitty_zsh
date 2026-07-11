#!/usr/bin/env bash

set -e

echo "🚀 Starting bootstrap..."

sudo apt update

echo "📦 Installing base packages..."

sudo apt install -y \
    git \
    curl \
    wget \
    zsh \
    tmux \
    fzf \
    ripgrep \
    fd-find \
    bat \
    unzip \
    build-essential \
    python3 \
    python3-pip


echo "🐚 Installing Starship..."

if ! command -v starship &>/dev/null; then
    curl -sS https://starship.rs/install.sh | sh -s -- -y
fi


echo "🧠 Installing zoxide..."

if ! command -v zoxide &>/dev/null; then
    curl -sS https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | bash
fi


echo "📁 Installing eza..."

if ! command -v eza &>/dev/null; then
    sudo apt install -y eza || true
fi


echo "🐙 Installing lazygit..."

if ! command -v lazygit &>/dev/null; then

    LAZYGIT_VERSION=$(curl -s https://api.github.com/repos/jesseduffield/lazygit/releases/latest \
    | grep '"tag_name":' \
    | sed -E 's/.*"([^"]+)".*/\1/')

    curl -Lo lazygit.tar.gz \
    "https://github.com/jesseduffield/lazygit/releases/download/${LAZYGIT_VERSION}/lazygit_${LAZYGIT_VERSION#v}_Linux_x86_64.tar.gz"

    tar xf lazygit.tar.gz lazygit

    sudo install lazygit /usr/local/bin

    rm lazygit lazygit.tar.gz
fi


echo "📝 Installing Neovim..."

if ! command -v nvim &>/dev/null; then

    sudo add-apt-repository ppa:neovim-ppa/unstable -y
    sudo apt update
    sudo apt install -y neovim

fi


echo "🔌 Installing TPM..."

if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then

    git clone \
    https://github.com/tmux-plugins/tpm \
    ~/.tmux/plugins/tpm

fi


echo ""
echo "✅ Bootstrap complete!"
echo ""
echo "Next:"
echo "1. Run ./install.sh"
echo "2. Restart terminal"
echo "3. Press prefix + I inside tmux to install plugins"
