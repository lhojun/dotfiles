. $(brew --prefix asdf)/libexec/asdf.sh
source <(fzf --zsh)
eval "$(starship init zsh)"

alias ls="eza"
alias ll="eza -l"
alias cat="bat"

[ -f ~/.zshrc.local ] && source ~/.zshrc.local
