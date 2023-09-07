local M = {}

function M.setup()
  vim.g.code_action_menu_window_border = 'rounded'
  vim.g.code_action_menu_show_details = true
  vim.g.code_action_menu_show_diff = false
  vim.g.code_action_menu_show_action_kind = false

  vim.keymap.set('n', '<Leader>a', '<CMD>CodeActionMenu<CR>', { noremap = true, silent = true })
end

return M
