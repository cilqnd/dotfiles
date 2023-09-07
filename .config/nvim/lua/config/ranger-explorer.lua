local M = {}

function M.setup()
  vim.api.nvim_set_keymap('n', '<Leader>rd', '<CMD>RangerOpenCurrentDir<CR>', { noremap = true, silent = true })
  vim.api.nvim_set_keymap('n', '<Leader>rr', '<CMD>RangerOpenCurrentFile<CR>', { noremap = true, silent = true })
  vim.api.nvim_set_keymap('n', '<Leader>rp', '<CMD>RangerOpenProjectRootDir<CR>', { noremap = true, silent = true })
end

return M
