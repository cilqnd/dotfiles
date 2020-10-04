if !IsPlugged('vim-fugitive')
  finish
endif

nnoremap <silent> <Leader>gd :Gvdiffsplit<CR>
nnoremap <silent> <Leader>gl :Glog -- %<CR>

let g:which_key_map.g = { 'name' : '+git' }
