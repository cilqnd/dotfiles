local M = {}

function M.setup()
  vim.g.code_action_menu_window_border = 'none'
  vim.g.code_action_menu_show_details = true
  vim.g.code_action_menu_show_diff = true
end

return M
