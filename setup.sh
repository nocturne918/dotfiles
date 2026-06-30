#!/bin/bash
set -euo pipefail

DOTFILES="$HOME/dotfiles"
BACKUP="$HOME/dotfiles-backup-$(date +%s)"

link() {
  local src="$1" dst="$2"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "[OK] $dst"
    return
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    echo "  backing up $dst"
    mkdir -p "$BACKUP"
    mv "$dst" "$BACKUP/"
  fi
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  echo "[OK] $dst"
}

# $HOME dotfiles
for f in "$DOTFILES"/.??*; do
  [ "$(basename "$f")" = ".git" ] && continue
  [ "$(basename "$f")" = ".config" ] && continue
  [ "$(basename "$f")" = ".DS_Store" ] && continue
  link "$f" "$HOME/$(basename "$f")"
done

# .config directories
for d in "$DOTFILES"/.config/*/; do
  [ -d "$d" ] || continue
  link "$d" "$HOME/.config/$(basename "$d")"
done

# VS Code
link "$DOTFILES/vscode/settings.json" "$HOME/Library/Application Support/Code/User/settings.json"
link "$DOTFILES/vscode/keybindings.json" "$HOME/Library/Application Support/Code/User/keybindings.json"

echo "[DONE] Backups: $BACKUP"
