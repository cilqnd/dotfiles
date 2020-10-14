if !IsPlugged('eskk.vim')
  finish
endif

let g:eskk#dictionary = { 'path': '$XDG_CONFIG_HOME/skk-cli/SKK-JISYO-USER', 'sorted': 0, 'encoding': 'utf-8' }
let g:eskk#directory = g:data_path . '/.eskk'
let g:eskk#egg_like_newline = 1
let g:eskk#large_dictionary = { 'path': '$XDG_CONFIG_HOME/skk-cli/SKK-JISYO.L', 'sorted': 1, 'encoding': 'euc-jp' }
let g:eskk#server = {
  \ 'host': 'localhost',
  \ 'port': 1178,
  \ }
let g:eskk#show_annotation = 0
let g:eskk#show_candidates_count = 1
let g:eskk#start_completion_length = 1
let g:eskk#tab_select_completion = 1
