local M = {}

function M.setup()
  require('telescope._extensions.zoxide.config').setup({
    prompt_title = 'Change Directory (ZOXIDE)',
  })
end

return M
