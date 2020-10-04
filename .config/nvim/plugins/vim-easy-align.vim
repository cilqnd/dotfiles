if !IsPlugged('vim-easy-align')
  finish
endif

nmap <Leader>ee <Plug>(EasyAlign)
xmap <Leader>ee <Plug>(EasyAlign)

let g:which_key_map.e = { 'name': '+easy-align' }
