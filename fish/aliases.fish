# ┌──────────────────────────────────────┐
# │ Navigation                           │
# └──────────────────────────────────────┘
alias ..='cd ..'
alias ...='cd ../..'
alias .3='cd ../../..'
alias .4='cd ../../../..'
alias .5='cd ../../../../..'
alias op='opencode'
alias xx='tmux'
alias hl='herdr session list'
alias ha='herdr session attach'
alias zz='yazi'
alias lg='lazygit'

# ┌──────────────────────────────────────┐
# │ File Listing                         │
# └──────────────────────────────────────┘
alias ls='eza --sort=type --no-symlinks --icons'
alias la='ls -a --icons'
alias ll='eza -lha --icons=auto --sort=name --group-directories-first'
alias ld='eza -lhD --icons=auto'
alias lt='eza --icons=auto --tree'
alias ltt='eza --tree --level=2 --long --icons --git'
alias lta='lt -a'

# ┌──────────────────────────────────────┐
# │ File Operations                      │
# └──────────────────────────────────────┘
alias mkd='mkdir -p $argv[1] && cd'
alias chx='chmod +x'
alias rr='rm -rf'
alias ff='find . -type f -name'
alias fd='find . -type d -name'
alias fdh='command fd --hidden'
alias f='find . | grep '
# ┌──────────────────────────────────────┐
# │ Editors & Config                     │
# └──────────────────────────────────────┘
alias c='clear'
alias nn='nvim'
alias n='nvim'
alias ffile='nvim ~/.config/fish/config.fish'
alias bfile='nvim ~/.bashrc'

# ┌──────────────────────────────────────┐
# │ Development                          │
# └──────────────────────────────────────┘
alias nd='npm run dev'
alias oo='opencode run'
alias open='luciole'
alias x='exit'

# ┌──────────────────────────────────────┐
# │ Git                                  │
# └──────────────────────────────────────┘
alias gits='git status'
alias ghp='gh repo create --public (basename "$PWD") --source=. --description="desc" --push'

# ┌──────────────────────────────────────┐
# │ Packages                             │
# └──────────────────────────────────────┘
alias s='paru'
alias ss='paru -Ss'
alias r='paru -Rns'
alias pac='sudo pacman -S'
alias aur='pacman -Qme'
