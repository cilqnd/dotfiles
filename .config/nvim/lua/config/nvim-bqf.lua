local M = {}

function M.setup()
  require('bqf').setup({
    auto_enable = true,
    auto_resize_height = true,
    preview = {
      border_chars = {'', '', '', '', '', '', '', '', ''},
    },
  })
end

return M
