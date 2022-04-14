local M = {}

function M.setup()
  require('fidget').setup({
    align = {
      bottom = true,
      right = true,
    },
    window = {
      relative = 'win',
      blend = 10,
      zindex = nil,
    },
  })
end

return M
