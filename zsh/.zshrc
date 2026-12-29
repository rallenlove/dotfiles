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

# A shell that starts in a floating zellij pane is the scratch shell (Cmd+i f):
# name the pane so its frame doesn't read "sh". Backgrounded, so startup
# doesn't wait on zellij.
if [[ -n $ZELLIJ_PANE_ID ]]; then
    {
        zellij action list-panes -j 2>/dev/null |
            jq -e --argjson id "$ZELLIJ_PANE_ID" \
                'any(.[]; .id == $id and (.is_plugin | not) and .is_floating)' >/dev/null &&
            zellij action rename-pane -p "terminal_$ZELLIJ_PANE_ID" scratch
    } &!
fi
