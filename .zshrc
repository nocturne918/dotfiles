# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="alanpeabody"
plugins=(git)
[ -f "$ZSH/oh-my-zsh.sh" ] && source "$ZSH/oh-my-zsh.sh"

# Aliases
alias zshconfig="nvim ~/.zshrc"
alias bashconfig="nvim ~/.bashrc"
alias nvimconfig="nvim ~/.config/nvim/init.lua"
command -v mate >/dev/null 2>&1 && alias ohmyzsh="mate ~/.oh-my-zsh"

# PATH & editor
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"
command -v nvim >/dev/null 2>&1 && export EDITOR="nvim"

# OS-specific paths
if [[ "$OSTYPE" == darwin* ]]; then
  [ -d "/opt/homebrew/opt/postgresql@16/bin" ] && export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"
  if [ -x /usr/libexec/java_home ]; then
    if java_home_path="$(/usr/libexec/java_home -v 26 2>/dev/null)"; then
      export JAVA_HOME="$java_home_path"
      export PATH="$JAVA_HOME/bin:$PATH"
    fi
    unset java_home_path
  fi
  _android_home="$HOME/Library/Android/sdk"
else
  _android_home="$HOME/Android/Sdk"
fi

if [ -d "$_android_home" ]; then
  export ANDROID_HOME="$_android_home"
  export PATH="$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools:$PATH"
fi
unset _android_home

# Bun
export BUN_INSTALL="$HOME/.bun"
[ -d "$BUN_INSTALL/bin" ] && export PATH="$BUN_INSTALL/bin:$PATH"
[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"

typeset -U path
