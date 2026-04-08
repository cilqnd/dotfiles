local M = {}

function M.setup()
  require('mason').setup({
    ui = {
      border = 'rounded',
    },
  })
end

return M
