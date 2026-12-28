#!/usr/bin/env bash
set -euo pipefail

THEME="theme_gruvbox.fish"
DST="$HOME/.config/fish/functions/$THEME"

if [ ! -f "$THEME" ]; then
    echo "Error: $THEME not found in $(pwd)"
    exit 1
fi

if ! command -v fish >/dev/null 2>&1; then
    echo "Error: fish shell is not installed. Install fish first, then re-run."
    exit 1
fi

mkdir -p "$HOME/.config/fish/functions"
cp "$THEME" "$DST"

echo "Theme installed to $DST"
echo ""
echo "Add the following line to ~/.config/fish/config.fish to use it:"
echo "    theme_gruvbox dark hardest"
echo ""
echo "Or run it once in a shell to preview:"
echo "    fish -c 'theme_gruvbox dark hardest'"
