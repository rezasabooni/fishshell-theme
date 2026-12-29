#!/usr/bin/fish

set -l theme_file "theme_gruvbox.fish"
set -l install_dir "$HOME/.config/fish/functions"

if not test -f "$theme_file"
    echo "Error: $theme_file not found in $PWD"
    exit 1
end

if not command -v fish >/dev/null 2>&1
    echo "Error: fish shell is not installed."
    echo "Install fish first, then run this script again."
    exit 1
end

mkdir -p "$install_dir"
cp "$theme_file" "$install_dir/$theme_file"

echo "Theme installed to $install_dir/$theme_file"
echo ""
echo "Add this line to ~/.config/fish/config.fish:"
echo "    theme_gruvbox"
echo ""
echo "Or run it once to see the result:"
echo "    fish -c 'theme_gruvbox'"
