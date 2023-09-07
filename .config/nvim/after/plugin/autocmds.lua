-- ヤンクした時にハイライト
vim.cmd[[
  augroup highlight_yank
    autocmd!
    au TextYankPost * silent! lua vim.highlight.on_yank{higroup='IncSearch', timeout=500}
  augroup END

  augroup quickfix
    autocmd!
    autocmd QuickFixCmdPost *grep* cwindow
  augroup END
]]
