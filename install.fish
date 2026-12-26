#!/usr/bin/fish

set -l src "$PWD/theme_gruvbox.fish"
set -l dst "$HOME/.config/fish/functions/theme_gruvbox.fish"

if not test -f "$src"
    echo "Source file not found: $src"
    exit 1
end

mkdir -p "$HOME/.config/fish/functions"

cp "$src" "$dst"
echo "Theme installed to $dst"
echo "Add 'theme_gruvbox dark hardest' to ~/.config/fish/config.fish to use it"
