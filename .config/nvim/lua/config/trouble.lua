local M = {}

function M.setup()
  require('trouble').setup({
    auto_open = false,
    auto_close = true,
    auto_preview = false,
    use_diagnostic_signs = true,
  })
end

return M
