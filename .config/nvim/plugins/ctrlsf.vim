nmap     <Leader>cf <Plug>CtrlSFPrompt
vmap     <Leader>cf <Plug>CtrlSFVwordPath
vmap     <Leader>cF <Plug>CtrlSFVwordExec
nmap     <Leader>cn <Plug>CtrlSFCwordPath
nmap     <Leader>cp <Plug>CtrlSFPwordPath
nnoremap <Leader>ct :CtrlSFToggle<CR>

let g:which_key_map.c = { 'name' : '+ctrlsf' }
