let g:which_key_use_floating_win = 1

nnoremap <silent> <Leader> :WhichKey '<Leader>'<CR>
vnoremap <silent> <Leader> :WhichKeyVisual '<Leader>'<CR>

nnoremap <silent> <LocalLeader> :WhichKey '<LocalLeader>'<CR>
vnoremap <silent> <LocalLeader> :WhichKeyVisual '<LocalLeader>'<CR>

highlight default link WhichKey          Operator
highlight default link WhichKeySeperator Operator
highlight default link WhichKeyGroup     Operator
highlight default link WhichKeyDesc      Operator

augroup WhichKey
  autocmd!
  autocmd FileType which_key set laststatus=0 noruler
  autocmd BufLeave <buffer> set laststatus=2 ruler
augroup END

" let g:which_key_map =  {}
" call which_key#register('<Space>', "g:which_key_map")
" call which_key#register('<Space><Space>', "g:which_key_map")
