# defaults
export EDITOR=nvim
export VISUAL=nvim
export TERMINAL=kitty
export BROWSER=chromium
export PAGER=less
export MANPAGER=less

# oh-my-zsh
export ZSH=/usr/share/oh-my-zsh
export ZSH_CUSTOM="$HOME/.config/oh-my-zsh"

export ZSH_THEME=theme

plugins=(git)

source "$ZSH/oh-my-zsh.sh"

# git
alias gl="git log --oneline --graph --decorate"
alias gad="git add --all"
alias gcm="git commit -m"
alias gcms="git commit -S -m"
alias gph="git push"
alias gpl="git pull"
alias gcl="git clone"
alias gin="git init"

alias gst="git status"
alias glg="git log -n 5"
alias glgr="git reflog"
alias gdf="git diff"

alias gbr="git branch"
alias gsw="git switch"
alias gch="git checkout"
alias gra="git remote add origin git@github.com:"
alias grs="git remote set-url origin git@github.com:"
alias gan="git commit --amend --no-edit"
alias gaa="gad && gan"
alias gpo='git push origin $(git rev-parse --abbrev-ref HEAD)'
alias gupdatef="gaa && gpo -f"

# ricing
alias dots='git -C "$HOME/.dotfiles"'
alias cfz='nvim ~/.dotfiles/home/.zshrc && source ~/.zshrc'
alias cfn='nvim ~/.dotfiles/home/.config/nvim'
alias cfi='nvim ~/.dotfiles/home/.config/i3'

# xclip
alias xclipc='xclip -selection clipboard -i'
alias xclipp='xclip -selection clipboard -o'

# fzf
alias cf='cd_fzf'
alias of='open_fzf'
alias f='edit_fzf'

cd_fzf() {
  local DIR="${1:-.}"
  local TARGET
  TARGET=$(find "$DIR" -type d -printf '%P\n' | fzf) || return 1
  cd "$DIR/$TARGET"
}

open_fzf() {
  local DIR="${1:-.}"
  local FILE
  FILE=$(rg --files --hidden "$DIR" | fzf \
    --preview="xdg-prog {}" \
    --bind="ctrl-space:toggle-preview" \
    --preview-window=up,15%) || return 1

  xdg-open "$FILE" &> /dev/null
}

edit_fzf() {
  local DIR="${1:-.}"
  local SUDO="$([ "$(stat -c %U "$DIR")" = "root" ] && echo 'sudo' || echo '')"
  local EDITOR="$([ "$SUDO" = "sudo" ] && echo 'sudoedit' || echo "${EDITOR:-vi}")"
  local FILE

  FILE=$($SUDO rg --files --hidden "$DIR" | $SUDO fzf \
    --preview="bat {}" \
    --bind="ctrl-space:toggle-preview" \
    --preview-window=:hidden) || return 1

  ${EDITOR} "$FILE"
}

source /usr/share/fzf/key-bindings.zsh
source /usr/share/fzf/completion.zsh

# tweaks
alias nv="nvim"
alias l="ls -l"
alias la="ls -alF"
alias c="clear"

alias help="cat ~/.zshrc | less"

alias logout='i3-msg exit'
alias icat="kitten icat"

alias disks="lsblk"
alias size='du -sh --'

alias ..="cd .."
alias ....="cd ../.."
alias ......="cd ../../.."
alias ........="cd ../../../.."

batteries() {
  local d

  for d in /sys/class/power_supply/*; do
    [[ -f "$d/capacity_level" ]] || continue

    local CAP=$(cat "$d/capacity_level")
    local DEVICE=$(cat "$d/model_name")

    echo "$DEVICE: $CAP"
  done
}

export CRYPTOGRAPHY_OPENSSL_NO_LEGACY=1

typeset -U path PATH

# vim mode
bindkey -v
KEYTIMEOUT=10

# history
HISTSIZE=100000
SAVEHIST=100000

setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS

# custom scripts path
export PATH=$PATH:~/.local/bin

# bun
export BUN_INSTALL="$HOME/.bun"

[ -d "$BUN_INSTALL/bin" ] && export PATH="$BUN_INSTALL/bin:$PATH"
[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"

# Rust
export PATH="$HOME/.cargo/bin:$PATH"

# Nim
export PATH="$HOME/.nimble/bin:$PATH"

# Haskell
export PATH="$HOME/.ghcup/bin:$PATH"

# local overrides
[[ -r ~/.zshrc.local ]] && source ~/.zshrc.local

# zsh plugins
source "$ZSH/plugins/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh"
source "$ZSH/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.plugin.zsh"
