UsePlugin 'ranger.vim'

let g:ranger_map_keys = 0

nnoremap <silent> <Leader>rr :RangerCurrentDirectory<CR>
nnoremap <silent> <Leader>rc :RangerCurrentFile<CR>
nnoremap <silent> <Leader>rp :RangerWorkingDirectory<CR>

let g:which_key_map.r = { 'name': '+ranger' }
