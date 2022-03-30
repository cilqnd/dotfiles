UsePlugin 'vim-gitgutter'

let g:gitgutter_map_keys = 0
let g:gitgutter_sign_priority = 1

nnoremap <silent> <Leader>g] :GitGutterNextHunk<CR>
nnoremap <silent> <Leader>g[ :GitGutterPrevHunk<CR>

let g:which_key_map.g = { 'name': '+git' }
