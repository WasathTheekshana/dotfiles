local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  vim.fn.system {
    'git',
    'clone',
    '--filter=blob:none',
    '--branch=stable',
    lazyrepo,
    lazypath,
  }
end ---@diagnostic disable-next-line: undefined-field
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  { import = 'plugins' },
}, {
  rocks = { enabled = false }, -- no plugin needs luarocks
  performance = {
    -- keep VS Code's runtime path (provides the `vscode` Lua module)
    rtp = { reset = not vim.g.vscode },
  },
  defaults = {
    -- Inside VS Code (vscode-neovim) only load plugins marked `vscode = true`;
    -- VS Code provides the UI, LSP, completion, git, file tree, etc.
    cond = function(plugin)
      return not vim.g.vscode or plugin.vscode == true
    end,
  },
  ui = {
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘',
      config = '🛠',
      event = '📅',
      ft = '📂',
      init = '⚙',
      keys = '🗝',
      plugin = '🔌',
      runtime = '💻',
      require = '🌙',
      source = '📄',
      start = '🚀',
      task = '📌',
      lazy = '💤 ',
    },
  },
})
