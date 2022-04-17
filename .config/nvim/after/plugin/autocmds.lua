vim.cmd[[
  augroup CursorShape
    autocmd!
    autocmd ExitPre * set guicursor=a:ver25
    " autocmd TermEnter * set guicursor=a:ver25
    " autocmd TermLeave * set guicursor=a:ver25
  augroup END
]]

vim.cmd('command! PackerInstall packadd packer.nvim | lua require("packer").install()')
vim.cmd('command! PackerUpdate packadd packer.nvim | lua require("packer").update()')
vim.cmd('command! PackerSync packadd packer.nvim | lua require("packer").sync()')
vim.cmd('command! PackerClean packadd packer.nvim | lua require("packer").clean()')
vim.cmd('command! PackerCompile packadd packer.nvim | lua require("packer").compile()')
