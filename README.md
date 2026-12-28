# fish-gruvbox-theme

A Gruvbox color theme for the Fish shell — dark mode, hardest contrast only.

## About

This theme sets the Fish shell to the Gruvbox color scheme.
Gruvbox is a warm color palette for terminals.
This theme uses dark mode with hardest contrast only.

### Changes from original Gruvbox

Original Gruvbox settings:

| Setting | Original Dark | Original Hardest |
|---------|---------------|------------------|
| Background | `#282828` | `#000000` |
| Foreground | `#ebdbb2` | `#ebdbb2` |

Changes made to reach hardest:

| Setting | Original | This theme |
|---------|----------|------------|
| Mode | light / dark | dark only |
| Contrast | soft / medium / hard / hardest | hardest only |
| Arguments | required | none |

Source: original Gruvbox palette (morhetz) and hermes-gruvbox-theme skins.


## Install

There are two ways to install this theme.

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

    theme_gruvbox

Or run it once in a shell to see the result:

    fish -c 'theme_gruvbox'

The theme applies dark mode with hardest contrast. No arguments are needed.

## How it works

The theme sets the shell color palette using terminal escape codes.
It sends 24-bit RGB values to the terminal.
It also sets the LS_COLORS variable so the `ls` command output is colored.

## Files in this project

- `theme_gruvbox.fish` — the main theme file (dark, hardest contrast)
- `install.fish` — the install script (Fish)
- `install.sh` — the install script (Bash)
- `LICENSE` — MIT license

## License

MIT License. See the LICENSE file for details.
