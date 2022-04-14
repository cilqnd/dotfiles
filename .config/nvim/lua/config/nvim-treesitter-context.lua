local M = {}

function M.setup()
  require('treesitter-context').setup({
    enable = false,
    throttle = true,
    max_lines = 0,
  })
end

return M
