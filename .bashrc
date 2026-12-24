# Global definitions
[ -f /etc/bashrc ] && . /etc/bashrc

if [ -d "$HOME/.bashrc.d" ]; then
  for rc in "$HOME/.bashrc.d"/*; do
    [ -f "$rc" ] && . "$rc"
  done
  unset rc
fi

path_prepend() {
  [ -d "$1" ] || return
  case ":$PATH:" in
    *":$1:"*) ;;
    *) PATH="$1:$PATH" ;;
  esac
}

# PATH & editor
path_prepend "$HOME/bin"
path_prepend "$HOME/.local/bin"
command -v nvim >/dev/null 2>&1 && export EDITOR="nvim"

# OS-specific paths
if [[ "$OSTYPE" == darwin* ]]; then
  path_prepend "/opt/homebrew/opt/postgresql@16/bin"
  if [ -x /usr/libexec/java_home ]; then
    if java_home_path="$(/usr/libexec/java_home -v 26 2>/dev/null)"; then
      export JAVA_HOME="$java_home_path"
      path_prepend "$JAVA_HOME/bin"
    fi
    unset java_home_path
  fi
  _android_home="$HOME/Library/Android/sdk"
else
  _android_home="$HOME/Android/Sdk"
fi

if [ -d "$_android_home" ]; then
  export ANDROID_HOME="$_android_home"
  path_prepend "$ANDROID_HOME/platform-tools"
  path_prepend "$ANDROID_HOME/emulator"
fi
unset _android_home

# Bun
export BUN_INSTALL="$HOME/.bun"
path_prepend "$BUN_INSTALL/bin"
export PATH

# Interactive-only settings
case $- in
  *i*) ;;
  *) return ;;
esac

# History
HISTCONTROL=ignoreboth:erasedups
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend

# Aliases
alias bashconfig="nvim ~/.bashrc"
alias zshconfig="nvim ~/.zshrc"
alias nvimconfig="nvim ~/.config/nvim/init.lua"
command -v mate >/dev/null 2>&1 && alias ohmyzsh="mate ~/.oh-my-zsh"

# Prompt with git branch
__git_branch() {
  local b
  b="$(git branch --show-current 2>/dev/null)" || return
  [ -n "$b" ] && printf ' (%s)' "$b"
}
PS1='\u@\h:\w\[\e[33m\]$(__git_branch)\[\e[0m\]\$ '
