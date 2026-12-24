# Linux-specific setup

if [ "$ROLE" = "desktop" ]; then
  # VS Code
  link "$DOTFILES/vscode/settings.json" "$HOME/.config/Code/User/settings.json"
  link "$DOTFILES/vscode/keybindings.json" "$HOME/.config/Code/User/keybindings.json"
fi

# Optional distro hook (e.g., os/fedora.sh, os/debian.sh) when needed
if [ -f /etc/os-release ]; then
  DISTRO="$(. /etc/os-release && printf '%s' "${ID:-}")"
  if [ -n "$DISTRO" ] && [ -f "$DOTFILES/os/$DISTRO.sh" ]; then
    # shellcheck source=/dev/null
    source "$DOTFILES/os/$DISTRO.sh"
  fi
  unset DISTRO
fi
