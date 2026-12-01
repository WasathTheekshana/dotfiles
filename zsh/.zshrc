# Homebrew
eval "$(/opt/homebrew/bin/brew shellenv)"

# VS Code `code` command
export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"

# Go binaries (gopls, dlv, ...)
export PATH="$HOME/go/bin:$PATH"

# Editor
export EDITOR="nvim"
export VISUAL="nvim"

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY HIST_IGNORE_DUPS

# Completion
autoload -Uz compinit && compinit

# Oh My Posh prompt (theme: ~/.config/ohmyposh/theme.omp.json)
eval "$(oh-my-posh init zsh --config "$HOME/.config/ohmyposh/theme.omp.json")"
