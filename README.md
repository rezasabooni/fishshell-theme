# fishshell-theme

A Gruvbox color theme for the Fish shell.

## About

Dark, high-contrast Gruvbox colors for your Fish shell.

This theme sets the Fish shell to the Gruvbox color scheme.
Gruvbox is a warm color palette for terminals.
It works well on dark backgrounds.
This theme uses dark mode with hardest contrast only.
It sets pure black background and clear foreground colors.
It also colors the output of the ls command using LS_COLORS.
No arguments are needed — run it and it applies instantly.

## Install

There are two ways to install this theme.

### Method 1: Use the install script (recommended)

Run the install script:

    ./install.sh

This checks that fish is installed, copies the theme file to your fish
functions folder, and tells you what to add to your config.fish.
It does not change any other part of your system.

You need bash to run install.sh. If you prefer fish, use:

    fish install.fish

### Method 2: Copy the file by hand

Copy the file theme_gruvbox.fish to this path:

    ~/.config/fish/functions/theme_gruvbox.fish

You can copy it with this command:

    cp theme_gruvbox.fish ~/.config/fish/functions/

## Use

After install, add this line to ~/.config/fish/config.fish:

    theme_gruvbox

Or run it once in a shell to see the result:

    fish -c 'theme_gruvbox'

The theme applies dark mode with hardest contrast. No arguments are needed.

## How it works

The theme sets the shell color palette using terminal escape codes.
It sends 24-bit RGB values to the terminal.
It also sets the LS_COLORS variable so the ls command output is colored.

## Color settings

The theme uses the Gruvbox hardest dark palette.

| Color | Hex | Usage |
|-------|-----|-------|
| Background | `#000000` | Terminal background (pure black) |
| Foreground | `#ebdb b2` | Terminal text |
| Red | `#fb4934` | Errors, deleted text |
| Green | `#b8bb26` | Added text, success |
| Yellow | `#fabd2f` | Warnings, numbers |
| Blue | `#83a598` | Keywords, statements |
| Magenta | `#d3869b` | Functions, constants |
| Cyan | `#8ec07c` | Strings, characters |
| Orange | `#fe8019` | Numbers, special |
| Gray | `#a89984` | Comments, inactive text |

![Gruvbox Dark Hardest Palette](./assets/gruvbox-palette.svg)

All 256 palette colors follow the original Gruvbox scheme by morhetz.

## Terminal sample

The theme applies colors to your terminal. Here is what `ls --color=auto` looks like:

![Terminal sample — ls output](./assets/terminal-sample.svg)

Files are colored by type: directories are blue, archives are red, images are magenta,
scripts are green, and media files are orange.

## Files in this project

- theme_gruvbox.fish — the main theme file (dark, hardest contrast)
- install.sh — the install script (bash)
- install.fish — the install script (fish)
- test.sh — the test script
- LICENSE — MIT license

## License

MIT License. See the LICENSE file for details.

## Author

Reza Sabooni — https://github.com/rezasabooni
