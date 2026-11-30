return {
  'sindrets/diffview.nvim',
  cmd = { 'DiffviewOpen', 'DiffviewFileHistory', 'DiffviewClose', 'DiffviewToggleFiles', 'DiffviewFocusFiles' },
  config = function()
    local actions = require 'diffview.actions'
    require('diffview').setup {
      diff_binaries = false, -- Show diffs for binaries
      enhanced_diff_hl = true, -- See ':h diffview-config-enhanced_diff_hl'
      use_icons = true, -- Requires nvim-web-devicons
      icons = { -- Only applies when use_icons is true.
        folder_closed = '',
        folder_open = '',
      },
      signs = {
        fold_closed = '',
        fold_open = '',
      },
      view = {
        default = {
          layout = 'diff2_horizontal',
        },
      },
      file_panel = {
        win_config = {
          position = 'left',
          width = 35,
        },
      },
      keymaps = {
        view = {
          { 'n', '<tab>', actions.toggle_files, { desc = 'Toggle the file panel' } },
          { 'n', 'q', actions.close, { desc = 'Close' } },
        },
        file_panel = {
          { 'n', 'j', actions.next_entry, { desc = 'Next entry' } },
          { 'n', 'k', actions.prev_entry, { desc = 'Previous entry' } },
          { 'n', '<cr>', actions.select_entry, { desc = 'Open diff for entry' } },
          { 'n', 'o', actions.select_entry, { desc = 'Open diff for entry' } },
          { 'n', 'R', actions.refresh_files, { desc = 'Refresh files' } },
          { 'n', '<tab>', actions.toggle_files, { desc = 'Toggle the file panel' } },
          { 'n', 'q', actions.close, { desc = 'Close' } },
        },
        file_history_panel = {
          { 'n', 'g!', actions.options, { desc = 'Options' } },
          { 'n', '<C-A-d>', actions.open_in_diffview, { desc = 'Open in diffview' } },
          { 'n', 'y', actions.copy_hash, { desc = 'Copy commit hash' } },
          { 'n', 'zR', actions.open_all_folds, { desc = 'Expand all folds' } },
          { 'n', 'zM', actions.close_all_folds, { desc = 'Collapse all folds' } },
          { 'n', 'j', actions.next_entry, { desc = 'Next entry' } },
          { 'n', 'k', actions.prev_entry, { desc = 'Previous entry' } },
          { 'n', '<cr>', actions.select_entry, { desc = 'Open diff for entry' } },
          { 'n', 'o', actions.select_entry, { desc = 'Open diff for entry' } },
          { 'n', '<tab>', actions.toggle_files, { desc = 'Toggle the file panel' } },
          { 'n', 'q', actions.close, { desc = 'Close' } },
        },
        option_panel = {
          { 'n', '<tab>', actions.select_entry, { desc = 'Change option' } },
          { 'n', 'q', actions.close, { desc = 'Close' } },
        },
      },
    }
  end,
}
