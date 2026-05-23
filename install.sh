#!/bin/bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing nvim config..."
mkdir -p ~/.config/nvim
cp -r "$DOTFILES_DIR/nvim/"* ~/.config/nvim/

echo "Dotfiles installed successfully."