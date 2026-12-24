<div align="center">

![ZSH Stack](https://img.shields.io/badge/Minimal%20%C2%B7%20Fast%20%C2%B7%20Fuzzy%20%C2%B7%20Powerlevel10k%20%C2%B7%20zinit%20%C2%B7%20fzf%20%C2%B7%20zoxide%20%C2%B7%20eza-000000?style=for-the-badge&labelColor=000000&color=ffffff)
![Preview](https://github.com/user-attachments/assets/bdb3da8e-839a-44a9-b167-8160fa104460)

![GitHub stars](https://img.shields.io/github/stars/6aru/zsh-starter?style=for-the-badge&labelColor=000000&color=ffffff)
![Zsh](https://img.shields.io/badge/ZSH-Stable-black?style=for-the-badge&labelColor=000000&color=ffffff)  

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

```text
Tab        fuzzy completion
→          accept suggestion
Ctrl T     find files
Ctrl R     search history
Alt C      jump to folder
Esc Esc    add sudo
```

### Commands

```text
cd  cdi            smart jump, pick a folder
ls  ll  la  lt     list, tree
cat                view a file
extract            unpack archives (.rar needs unrar)
fbr  flog  fadd    git: switch, browse, stage
update             upgrade packages
```

---

<div align="center">
<sub>Made for Debian 13</sub>
</div>
