-- Options (incl. mapleader) must be set before lazy.nvim loads plugins
require 'config.options'
require 'config.lazy'
require 'config.keymaps'
require 'config.autocmds'

-- Extra keymaps when running inside VS Code (vscode-neovim extension)
if vim.g.vscode then
  require 'config.vscode'
end
