-- Session management (used by the "Restore Session" button on the dashboard)
return {
  'folke/persistence.nvim',
  event = 'BufReadPre',
  opts = {},
}
