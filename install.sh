#!/bin/bash
# Installs the latest MUSE into ~/Applications (or replaces the one there) and opens it.
set -euo pipefail
[ "$(uname -s)" = Darwin ] && [ "$(uname -m)" = arm64 ] || { echo "MUSE needs a Mac with Apple Silicon."; exit 1; }
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
echo "Downloading MUSE…"
curl -fL --progress-bar -o "$tmp/muse.tar.gz" https://github.com/Vasya564/muse-releases/releases/latest/download/MUSE.app.tar.gz
tar -xzf "$tmp/muse.tar.gz" -C "$tmp"
codesign --verify --deep --strict "$tmp/MUSE.app"
app="$HOME/Applications/MUSE.app"
if pgrep -qf "$app/Contents/MacOS/"; then
  osascript -e 'tell application id "app.muse.desktop" to quit' >/dev/null 2>&1 || true
  for _ in $(seq 50); do pgrep -qf "$app/Contents/MacOS/" || break; sleep 0.1; done
  if pgrep -qf "$app/Contents/MacOS/"; then echo "Quit MUSE first (its menu bar icon › Quit MUSE), then run this again."; exit 1; fi
fi
mkdir -p "$HOME/Applications"
rm -rf "$app"
mv "$tmp/MUSE.app" "$app"
open "$app"
echo "MUSE is in $app. From now on it updates itself."
