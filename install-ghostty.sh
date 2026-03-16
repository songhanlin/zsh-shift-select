#!/bin/bash
# Install Ghostty keybindings for zsh-shift-select

GHOSTTY_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/ghostty/config"
PLUGIN_DIR="$(cd "$(dirname "$0")" && pwd)"
MARKER="# zsh-shift-select: Ghostty keybindings"

if [ ! -f "$GHOSTTY_CONFIG" ]; then
  echo "Ghostty config not found at $GHOSTTY_CONFIG"
  exit 1
fi

if grep -q "$MARKER" "$GHOSTTY_CONFIG" 2>/dev/null; then
  echo "Already installed."
  exit 0
fi

echo "" >> "$GHOSTTY_CONFIG"
cat "$PLUGIN_DIR/ghostty.config" >> "$GHOSTTY_CONFIG"
echo "Done. Restart Ghostty to apply."
