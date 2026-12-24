#!/bin/bash
set -euo pipefail

DOTFILES="$HOME/dotfiles"
BACKUP="$HOME/dotfiles-backup-$(date +%s)"
BACKED_UP=0

link() {
  local src="${1%/}" dst="${2%/}"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "[OK] $dst"
    return
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    local rel="${dst#"$HOME"/}"
    local backup_path="$BACKUP/$rel"
    echo "  backing up $dst"
    mkdir -p "$(dirname "$backup_path")"
    mv "$dst" "$backup_path"
    BACKED_UP=1
  fi
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  echo "[OK] $dst"
}

# $HOME dotfiles
for f in "$DOTFILES"/.??*; do
  [ -e "$f" ] || continue
  base="$(basename "$f")"
  case "$base" in
    .git|.config|.colima|.DS_Store|.pi|.gitignore) continue ;;
  esac
  link "$f" "$HOME/$base"
done

# Global gitignore (matches core.excludesfile in .gitconfig)
if [ -f "$DOTFILES/.gitignore" ]; then
  link "$DOTFILES/.gitignore" "$HOME/.gitignore_global"
fi

# .config directories
for d in "$DOTFILES"/.config/*/; do
  [ -d "$d" ] || continue
  d="${d%/}"
  link "$d" "$HOME/.config/$(basename "$d")"
done

# Pi
link "$DOTFILES/.pi/agent/APPEND_SYSTEM.md" "$HOME/.pi/agent/APPEND_SYSTEM.md"
link "$DOTFILES/.pi/agent/keybindings.json" "$HOME/.pi/agent/keybindings.json"
link "$DOTFILES/.pi/agent/settings.json" "$HOME/.pi/agent/settings.json"

# OS-specific setup
OS="$(uname -s)"
case "$OS" in
  Darwin)
    # shellcheck source=os/darwin.sh
    source "$DOTFILES/os/darwin.sh"
    ;;
  Linux)
    # shellcheck source=os/linux.sh
    source "$DOTFILES/os/linux.sh"
    ;;
  *)
    echo "[WARN] Unsupported OS: $OS (skipping OS-specific links)"
    ;;
esac

if [ "$BACKED_UP" -eq 1 ]; then
  echo "[DONE] Backups: $BACKUP"
else
  echo "[DONE] No backups needed"
fi
