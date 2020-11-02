if !IsPlugged('vim-which-key')
  finish
endif

let g:which_key_align_by_seperator = 1
let g:which_key_disable_default_offset = 1
let g:which_key_display_names = { ' ': '<Space>', '<C-H>': '<BS>', '<C-I>': '<TAB>' }
let g:which_key_exit = ["\<C-c>", "\<C-[>", "\<Esc>"]
let g:which_key_fallback_to_native_key = 1
let g:which_key_sep = '='
let g:which_key_sort_horizontal = 1
let g:which_key_timeout = 0
let g:which_key_use_floating_win = 1

nnoremap <silent> <Leader> :WhichKey '<Leader>'<CR>
vnoremap <silent> <Leader> :WhichKeyVisual '<Leader>'<CR>

nnoremap <silent> <Leader>, :silent WhichKey ''<CR>
vnoremap <silent> <Leader>, :silent WhichKeyVisual ''<CR>

highlight link WhichKey Operator
highlight WhichKeySeperator ctermfg=5 guifg=#B48EAD
highlight WhichKeyGroup cterm=bold ctermfg=11 gui=bold guifg=#D08770
highlight link WhichKeyDesc Operator

augroup WhichKey
  autocmd!
  autocmd FileType which_key set laststatus=0 noruler | autocmd BufLeave <buffer> set laststatus=2 ruler
augroup END

call which_key#register('<Space>', "g:which_key_map")
