export EDITOR="zed --wait"
export VISUAL="zed --wait"

# my bin
PATH=~/bin

# local bin
PATH+=:$HOME/.local/bin

# Postgres
export PGHOME=/Applications/Postgres.app/Contents/Versions/18
PATH+=:$PGHOME/bin

# Java
export JAVA_HOME="$(/usr/libexec/java_home -v 17)"
PATH+=:$JAVA_HOME/bin

# Android
export ANDROID_HOME=${HOME}/Library/Android/sdk
PATH+=:${ANDROID_HOME}/tools
PATH+=:${ANDROID_HOME}/platform-tools
PATH+=:${ANDROID_HOME}/emulator
PATH+=:${ANDROID_HOME}/cmdline-tools/latest/bin

# bun
export BUN_INSTALL="$HOME/.bun"
PATH+=:$BUN_INSTALL/bin

# yarn
PATH+=:$HOME/.yarn/bin:$HOME/.config/yarn/global/node_modules/.bin

# Go Lang
export GOPATH=/usr/local/go
PATH+=:$GOPATH/bin

# Flutter
export FLUTTER_PATH=/usr/local/flutter
PATH+=:$FLUTTER_PATH/bin

# homebrew
PATH+=:/opt/homebrew/bin:/opt/homebrew/sbin:/usr/local/bin:/usr/local/sbin

# unix
PATH+=:/usr/bin:/bin:/usr/sbin:/sbin:/usr/X11/bin

# Added by Antigravity
PATH+=:/Users/paul/.antigravity/antigravity/bin

# current directory bin
PATH+=:bin

export PATH

# Mise
if type mise &>/dev/null; then
  eval "$(mise activate zsh)"
fi

# pretty colors
export LESS='-R'

# Enable zsh completion for git commands/branches
if type brew &>/dev/null; then
  FPATH=$(brew --prefix)/share/zsh-completions:$FPATH

  autoload -Uz compinit
  compinit
fi

export HISTSIZE=10000
export HISTFILE=~/.zsh_history

# Source external env files if necessary
if [ -f ~/.env ]; then
    source ~/.env
fi
