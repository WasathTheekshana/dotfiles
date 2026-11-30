-- nvim-treesitter `main` branch (required for Neovim 0.12).
-- Parsers are compiled with the `tree-sitter` CLI (brew install tree-sitter-cli).
local ensure_installed = { 'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'vim', 'vimdoc', 'query', 'regex' }

return {
  { -- Highlight, edit, and navigate code
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      local ts = require 'nvim-treesitter'
      ts.setup {}
      ts.install(ensure_installed)

      local no_indent = { ruby = true }
      local available = {}
      for _, lang in ipairs(ts.get_available()) do
        available[lang] = true
      end

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('treesitter-setup', { clear = true }),
        callback = function(args)
          local buf, ft = args.buf, args.match
          local lang = vim.treesitter.language.get_lang(ft) or ft

          local function start()
            if not pcall(vim.treesitter.start, buf, lang) then
              return
            end
            if not no_indent[ft] then
              vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end
          end

          if vim.treesitter.language.add(lang) then
            start()
          elseif available[lang] then
            -- auto-install missing parser, then start highlighting
            ts.install({ lang }):await(function()
              vim.schedule(function()
                if vim.api.nvim_buf_is_valid(buf) then
                  start()
                end
              end)
            end)
          end
        end,
      })
    end,
  },
}
