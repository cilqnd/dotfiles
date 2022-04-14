local M = {}

function M.setup()
  require('better_escape').setup({
    mapping = { 'jj' },
    timeout = vim.o.timeoutlen,
    keys = '<ESC>',
  })
end

return M
