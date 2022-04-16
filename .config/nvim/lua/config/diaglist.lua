local M = {}

function M.setup()
  require('diaglist').init({
    debug = false,
    debounce_ms = 150,
  })
end

return M
