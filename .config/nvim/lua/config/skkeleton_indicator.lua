local M = {}

function M.setup()
  vim.api.nvim_set_hl(0, 'SkkeletonIndicatorEiji', { fg = '#81a1c1', bg = '#2e3440' })
  vim.api.nvim_set_hl(0, 'SkkeletonIndicatorHira', { fg = '#2e3440', bg = '#a3be8c' })
  vim.api.nvim_set_hl(0, 'SkkeletonIndicatorKata', { fg = '#2e3440', bg = '#ebcb8b' })
  vim.api.nvim_set_hl(0, 'SkkeletonIndicatorHankata', { fg = '#2e3440', bg = '#b48ead' })
  vim.api.nvim_set_hl(0, 'SkkeletonIndicatorZenkaku', { fg = '#2e3440', bg = '#88c0d0' })

  require('skkeleton_indicator').setup()
end

return M
