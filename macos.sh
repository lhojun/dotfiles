#!/usr/bin/env bash
set -euo pipefail

if [ "$(uname -s)" != "Darwin" ]; then
  echo "macos.sh: not macOS, skipping"
  exit 0
fi

# appearance
defaults write -g AppleInterfaceStyleSwitchesAutomatically -bool true
defaults write -g NSGlassTintAmount -float 0.50

# clock and battery
defaults write -g AppleICUForce24HourTime -bool true
defaults write -g AppleICUForce12HourTime -bool false
defaults -currentHost write com.apple.controlcenter BatteryShowPercentage -bool true

# display sleep in minutes, 0 = never (asks for password)
{ sudo pmset -b displaysleep 5 && sudo pmset -c displaysleep 0; } || echo "macos.sh: could not set display sleep"

# sleep with ctrl + opt + cmd + q (must match the Apple menu title)
defaults write -g NSUserKeyEquivalents -dict-add "잠자기" "^~@q"

# dock
defaults write com.apple.dock tilesize -int 50
defaults write com.apple.dock show-recents -bool false

# finder
defaults write com.apple.finder ShowPathbar -bool true

# windows
defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false
defaults write com.apple.WindowManager EnableTiledWindowMargins -bool false

# rectangle (917504 = ctrl + opt + shift)
defaults write com.knollsoft.Rectangle alternateDefaultShortcuts -bool true
defaults write com.knollsoft.Rectangle allowAnyShortcut -bool true
defaults write com.knollsoft.Rectangle subsequentExecutionMode -int 1
defaults write com.knollsoft.Rectangle windowSnapping -int 2
defaults write com.knollsoft.Rectangle larger -dict keyCode -int 24 modifierFlags -int 917504
defaults write com.knollsoft.Rectangle smaller -dict keyCode -int 27 modifierFlags -int 917504
defaults write com.knollsoft.Rectangle firstTwoThirds -dict keyCode -int 14 modifierFlags -int 917504
defaults write com.knollsoft.Rectangle lastTwoThirds -dict keyCode -int 15 modifierFlags -int 917504

# rectangle: disabled shortcuts
for action in \
  center firstThird centerThird lastThird \
  firstFourth thirdFourth lastFourth \
  firstThreeFourths centerThreeFourths lastThreeFourths centerTwoThirds \
  topLeftSixth topCenterSixth topRightSixth bottomCenterSixth bottomRightSixth \
  moveLeft moveRight moveUp moveDown; do
  defaults write com.knollsoft.Rectangle "$action" -dict
done

# terminal (may ask for permission to control Terminal)
osascript <<'APPLESCRIPT' || echo "macos.sh: could not set Terminal font"
tell application "Terminal"
  set font name of default settings to "JetBrainsMono Nerd Font Mono"
  set font size of default settings to 13
end tell
APPLESCRIPT
font="$(osascript -e 'tell application "Terminal" to get font name of default settings' 2>/dev/null || true)"
if [ "$font" != "JetBrainsMonoNFM-Regular" ]; then
  echo "macos.sh: Terminal font not applied. Log out of macOS, log back in, and run ./macos.sh again."
fi

killall Dock Finder WindowManager ControlCenter 2>/dev/null || true

echo "Done. Log out and back in for all changes to apply."
