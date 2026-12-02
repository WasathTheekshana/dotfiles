#!/usr/bin/env bash
# Set up this Mac from the dotfiles repo. Safe to run more than once.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

info() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }

# link <source in repo> <target in $HOME>
link() {
  local src="$DOTFILES/$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    return # already linked
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mkdir -p "$BACKUP"
    mv "$dst" "$BACKUP/"
    info "Backed up existing $dst -> $BACKUP/"
  fi
  ln -s "$src" "$dst"
  info "Linked $dst -> $src"
}

# 1. Homebrew
if ! command -v brew >/dev/null 2>&1; then
  info "Installing Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

# 2. Packages, apps, fonts
if [ ! -d "/Applications/Visual Studio Code.app" ]; then
  info "Installing VS Code"
  brew install --cask visual-studio-code
fi
# `code` command for every shell (same as VS Code's "Install 'code' command in PATH")
ln -sf "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" /opt/homebrew/bin/code
info "Installing Brewfile packages"
brew bundle --file="$DOTFILES/Brewfile"

# 3. Languages
# Node.js and Go come from the Brewfile. Global npm packages:
# (TypeScript 5: v7+ has no tsserver.js for typescript-tools)
info "Installing global npm packages"
npm install -g typescript@5

# Rust via rustup (official installer; PATH is set by zsh/.zshenv)
if [ ! -x "$HOME/.cargo/bin/rustup" ]; then
  info "Installing Rust (rustup)"
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path
fi
. "$HOME/.cargo/env"
rustup default stable >/dev/null
rustup component add rust-analyzer rustfmt clippy >/dev/null

# 4. Symlinks
info "Linking config files"
link nvim                    "$HOME/.config/nvim"
link tmux/tmux.conf          "$HOME/.config/tmux/tmux.conf"
link zsh/.zshrc              "$HOME/.zshrc"
link zsh/.zshenv             "$HOME/.zshenv"
link ohmyposh/theme.omp.json "$HOME/.config/ohmyposh/theme.omp.json"
link ghostty/config.ghostty  "$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"
link vscode/settings.json    "$HOME/Library/Application Support/Code/User/settings.json"
link vscode/keybindings.json "$HOME/Library/Application Support/Code/User/keybindings.json"

# 5. tmux plugins
if [ ! -d "$HOME/.config/tmux/plugins/tpm" ]; then
  info "Installing TPM"
  git clone --depth 1 https://github.com/tmux-plugins/tpm "$HOME/.config/tmux/plugins/tpm"
fi
info "Installing tmux plugins"
"$HOME/.config/tmux/plugins/tpm/bin/install_plugins" >/dev/null

# 6. Neovim plugins (restores exact versions from lazy-lock.json)
info "Installing Neovim plugins"
nvim --headless "+Lazy! restore" +qa

# 7. macOS settings (Terminal profile, Ctrl+Space shortcut)
"$DOTFILES/macos.sh"

info "Done! Open a new terminal window (or run: exec zsh)."
info "In Neovim, run :Copilot auth once to sign in to GitHub Copilot."
