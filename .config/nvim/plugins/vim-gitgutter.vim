UsePlugin 'vim-gitgutter'

let g:gitgutter_map_keys = 0
let g:gitgutter_sign_priority = 1

nnoremap <silent> <Leader>gn :GitGutterNextHunk<CR>
nnoremap <silent> <Leader>gp :GitGutterPrevHunk<CR>

let g:which_key_map.g = { 'name': '+git' }
