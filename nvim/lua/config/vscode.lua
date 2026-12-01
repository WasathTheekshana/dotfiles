-- Keymaps used only inside VS Code (vscode-neovim).
-- Same keys as the normal Neovim config, mapped to the matching VS Code actions.
-- Resolved on first use, so startup never fails if the module loads late.
local vscode = setmetatable({}, {
  __index = function(_, k)
    return require('vscode')[k]
  end,
})

local function map(mode, lhs, action, desc, opts)
  vim.keymap.set(mode, lhs, function()
    vscode.action(action, opts)
  end, { desc = desc, silent = true })
end

-- Telescope equivalents ------------------------------------------------------
map('n', '<leader>p', 'workbench.action.quickOpen', 'Find files')
map('n', '<leader>sg', 'workbench.action.findInFiles', 'Search by grep', {
  args = { query = '' }, -- start with an empty search, like Telescope live_grep
})
-- no args: VS Code seeds the search with the word under the cursor
map('n', '<leader>sw', 'workbench.action.findInFiles', 'Search current word')
map('n', '<leader>s/', 'workbench.action.findInFiles', 'Search in open files', {
  args = { onlyOpenEditors = true },
})
map('n', '<leader>sr', 'workbench.view.search', 'Search resume')
map('n', '<leader>sd', 'workbench.actions.view.problems', 'Search diagnostics')
map('n', '<leader>sk', 'workbench.action.openGlobalKeybindings', 'Search keymaps')
map('n', '<leader>sh', 'workbench.action.showCommands', 'Search help / commands')
map('n', '<leader>ss', 'workbench.action.showCommands', 'Search select (command palette)')
map('n', '<leader>s.', 'workbench.action.openRecent', 'Recent files')
map('n', '<leader><leader>', 'workbench.action.showAllEditors', 'Find open buffers')
map('n', '<leader>/', 'actions.find', 'Search in current buffer')
map('n', '<leader>sn', 'workbench.action.openSettingsJson', 'Search editor settings')

-- File explorer (neo-tree equivalents) --------------------------------------
map('n', '<leader>ew', 'workbench.files.action.focusFilesExplorer', 'File explorer')
map('n', '<leader><tab>', 'workbench.action.toggleSidebarVisibility', 'Toggle file explorer')

-- LSP ------------------------------------------------------------------------
map('n', 'gd', 'editor.action.revealDefinition', 'Goto definition')
map('n', 'gr', 'editor.action.goToReferences', 'Goto references')
map('n', 'gI', 'editor.action.goToImplementation', 'Goto implementation')
map('n', 'gD', 'editor.action.revealDeclaration', 'Goto declaration')
map('n', 'K', 'editor.action.showHover', 'Hover documentation')
map('n', '<leader>D', 'editor.action.goToTypeDefinition', 'Type definition')
map('n', '<leader>ds', 'workbench.action.gotoSymbol', 'Document symbols')
map('n', '<leader>ws', 'workbench.action.showAllSymbols', 'Workspace symbols')
map('n', '<leader>rn', 'editor.action.rename', 'Rename')
map({ 'n', 'x' }, '<leader>ca', 'editor.action.quickFix', 'Code action')
map({ 'n', 'x' }, '<leader>f', 'editor.action.formatDocument', 'Format buffer')
vim.keymap.set('n', '<leader>th', function()
  local on = vscode.get_config 'editor.inlayHints.enabled' ~= 'off'
  vscode.update_config('editor.inlayHints.enabled', on and 'off' or 'on', 'global')
end, { desc = 'Toggle inlay hints' })

-- Diagnostics ----------------------------------------------------------------
map('n', '[d', 'editor.action.marker.prevInFiles', 'Previous diagnostic')
map('n', ']d', 'editor.action.marker.nextInFiles', 'Next diagnostic')
map('n', '<leader>e', 'editor.action.showHover', 'Show diagnostic message')
map('n', '<leader>q', 'workbench.actions.view.problems', 'Diagnostics list')

-- Git (gitsigns / diffview equivalents) --------------------------------------
map('n', ']c', 'workbench.action.editor.nextChange', 'Next git change')
map('n', '[c', 'workbench.action.editor.previousChange', 'Previous git change')
map('n', '<leader>hp', 'editor.action.dirtydiff.next', 'Preview git hunk')
map('n', '<leader>hr', 'git.revertSelectedRanges', 'Reset git hunk')
map('n', '<leader>hs', 'git.stageSelectedRanges', 'Stage git hunk')
map('n', '<leader>GDO', 'timeline.focus', 'Git file history')

-- Debugging (nvim-dap equivalents) -------------------------------------------
map('n', '<leader>b', 'editor.debug.action.toggleBreakpoint', 'Toggle breakpoint')
map('n', '<leader>B', 'editor.debug.action.conditionalBreakpoint', 'Conditional breakpoint')

-- Trouble / todo-comments ----------------------------------------------------
map('n', '<leader>xx', 'workbench.actions.view.problems', 'Diagnostics (Trouble)')
map('n', '<leader>st', 'todo-tree-view.focus', 'Search TODOs')

-- Window navigation (same as vim-tmux-navigator) ------------------------------
map('n', '<C-h>', 'workbench.action.navigateLeft', 'Window left')
map('n', '<C-j>', 'workbench.action.navigateDown', 'Window down')
map('n', '<C-k>', 'workbench.action.navigateUp', 'Window up')
map('n', '<C-l>', 'workbench.action.navigateRight', 'Window right')

-- Which-key popup on <Space> (VSpaceCode which-key extension) ----------------
-- Waits 'timeoutlen' first, so all <leader> mappings above still work normally.
vim.keymap.set('n', '<leader>?', function()
  vscode.action 'whichkey.show'
end, { desc = 'Show which-key menu' })
