# zsh

A simple, fast Zsh setup with Powerlevel10k and fzf. Made for Debian 13.

## Features

- Two-line Powerlevel10k prompt with git status, and a transient prompt to keep history clean
- Plugin management with [zinit](https://github.com/zdharma-continuum/zinit), installed automatically on first run
- Syntax highlighting, autosuggestions and extra completions
- Fuzzy Tab completion (fzf-tab) and file previews
- Smarter `cd` with zoxide
- Lazy-loaded plugins for a fast start
- Auto-cd, command typo fixes, archive extraction and Git helpers
- Reminders when an alias exists for what you typed

## Install

**1. Install the packages**

```bash
sudo apt update
sudo apt install zsh git fzf zoxide eza bat neovim chafa unzip 7zip xz-utils zstd file command-not-found
sudo apt update
```

Install a [Nerd Font](https://www.nerdfonts.com/) (JetBrainsMono Nerd Font works well) and select it in your terminal.

**2. Copy the config**

This replaces your current config, so back it up first.

```bash
git clone https://github.com/6aru/zsh.git
cd zsh
[ -f ~/.zshrc ] && cp ~/.zshrc ~/.zshrc.bak
[ -f ~/.p10k.zsh ] && cp ~/.p10k.zsh ~/.p10k.zsh.bak
cp .zshrc .p10k.zsh ~/
```

**3. Make Zsh your default shell**

```bash
chsh -s "$(which zsh)"
```

Log out and back in. Plugins download on the first start.

## Keys

| Key | Action |
|---|---|
| `Tab` | Fuzzy completion |
| `→` | Accept suggestion |
| `Ctrl+T` | Find a file, with preview |
| `Ctrl+R` | Search history |
| `Alt+C` | Jump into a folder |
| `Ctrl+P` / `Ctrl+N` | Search history by what you typed |
| `Alt+W` | Cut the selected region |
| `Esc Esc` | Add `sudo` to the command |

## Commands

| Command | Does |
|---|---|
| `ls`, `ll`, `la`, `lt` | List files with icons (`lt` is a tree) |
| `cd <name>` | Jump to a folder you have visited |
| `cdi` | Pick a visited folder from a list |
| `cat <file>` | View a file in a scrollable viewer |
| `vim` | Opens Neovim |
| `bat` | Runs `batcat` |
| `update` | `apt update` and `apt upgrade` |
| `<folder>` | Enter a folder without typing `cd` |
| `extract <file>` | Unpack an archive (`.rar` needs `unrar`) |
| `fbr` | Switch Git branch |
| `flog` | Browse Git commits |
| `fadd` | Pick files to stage |
| `c` | Clear the screen |
| `..`, `...`, `....` | Go up one, two or three folders |

Git aliases such as `gst`, `gco` and `gp` come from the Oh My Zsh git plugin.

## Customize

- Change the prompt: run `p10k configure`
- Edit shell settings: `~/.zshrc`
