let g:config_path = stdpath('config')
let g:plugins_path = g:config_path . '/plugins/'
let g:data_path = stdpath('data')

let g:which_key_map =  {}

runtime! rc/autocmds.vim
runtime! rc/mappings.vim
runtime! rc/options.vim
runtime! rc/functions.vim

runtime! plugins/*.vim

" runtime! plugins/000-vim-plug.vim

" runtime! plugins/001-nord-vim.vim
" runtime! plugins/lightline.vim

" runtime! plugins/fzf.vim
" runtime! plugins/ranger.vim
" runtime! plugins/tig-explorer.vim

" runtime! plugins/eskk.vim

" " runtime! plugins/coc.vim

" " runtime! plugins/asyncomplete.vim
" " runtime! plugins/vim-lsp.vim
" " runtime! plugins/vim-lsp-settings.vim

" runtime! plugins/vim-vsnip.vim

" runtime! plugins/ListToggle.vim

" runtime! plugins/vim-which-key.vim

" runtime! plugins/git-messenger.vim

runtime! rc/highlights.vim

set secure
