# MUSE

A Mac menu bar app: clipboard history over any app, Movie Mode for a Samsung TV, dev servers and git worktrees. This repository holds the ready builds only.

## Install

Needs a Mac with Apple Silicon. Made and tested on macOS 26. Paste into Terminal:

```sh
curl -fsSL https://raw.githubusercontent.com/Vasya564/muse-releases/main/install.sh | bash
```

MUSE is not notarized by Apple, so a copy downloaded in a browser is stopped by macOS. The command above avoids that.

## Updates

MUSE looks for a new version when it starts and every four hours, downloads it, and shows **Restart to update** in its window and its menu bar menu. Every package is signed, and MUSE installs only the ones signed with its own key.

## First use

- **⌥⌘V** opens the clipboard history over any app. The history stays on your Mac, and copies from password managers are not kept.
- **⌃⌥M** turns Movie Mode on or off, once you have picked the TV.
- Pasting and Movie Mode need one permission: System Settings › Privacy & Security › Accessibility › MUSE Mirror. macOS asks the first time.
