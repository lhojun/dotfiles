#!/usr/bin/env bash
set -euo pipefail

if [ "$(uname -s)" != "Darwin" ]; then
  echo "macos.sh: not macOS, skipping"
  exit 0
fi

# appearance
defaults write -g AppleInterfaceStyleSwitchesAutomatically -bool true
defaults write -g NSGlassTintAmount -float 0.50

# dock
defaults write com.apple.dock tilesize -int 50
defaults write com.apple.dock show-recents -bool false

# finder
defaults write com.apple.finder ShowPathbar -bool true

# windows
defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false
defaults write com.apple.WindowManager EnableTiledWindowMargins -bool false

killall Dock Finder WindowManager 2>/dev/null || true

echo "Done. Log out and back in for all changes to apply."
