local M = {}

function M.setup()
  require('fidget').setup({
    window = {
      blend = 0,
      border = 'rounded',
      zindex = nil,
    },
  })
end

return M
