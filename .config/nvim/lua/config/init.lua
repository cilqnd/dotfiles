-- require('config.fidget')

vim.cmd[[
augroup Shape
  autocmd!
  autocmd ExitPre * set guicursor=a:ver25
augroup END
]]

vim.g.mapleader = [[ ]]
vim.g.maplocalleader = [[,]]
