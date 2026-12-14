# dotfiles

macOS config managed with GNU stow. Each top-level directory is a stow package
that mirrors `$HOME`.

Machine-specific settings go in `~/.zprofile.local`, `~/.zshenv.local`,
`~/.zshrc.local`, `~/.zsh_plugins.local.txt`, `~/.gitconfig.local` and
`~/.config/ghostty/config.local`. All of them are optional, and on a work
machine they come from the private `khan` package in `~/dotfiles-private`.

## New Mac

1. Install the Xcode command line tools: `xcode-select --install`
2. Install [Homebrew](https://brew.sh).
3. Clone this repo to `~/dotfiles`.
4. Remove any `~/.zprofile`, `~/.zshrc` or `~/.gitconfig` the installers created,
   then stow:
   ```sh
   cd ~/dotfiles
   /opt/homebrew/bin/brew install stow
   /opt/homebrew/bin/stow zsh git bin ghostty helix homebrew lazygit starship yazi zellij
   ```
5. Set your git email in `~/.gitconfig.local`:
   ```ini
   [user]
   	email = you@example.com
   ```
6. Sign in to the App Store (the Brewfile has `mas` entries), then:
   ```sh
   brew bundle --file ~/.config/homebrew/Brewfile
   ```
7. Open a new terminal, then install the yazi plugins: `ya pkg install`
8. Apply macOS settings: `./apply-macos-settings.sh` (Touch ID for sudo is
   only enabled on Macs with a built-in sensor).

### Work machine

Also clone `dotfiles-private` to `~/dotfiles-private` and run `stow khan`
(plus `stow claude` for Claude Code's config). Its Brewfile replaces this one,
so skip `homebrew` in step 4.

Ghostty then opens the `hub` session (`zellij/.config/zellij/layouts/hub.kdl`)
instead of plain zellij. Its tools come from the private Brewfile, plus:

```sh
gh extension install dlvhdr/gh-dash
acli jira auth login --web
```
