vim.cmd[[
  augroup CursorShape
    autocmd!
    autocmd ExitPre * set guicursor=a:ver25
  augroup END
]]
--
-- vim.api.nvim_create_autocommand('User', {
--   pattern = 'GitConflictDetected',
--   callback = function()
--     vim.notify('Conflict detected in '..vim.fn.expand('<afile>'))
--     vim.keymap.set('n', 'cww', function()
--       engage.conflict_buster()
--     end)
--   end
-- })
