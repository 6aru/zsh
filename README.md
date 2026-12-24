<div align="center">

# zsh

**Minimal. Fast. Fuzzy.**

Powerlevel10k · zinit · fzf · zoxide · eza

</div>

---

### Install

```bash
sudo apt update
sudo apt install zsh git fzf zoxide eza bat neovim chafa unzip 7zip xz-utils zstd file command-not-found
sudo apt update

git clone https://github.com/6aru/zsh.git && cd zsh
[ -f ~/.zshrc ] && cp ~/.zshrc ~/.zshrc.bak
[ -f ~/.p10k.zsh ] && cp ~/.p10k.zsh ~/.p10k.zsh.bak
cp .zshrc .p10k.zsh ~/
chsh -s "$(which zsh)"
```

Use a [Nerd Font](https://www.nerdfonts.com/), then log out and back in.

### Keys

| | |
|:--|:--|
| `Tab` | fuzzy completion |
| `→` | accept suggestion |
| `Ctrl` `T` | find files |
| `Ctrl` `R` | search history |
| `Alt` `C` | jump to folder |
| `Esc` `Esc` | add `sudo` |

### Commands

| | |
|:--|:--|
| `cd` · `cdi` | smart jump · pick a folder |
| `ls` `ll` `la` `lt` | list · tree |
| `cat` | view a file |
| `extract` | unpack archives (`.rar` needs `unrar`) |
| `fbr` · `flog` · `fadd` | switch · browse · stage |
| `update` | upgrade packages |

---

<div align="center">
<sub>Made for Debian 13</sub>
</div>
