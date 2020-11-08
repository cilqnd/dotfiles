UsePlugin 'tig-explorer.vim'

nnoremap <silent> <Leader>tt :Tig<CR>
nnoremap <silent> <Leader>tc :TigOpenCurrentFile<CR>
nnoremap <silent> <Leader>ts :TigStatus<CR>

let g:which_key_map.t = { 'name': '+tig' }
