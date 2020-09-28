let g:which_key_use_floating_win = 1
let g:which_key_exit = ["\<C-c>", "\<C-[>", "\<Esc>"]
let g:which_key_display_names = { ' ': '<Space>', '<C-H>': 'BS', '<C-I>': 'TAB', '<TAB>': 'TAB' }

nnoremap <silent> <Leader> :WhichKey '<Leader>'<CR>
vnoremap <silent> <Leader> :WhichKeyVisual '<Leader>'<CR>

nnoremap <silent> <Leader>, :WhichKey ''<CR>
vnoremap <silent> <Leader>, :WhichKeyVisual ''<CR>

highlight default link WhichKey          Operator
highlight default link WhichKeySeperator Operator
highlight default link WhichKeyGroup     Operator
highlight default link WhichKeyDesc      Operator

augroup WhichKey
  autocmd!
  autocmd FileType which_key set laststatus=0 noruler | autocmd BufLeave <buffer> set laststatus=2 ruler
augroup END
