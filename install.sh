#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  if [ -x /opt/homebrew/bin/brew ]; then eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [ -x /usr/local/bin/brew ]; then eval "$(/usr/local/bin/brew shellenv)"
  elif [ -x /home/linuxbrew/.linuxbrew/bin/brew ]; then eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
  fi
fi

brew bundle

mkdir -p "$HOME/.claude"
stow -t "$HOME" claude zsh git nvim tmux

npm install -g @anthropic-ai/claude-code

SETTINGS="$HOME/.claude/settings.json"
if [ -f "$SETTINGS" ] && [ ! -L "$SETTINGS" ]; then
  cp "$SETTINGS" "$SETTINGS.bak-$(date +%Y%m%d-%H%M%S)"
  jq -s '.[0] * .[1]' "$SETTINGS" settings.portable.json > "$SETTINGS.tmp"
  mv "$SETTINGS.tmp" "$SETTINGS"
else
  cp settings.portable.json "$SETTINGS"
fi

./macos.sh
