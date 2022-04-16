local M = {}

function M.setup()
  vim.g.registers_normal_mode = 0
  vim.g.registers_paste_in_normal_mode = 0
  vim.g.registers_visual_mode = 0
end

return M
