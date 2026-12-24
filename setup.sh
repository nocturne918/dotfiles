#!/bin/bash
set -euo pipefail

DOTFILES="$HOME/dotfiles"
BACKUP="$HOME/dotfiles-backup-$(date +%s)"
BACKED_UP=0
ROLE=""

usage() {
  cat <<EOF
Usage: $(basename "$0") [--desktop | --headless]

  --desktop   Link GUI/desktop configs (Ghostty, VS Code)
  --headless  Link core CLI configs only (for servers/homelab)
  (no flag)   Auto-detect: desktop on macOS or when DISPLAY/WAYLAND_DISPLAY is set
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --desktop)  ROLE="desktop" ;;
    --headless) ROLE="headless" ;;
    -h|--help)  usage; exit 0 ;;
    *)          echo "[ERROR] Unknown option: $1" >&2; usage >&2; exit 1 ;;
  esac
  shift
done

OS="$(uname -s)"
if [ -z "$ROLE" ]; then
  if [ "$OS" = "Darwin" ] || [ -n "${DISPLAY:-}" ] || [ -n "${WAYLAND_DISPLAY:-}" ]; then
    ROLE="desktop"
  else
    ROLE="headless"
  fi
fi

echo "[INFO] OS: $OS | Role: $ROLE"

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

is_desktop_config() {
  case "$1" in
    ghostty) return 0 ;;
    *)       return 1 ;;
  esac
}

# Core $HOME dotfiles
for f in "$DOTFILES"/.??*; do
  [ -e "$f" ] || continue
  base="$(basename "$f")"
  case "$base" in
    .git|.config|.colima|.DS_Store|.pi|.gemini|.gitignore) continue ;;
  esac
  link "$f" "$HOME/$base"
done

# Global gitignore (matches core.excludesfile in .gitconfig)
if [ -f "$DOTFILES/.gitignore" ]; then
  link "$DOTFILES/.gitignore" "$HOME/.gitignore_global"
fi

# .config directories (skip GUI-only configs on headless machines)
for d in "$DOTFILES"/.config/*/; do
  [ -d "$d" ] || continue
  d="${d%/}"
  base="$(basename "$d")"
  if [ "$ROLE" = "headless" ] && is_desktop_config "$base"; then
    echo "[SKIP] ~/.config/$base (headless)"
    continue
  fi
  link "$d" "$HOME/.config/$base"
done

# CLI coding agents (useful on both desktop and headless machines)
link "$DOTFILES/.pi/agent/APPEND_SYSTEM.md" "$HOME/.pi/agent/APPEND_SYSTEM.md"
link "$DOTFILES/.pi/agent/keybindings.json" "$HOME/.pi/agent/keybindings.json"
link "$DOTFILES/.pi/agent/settings.json" "$HOME/.pi/agent/settings.json"
link "$DOTFILES/.gemini/config/GEMINI.md" "$HOME/.gemini/config/GEMINI.md"

# OS-specific setup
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
