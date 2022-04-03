let g:config_path = stdpath('config')
let g:plugins_path = g:config_path . '/plugins/'
let g:data_path = stdpath('data')

let g:which_key_map =  {}

runtime! rc/autocmds.vim
runtime! rc/mappings.vim
runtime! rc/options.vim
runtime! rc/functions.vim

runtime! plugins/*.vim

runtime! rc/highlights.vim

set secure

lua << EOF
require('impatient')
vim.cmd[[command! PackerInstall packadd packer.nvim | lua require('plugins').install()]]
vim.cmd[[command! PackerUpdate packadd packer.nvim | lua require('plugins').update()]]
vim.cmd[[command! PackerSync packadd packer.nvim | lua require('plugins').sync()]]
vim.cmd[[command! PackerClean packadd packer.nvim | lua require('plugins').clean()]]
vim.cmd[[command! PackerCompile packadd packer.nvim | lua require('plugins').compile()]]
vim.cmd[[command! PackerStatus packadd packer.nvim | lua require('plugins').status()]]
require('config.fidget')
EOF
