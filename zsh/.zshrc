# Plugins
source $(brew --prefix)/opt/antidote/share/antidote/antidote.zsh
zstyle ':antidote:bundle' use-friendly-names 'yes'
antidote load
# Machine-specific plugins (e.g. work completions), loaded before compinit.
if [ -s ~/.zsh_plugins.local.txt ]; then
    antidote load ~/.zsh_plugins.local.txt
fi
autoload -Uz compinit && compinit

# Prompt
eval "$(starship init zsh)"

alias unstow="stow -D"

if [ -s ~/.zshrc.local ]; then
    source ~/.zshrc.local
fi

# fzf (Ctrl+R history, Ctrl+T files, Alt+C cd) and zoxide (z / zi)
source <(fzf --zsh)
eval "$(zoxide init zsh)"
