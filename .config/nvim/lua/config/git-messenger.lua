local M = {}

function M.setup()
  vim.g.git_messenger_always_into_popup = false
  vim.g.git_messenger_date_format = "%Y %b %d %X"
  vim.g.git_messenger_no_default_mappings = true
end

return M
