
# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Set the directory we want to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source/Load zinit
source "${ZINIT_HOME}/zinit.zsh"

# Add in Powerlevel10k
zinit ice depth=1; zinit light romkatv/powerlevel10k

# Keymap first, so plugin keybindings land in it
bindkey -e

# Completions must be on fpath before compinit
zinit light zsh-users/zsh-completions

# compinit: full check once a day, cached otherwise
autoload -Uz compinit
zdump_fresh=(~/.zcompdump(Nmh-24))
if (( $#zdump_fresh )); then
    compinit -C
else
    compinit
    touch ~/.zcompdump
fi
unset zdump_fresh
zinit cdreplay -q

# Lazy-loaded after the first prompt. Order matters:
# fzf-tab first, syntax highlighting last
zinit wait lucid for \
    Aloxaf/fzf-tab \
    OMZL::git.zsh \
    OMZP::git \
    OMZP::sudo \
    OMZP::command-not-found \
    MichaelAquilina/zsh-you-should-use \
    atload'_zsh_autosuggest_start' zsh-users/zsh-autosuggestions \
    zsh-users/zsh-syntax-highlighting

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Keybindings
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region

# History
HISTSIZE=100000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Auto-cd and command typo fixes
setopt autocd
setopt correct

# Completion styling
eval "$(dircolors -b)"
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# Aliases
alias ls='eza --icons'
alias vim='nvim'
alias c='clear'
alias ll='eza -lah --icons --git'
alias la='eza -a --icons'
alias lt='eza --tree --level=2 --icons'
alias grep='grep --color=auto'
alias update='sudo apt update && sudo apt upgrade'
alias mkdir='mkdir -pv'
alias bat='batcat'
alias df='df -h'
alias free='free -h'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

#BATCAT ColorScheme
export BAT_THEME="ansi"

#Better preview
export FZF_DEFAULT_OPTS="
--height=40%
--layout=reverse
--border
--preview '
if [ -d {} ]; then
    eza --tree --level=2 --icons {}
elif file --mime-type -b {} | grep -q zip; then
    unzip -l {}
elif file --mime-type -b {} | grep -q image; then
    chafa --symbols=block --size=40x20 {}
else
    batcat --color=always --style=numbers --line-range=:500 {}
fi
'
--preview-window=right:65%:wrap
"

# Better Ctrl+T
export FZF_CTRL_T_OPTS="
--preview '
if [ -d {} ]; then
    eza --tree --level=2 --icons {}
elif file --mime-type -b {} | grep -q zip; then
    unzip -Z1 {} | head -200
elif file --mime-type -b {} | grep -q image; then
    chafa --symbols=block --size=40x20 {}
else
    batcat --color=always --style=numbers --line-range=:500 {}
fi
'
--preview-window=right:65%:wrap
"

# Better Ctrl+R
export FZF_CTRL_R_OPTS="
--border
--preview-window=hidden
"

# Better Alt+C
export FZF_ALT_C_OPTS="
--preview 'eza --tree --level=3 --icons {}'
--preview-window=right:65%:wrap
"

#Batcat+FZF via cat function 
cat() {
    batcat --color=always --paging=never "$1" |
    fzf \
        --ansi \
        --no-sort \
        --layout=reverse \
        --height=100% \
        --border \
        --prompt="Viewing > " \
        --preview='' \
        --disabled
}


# Extract any archive: extract file.tar.gz
extract() {
    [[ -f $1 ]] || { echo "Usage: extract <archive>"; return 1; }
    case ${1:l} in
        *.tar|*.tar.*|*.tgz|*.tbz2|*.txz|*.tzst) tar -xf "$1" ;;
        *.zip) unzip "$1" ;;
        *.7z)  7z x "$1" ;;
        *.rar) unrar x "$1" ;;
        *.gz)  gunzip -k "$1" ;;
        *.bz2) bunzip2 -k "$1" ;;
        *.xz)  unxz -k "$1" ;;
        *.zst) unzstd "$1" ;;
        *) echo "extract: unsupported format: $1"; return 1 ;;
    esac
}

# Git + fzf helpers
# fbr: switch branch
fbr() {
    local branch
    git rev-parse --git-dir >/dev/null || return
    branch=$(git for-each-ref --sort=-committerdate --format='%(refname:short)' refs/heads |
        fzf --preview 'git log --oneline --color=always -20 {}') || return
    git switch "$branch"
}

# flog: browse commits, Enter opens one
flog() {
    git rev-parse --git-dir >/dev/null || return
    git log --oneline --color=always |
        fzf --ansi --no-sort \
            --preview 'git show --stat --patch --color=always {1}' \
            --bind 'enter:execute(git show --color=always {1} | less -R)'
}

# fadd: pick files to stage (Tab selects several)
fadd() {
    git rev-parse --git-dir >/dev/null || return
    git ls-files -z -m -o --exclude-standard |
        fzf --read0 --print0 --multi \
            --preview 'if git ls-files --error-unmatch -- {} >/dev/null 2>&1; then git diff --color=always -- {}; else batcat --color=always {}; fi' |
        xargs -0 -r git add --
    git status --short
}

# Shell integrations
eval "$(fzf --zsh)"
eval "$(zoxide init --cmd cd zsh)"

