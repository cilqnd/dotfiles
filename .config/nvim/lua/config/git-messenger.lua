local M = {}

function M.setup()
  -- local bufopts = { buffer = bufnr, expr = true }
  -- vim.keymap.set('n', 'gm', '<CMD>GitMessenger<CR>', bufopts)

  vim.api.nvim_exec([[
    " let g:git_messenger_no_default_mappings = v:true
    let g:git_messenger_floating_win_opts = { 'border': 'single' }
  ]], false)
end

return M
