if !IsPlugged('ctrlsf.vim')
  finish
endif

autocmd! FileType ctrlsf setlocal colorcolumn=

" let g:ctrlsf_auto_preview = 1
let g:ctrlsf_backend = 'rg'
let g:ctrlsf_context = '-C 5'
" let g:ctrlsf_default_root = 'project'
let g:ctrlsf_regex_pattern = 1
let g:ctrlsf_search_mode = 'async'
let g:ctrlsf_selected_line_hl = 'op'
let g:ctrlsf_winsize = '35%'

let g:ctrlsf_auto_close = {
  \ "normal" : 0,
  \ "compact": 0
  \ }

let g:ctrlsf_auto_focus = {
  \ "at": "start"
  \ }

nmap <Leader>cc <Plug>CtrlSFPrompt
nmap <Leader>cf <Plug>CtrlSFCwordExec
nmap <Leader>cF <Plug>CtrlSFPwordExec
vmap <Leader>cf <Plug>CtrlSFVwordExec
nnoremap <Leader>ct :CtrlSFToggle<CR>

let g:which_key_map.c = { 'name': '+ctrlsf' }
