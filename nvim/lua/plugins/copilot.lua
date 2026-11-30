return {
  'zbirenbaum/copilot.lua',
  name = 'copilot',
  config = function()
    require('copilot').setup {
      panel = {
        enabled = true,
        auto_refresh = true,
        keymap = {
          jump_prev = '[[',
          jump_next = ']]',
          accept = '<CR>', -- Enter (inside the panel) to accept
          refresh = 'gr',
          open = '<M-p>', -- Alt+p to open the suggestions panel
        },
        layout = {
          position = 'bottom', -- | top | left | right
          ratio = 0.4,
        },
      },
      suggestion = {
        enabled = true,
        auto_trigger = true,
        debounce = 75,
        keymap = {
          accept = '<M-CR>', -- Alt+Enter to accept the suggestion
          accept_word = '<M-S-Tab>', -- Alt+Shift+Tab to accept the word suggestion
          accept_line = '<C-CR>', -- Ctrl+Enter to accept the line suggestion
          next = '<M-]>',
          prev = '<M-[>',
          dismiss = '<C-]>',
        },
      },
      filetypes = {
        yaml = false,
        markdown = false,
        help = false,
        gitcommit = false,
        gitrebase = false,
        hgcommit = false,
        svn = false,
        cvs = false,
        ['.'] = false,
      },
      copilot_node_command = 'node', -- Node.js version must be > 18.x
      server_opts_overrides = {},
    }
  end,
}
