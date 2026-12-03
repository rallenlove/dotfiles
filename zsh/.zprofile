eval "$(/opt/homebrew/bin/brew shellenv)"

# Personal scripts (wt, open-in-hx, ...) and `uv tool` installs.
export PATH="$HOME/.local/bin:$PATH"

if [ -s ~/.zprofile.local ]; then
    source ~/.zprofile.local
fi
