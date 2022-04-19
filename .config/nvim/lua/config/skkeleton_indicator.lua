local M = {}

function M.setup()
  -- NOTE: ここで設定しないと適用されない
  vim.cmd('highlight SkkeletonIndicatorEiji guifg=#88c0d0 guibg=#2e3440 gui=bold')
  vim.cmd('highlight SkkeletonIndicatorHira guifg=#2e3440 guibg=#a3be8c gui=bold')
  vim.cmd('highlight SkkeletonIndicatorKata guifg=#2e3440 guibg=#ebcb8b gui=bold')
  vim.cmd('highlight SkkeletonIndicatorHankata guifg=#2e3440 guibg=#b48ead gui=bold')
  vim.cmd('highlight SkkeletonIndicatorZenkaku guifg=#2e3440 guibg=#88c0d0 gui=bold')

  require('skkeleton_indicator').setup()
end

return M
