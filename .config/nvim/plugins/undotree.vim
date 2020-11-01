if !IsPlugged('undotree')
  finish
endif

nnoremap <Leader>ut :UndotreeToggle<CR>
nnoremap <Leader>uf :UndotreeFocus<CR>

let g:which_key_map.u = { 'name': '+undotree' }
