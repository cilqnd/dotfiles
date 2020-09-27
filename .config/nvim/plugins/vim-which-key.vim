let g:which_key_use_floating_win = 1

nnoremap <silent> <Leader> :WhichKey '<Leader>'<CR>
vnoremap <silent> <Leader> :WhichKeyVisual '<Leader>'<CR>

nnoremap <silent> <LocalLeader> :WhichKey '<LocalLeader>'<CR>
vnoremap <silent> <LocalLeader> :WhichKeyVisual '<LocalLeader>'<CR>

let g:which_key_map =  {}

call which_key#register('<Leader>', "g:which_key_map")
" call which_key#register('<LocalLeader>', "g:which_key_map")
