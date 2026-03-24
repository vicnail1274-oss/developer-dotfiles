#!/usr/bin/env bash
# Developer Dotfiles — Interactive Installer
# https://github.com/vicnail1274-oss/developer-dotfiles

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES_DIR="$SCRIPT_DIR/dotfiles"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

ask() {
  read -rp "${YELLOW}Install $1? [y/N]${NC} " answer
  [[ "$answer" =~ ^[Yy]$ ]]
}

backup_and_link() {
  local src="$1"
  local dest="$2"
  if [[ -f "$dest" ]]; then
    echo "  Backing up existing $dest → ${dest}.bak"
    cp "$dest" "${dest}.bak"
  fi
  cp "$src" "$dest"
  echo -e "  ${GREEN}✓ Installed $dest${NC}"
}

echo "=== Developer Dotfiles Installer ==="
echo "Source: $DOTFILES_DIR"
echo ""

if ask "Zsh config (.zshrc)"; then
  backup_and_link "$DOTFILES_DIR/zshrc.sh" "$HOME/.zshrc"
fi

if ask "Git config (.gitconfig)"; then
  backup_and_link "$DOTFILES_DIR/gitconfig" "$HOME/.gitconfig"
fi

if ask "Global gitignore (.gitignore_global)"; then
  backup_and_link "$DOTFILES_DIR/gitignore_global" "$HOME/.gitignore_global"
  git config --global core.excludesfile "$HOME/.gitignore_global"
  echo -e "  ${GREEN}✓ Set core.excludesfile${NC}"
fi

if ask "VS Code settings"; then
  if [[ "$OSTYPE" == "darwin"* ]]; then
    VSCODE_DIR="$HOME/Library/Application Support/Code/User"
  else
    VSCODE_DIR="$HOME/.config/Code/User"
  fi
  mkdir -p "$VSCODE_DIR"
  backup_and_link "$DOTFILES_DIR/vscode-settings.json" "$VSCODE_DIR/settings.json"
fi

echo ""
echo -e "${GREEN}Done! Restart your terminal for changes to take effect.${NC}"
echo ""
echo "More dev tools at https://devplaybook.cc"
