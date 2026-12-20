#!/bin/bash
# Installs the committed cask on a disposable Mac, checks the app, then removes it.
# Never run this on a Mac that uses Glyvox.
set -euo pipefail
[[ "${GITHUB_ACTIONS:-}" == true ]] || { echo "This runs only in GitHub Actions." >&2; exit 1; }
cd "$(dirname "$0")/.."
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_ANALYTICS=1
cask=ixchen0123/tap/glyvox

brew untap ixchen0123/tap 2>/dev/null || true
brew tap ixchen0123/tap "$PWD"
brew install --cask "$cask"
brew style "$cask"
brew audit --cask --strict --online "$cask"

app=/Applications/glyvox.app
codesign --verify --deep --strict "$app"
codesign -dv "$app" 2>&1 | grep -x "TeamIdentifier=6U3BKTAQKF"
spctl --assess --type execute --verbose "$app"
xcrun stapler validate "$app"
[[ "$(readlink "$(brew --prefix)/bin/glyvox")" == "$app/Contents/Helpers/glyvox" ]]
"$(brew --prefix)/bin/glyvox" --version

brew uninstall --cask "$cask"
[[ ! -e "$app" && ! -L "$(brew --prefix)/bin/glyvox" ]]
