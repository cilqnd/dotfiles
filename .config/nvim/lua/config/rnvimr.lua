local M = {}

function M.setup()
  vim.g.rnvimr_edit_cmd = 'drop'
  vim.g.rnvimr_hide_gitignore = 0
  vim.g.rnvimr_enable_bw = 1
  vim.g.rnvimr_enable_ex = 1
  vim.g.rnvimr_enable_picker = 1
  vim.g.rnvimr_draw_border = 0
  vim.g.rnvimr_enable_bw = 1
  vim.g.rnvimr_shadow_winblend = 100
end

return M
