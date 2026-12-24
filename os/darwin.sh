# macOS-specific setup

if [ "$ROLE" = "desktop" ]; then
  # VS Code
  link "$DOTFILES/vscode/settings.json" "$HOME/Library/Application Support/Code/User/settings.json"
  link "$DOTFILES/vscode/keybindings.json" "$HOME/Library/Application Support/Code/User/keybindings.json"

  # Colima
  link "$DOTFILES/.colima/default/colima.yaml" "$HOME/.colima/default/colima.yaml"
fi
