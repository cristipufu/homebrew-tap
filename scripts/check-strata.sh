#!/usr/bin/env bash
# Validate and install in a disposable app directory on a fresh macOS runner.
set -euo pipefail
cd "$(dirname "$0")/.."

tap="$(brew --repository)/Library/Taps/cristipufu/homebrew-tap"
mkdir -p "$(dirname "$tap")"
if [[ ! -e "$tap" ]]; then ln -s "$PWD" "$tap"; fi
if [[ "$(cd "$tap" && pwd -P)" != "$(pwd -P)" ]]; then
  echo "The installed tap must refer to this checkout." >&2
  exit 1
fi

export HOMEBREW_NO_AUTO_UPDATE=1
export HOMEBREW_NO_INSTALL_CLEANUP=1
export HOMEBREW_NO_AUTOREMOVE=1
export HOMEBREW_NO_ASK=1
if brew command trust >/dev/null 2>&1; then
  brew trust --cask cristipufu/tap/strata-files
fi
# Existing tap users can keep the fully qualified install command.
brew info --cask --json=v2 cristipufu/tap/strata | python3 -c '
import json, sys
if [c["token"] for c in json.load(sys.stdin)["casks"]] != ["strata-files"]:
    sys.exit("The previous cask name did not resolve to strata-files")
'
brew style --cask cristipufu/tap/strata-files
brew audit --cask --online cristipufu/tap/strata-files
appdir="${RUNNER_TEMP:?}/strata-apps"
brew install --cask --appdir "$appdir" cristipufu/tap/strata-files
if grep -Fqx '  app "Strata Files.app"' Casks/strata-files.rb; then
  app="$appdir/Strata Files.app"
  command_name=stratafiles
else
  app="$appdir/Strata.app"
  command_name=strata
fi
link="$(brew --prefix)/bin/$command_name"
[[ "$link" -ef "$app/Contents/Helpers/$command_name" ]]
[[ "$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$app/Contents/Info.plist")" == dev.strata.app ]]
"$link" --help
brew uninstall --cask cristipufu/tap/strata-files
[[ ! -e "$app" && ! -L "$link" ]]
