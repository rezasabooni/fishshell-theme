# fish-gruvbox-theme

A Gruvbox color theme for the Fish shell.

## About

This theme sets the Fish shell to the Gruvbox color scheme.
Gruvbox is a warm color palette for terminals.
It works with light and dark backgrounds.
It has four contrast levels: soft, medium, hard, and hardest.

## Install

There are three ways to install this theme.

### Method 1: Use the install script (recommended)

Run the install script:

    ./install.sh

This checks that Fish is installed, copies the theme file to your Fish
functions folder, and tells you what to add to your `config.fish`.
It does not change any other part of your system.

You need Bash to run `install.sh`. If you prefer Fish, use:

    fish install.fish

### Method 2: Copy the file by hand

Copy the file `theme_gruvbox.fish` to this path:

    ~/.config/fish/functions/theme_gruvbox.fish

You can copy it with this command:

    cp theme_gruvbox.fish ~/.config/fish/functions/

## Use

After install, add this line to your `~/.config/fish/config.fish`:

    theme_gruvbox dark hardest

Or run it once in a shell to see the result.

## Theme options

The theme takes two inputs.
The first input is the mode: light or dark.
The second input is the contrast: soft, medium, hard, or hardest.

Examples:

    theme_gruvbox              # dark mode, hardest contrast (default)
    theme_gruvbox dark         # dark mode, hardest contrast
    theme_gruvbox light hard   # light mode, hard contrast
    theme_gruvbox dark hardest # dark mode, hardest contrast

## How it works

The theme sets the shell color palette using terminal escape codes.
It sends 24-bit RGB values to the terminal.
It also sets the LS_COLORS variable when you use hardest contrast.
This gives color to the ls command output.

## Files in this project

- `theme_gruvbox.fish` — the main theme file
- `install.fish` — the install script (Fish)
- `install.sh` — the install script (Bash)
- `LICENSE` — MIT license

## License

MIT License. See the LICENSE file for details.
