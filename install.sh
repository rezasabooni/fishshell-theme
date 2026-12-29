#!/usr/bin/env bash
set -euo pipefail

THEME_FILE="theme_gruvbox.fish"
INSTALL_DIR="$HOME/.config/fish/functions"

if [ ! -f "$THEME_FILE" ]; then
    echo "Error: $THEME_FILE not found in $(pwd)"
    exit 1
fi

if ! command -v fish >/dev/null 2>&1; then
    echo "Error: fish shell is not installed."
    echo "Install fish first, then run this script again."
    exit 1
fi

mkdir -p "$INSTALL_DIR"
cp "$THEME_FILE" "$INSTALL_DIR/$THEME_FILE"

echo "Theme installed to $INSTALL_DIR/$THEME_FILE"
echo ""
echo "Add this line to ~/.config/fish/config.fish:"
echo "    theme_gruvbox"
echo ""
echo "Or run it once to see the result:"
echo "    fish -c 'theme_gruvbox'"
