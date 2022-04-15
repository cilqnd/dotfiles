local M = {}

function M.setup()
  require('diffview').setup({
    enhanced_diff_hl = false,
  })
end

return M
