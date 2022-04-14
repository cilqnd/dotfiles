vim.cmd[[
  augroup CursorShape
    autocmd!
    autocmd ExitPre * set guicursor=a:ver25
  augroup END
]]

vim.cmd[[
  augroup YankHighlight
    autocmd!
    autocmd TextYankPost * silent! lua vim.highlight.on_yank { higroup = 'IncSearch', timeout = 500 }
  augroup END
]]
