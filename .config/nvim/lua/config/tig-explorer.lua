local M = {}

function M.setup()
  -- vim.g.tig_explorer_use_builtin_term = 0
  -- vim.cmd([[let g:tig_explorer_use_builtin_term=0]])

  vim.api.nvim_set_keymap('n', '<Leader>gb', '<CMD>TigBlame<CR>', { noremap = true })
  vim.api.nvim_set_keymap('n', '<Leader>gc', '<CMD>TigOpenCurrentFile<CR>', { noremap = true })
  vim.api.nvim_set_keymap('n', '<Leader>gg', '<CMD>Tig<CR>', { noremap = true })
  vim.api.nvim_set_keymap('n', '<Leader>gs', '<CMD>TigStatus<CR>', { noremap = true })
end

return M
