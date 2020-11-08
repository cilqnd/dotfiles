if !IsPlugged('eskk.vim')
  finish
endif

let g:eskk#delete_implies_kakutei = 1
let g:eskk#dictionary = { 'path': '$XDG_CONFIG_HOME/skk-cli/SKK-JISYO.user', 'sorted': 0, 'encoding': 'utf-8' }
let g:eskk#directory = g:data_path . '/.eskk'
let g:eskk#egg_like_newline = 1
let g:eskk#large_dictionary = { 'path': '$XDG_CONFIG_HOME/skk-cli/SKK-JISYO.total', 'sorted': 1, 'encoding': 'utf-8' }
let g:eskk#server = {
  \ 'host': 'localhost',
  \ 'port': 1178,
  \ }
let g:eskk#show_annotation = 0
let g:eskk#show_candidates_count = 1
let g:eskk#start_completion_length = 1
let g:eskk#tab_select_completion = 1

inoremap <expr> jj eskk#is_enabled() ? eskk#disable()."\<ESC>" : "\<ESC>"
onoremap <expr> jj eskk#is_enabled() ? eskk#disable()."\<ESC>" : "\<ESC>"

nmap <Leader>si i<Plug>(eskk:toggle)
nmap <Leader>sa a<Plug>(eskk:toggle)
nmap <Leader>sI I<Plug>(eskk:toggle)
nmap <Leader>sA A<Plug>(eskk:toggle)
nmap <Leader>so o<Plug>(eskk:toggle)

let g:which_key_map.s = { 'name': '+skk' }
