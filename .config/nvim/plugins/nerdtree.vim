if !IsPlugged('nerdtree')
  finish
endif

let NERDTreeShowHidden = 1

nnoremap <Leader>nt :NERDTreeToggle<CR>
nnoremap <Leader>nf :NERDTreeFocus<CR>

let g:which_key_map.n = { 'name': '+nerdtree' }
