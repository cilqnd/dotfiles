UsePlugin 'fern.vim'

let g:fern#renderer = 'nerdfont'

nnoremap <silent> <Leader>nt :<C-u>Fern . -drawer -toggle<CR>

let g:which_key_map.n = { 'name': '+fern' }
