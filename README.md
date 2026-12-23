# MUSE

A Mac menu bar app: clipboard history over any app, Movie Mode for a Samsung TV, dev servers and git worktrees. This repository holds the ready builds only.

## Install

**[Download MUSE.dmg](https://github.com/Vasya564/muse-releases/releases/latest/download/MUSE.dmg)** (a Mac with Apple Silicon; made and tested on macOS 26)

1. Open the file and drag MUSE to Applications.
2. Open MUSE from Applications. MUSE is not notarized by Apple, so macOS will not open it the first time: press **Done**.
3. Open System Settings › Privacy & Security, scroll down and press **Open Anyway**. This is needed only once; updates do not ask again.

## Updates

MUSE looks for a new version when it starts and every four hours, downloads it, and shows **Restart to update** in its window and its menu bar menu. Every package is signed, and MUSE installs only the ones signed with its own key.

## First use

- **⌥⌘V** opens the clipboard history over any app. The history stays on your Mac, and copies from password managers are not kept.
- **⌃⌥M** turns Movie Mode on or off, once you have picked the TV.
- Pasting and Movie Mode need one permission: System Settings › Privacy & Security › Accessibility › MUSE Mirror. macOS asks the first time.
