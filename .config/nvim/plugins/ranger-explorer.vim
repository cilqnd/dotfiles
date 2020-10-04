if !IsPlugged('ranger-explorer.vim')
  finish
endif

nnoremap <silent> <Leader>rr :RangerOpenCurrentDir<CR>
nnoremap <silent> <Leader>rp :RangerOpenProjectRootDir<CR>

let g:which_key_map.r = { 'name': '+ranger' }
