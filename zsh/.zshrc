export PATH="$HOME/.local/bin:${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"
source <(fzf --zsh)
eval "$(starship init zsh)"

alias ls="eza"
alias ll="eza -l"
alias cat="bat"

[ -f ~/.zshrc.local ] && source ~/.zshrc.local
