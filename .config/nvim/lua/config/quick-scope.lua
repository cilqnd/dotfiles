local M = {}

function M.setup()
  vim.g.qs_enable = 1
  vim.g.qs_highlight_on_keys = { 'f', 'F', 't', 'T' }
  vim.g.qs_max_chars = 150
  vim.g.qs_lazy_highlight = 1
  vim.g.qs_ignorecase = 1
  vim.g.qs_delay = 0
  vim.g.qs_second_highlight = 1
  vim.g.qs_hi_priority = 2
  -- vim.g.qs_accepted_chars = {
  --   'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z',
  --   'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z',
  --   '`', '~',
  --   '1', '2', '3', '4', '5', '6', '7', '8', '9', '0',
  --   '!', '@', '#', '$', '%', '^', '&', '*', '(', ')', '-', '_', '+', '=',
  --   '[', '{', ']', '}', [[\]], '|',
  --   ';', ':', "'", '"',
  --   ',', '<', '.', '>', '/', '?',
  -- }
end

return M
