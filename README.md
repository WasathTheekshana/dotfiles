# dotfiles

macOS setup: Neovim, tmux, zsh + Oh My Posh, Ghostty, and Terminal.app.

## New Mac setup

```sh
xcode-select --install          # git + compilers (skip if already installed)
git clone https://github.com/WasathTheekshana/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

Then open a new terminal window, and run `:Copilot auth` once inside Neovim.

`install.sh` is safe to re-run. It:

1. Installs Homebrew (if missing) and everything in `Brewfile`
2. Installs languages: Node.js + Go (Brewfile), Rust (rustup, with rust-analyzer, rustfmt, clippy), global npm packages (`typescript@5`)
3. Symlinks the configs below (existing files are moved to `~/.dotfiles-backup/<date>/`)
4. Installs TPM + tmux plugins
5. Restores Neovim plugins at the exact versions in `nvim/lazy-lock.json`
6. Runs `macos.sh` (Terminal profile, frees Ctrl+Space from the input-source shortcut)

## What's where

| Repo path                  | Linked to                                                        |
| -------------------------- | ---------------------------------------------------------------- |
| `nvim/`                    | `~/.config/nvim`                                                 |
| `tmux/tmux.conf`           | `~/.config/tmux/tmux.conf`                                       |
| `zsh/.zshrc`               | `~/.zshrc`                                                       |
| `zsh/.zshenv`              | `~/.zshenv` (loads Rust/cargo PATH for every shell)              |
| `ohmyposh/theme.omp.json`  | `~/.config/ohmyposh/theme.omp.json`                              |
| `ghostty/config.ghostty`   | `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty` |
| `vscode/settings.json`     | `~/Library/Application Support/Code/User/settings.json`          |
| `vscode/keybindings.json`  | `~/Library/Application Support/Code/User/keybindings.json`       |
| `terminal/Clear Dark.terminal` | Imported into Terminal.app by `macos.sh` (not a symlink)    |

Because the configs are symlinks, editing `~/.config/nvim/...` edits the repo
directly. Commit and push to save changes.

## Keeping it up to date

```sh
cd ~/dotfiles
brew bundle dump --force --file=Brewfile   # after installing new brew packages
git add -A && git commit -m "update" && git push
```

After changing Terminal.app settings (font, opacity, blur), re-export the profile:

```sh
defaults export com.apple.Terminal - | python3 -c 'import plistlib,sys; d=plistlib.load(sys.stdin.buffer); p=d["Window Settings"]["Clear Dark"]; p["name"]="Clear Dark"; p["type"]="Window Settings"; plistlib.dump(p, open("terminal/Clear Dark.terminal","wb"))'
```

## VS Code

VS Code runs the real Neovim config through the **vscode-neovim** extension.
Inside VS Code only `mini.nvim` (text objects, surround) loads; VS Code provides
the UI, LSP, completion and git. Leader keymaps are remapped to VS Code actions
in `nvim/lua/config/vscode.lua`.

## Key bindings cheat sheet

- tmux prefix: **Ctrl+Space**. `prefix w` builds the workspace layout, `prefix h` / `prefix "` split, `prefix r` reloads
- Ctrl+h/j/k/l moves between tmux panes and Neovim splits
- Neovim leader: **Space**
