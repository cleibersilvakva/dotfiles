#!/usr/bin/env bash
# Instala dotfiles criando symlinks no home directory

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

symlink() {
  local src="$DOTFILES_DIR/$1"
  local dst="$HOME/$1"

  if [ -f "$dst" ] && [ ! -L "$dst" ]; then
    echo "  backup: $dst -> $dst.bak"
    mv "$dst" "$dst.bak"
  fi

  ln -sf "$src" "$dst"
  echo "  linked: $dst"
}

echo "Instalando dotfiles de $DOTFILES_DIR..."
echo ""

symlink "CLAUDE.md"

echo ""
echo "Pronto! Para adicionar mais arquivos:"
echo "  1. Mova o arquivo para ~/dotfiles/"
echo "  2. Adicione 'symlink \"nome-do-arquivo\"' neste script"
echo "  3. git add, commit e push"
