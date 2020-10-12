if !IsPlugged('eskk.vim')
  finish
endif

set imdisable

let g:eskk#dictionary = { 'path': '$XDG_CONFIG_HOME/skk-cli/SKK-JISYO-USER', 'sorted': 0, 'encoding': 'utf-8' }
let g:eskk#directory = g:data_path . '/.eskk'
let g:eskk#dont_map_default_if_already_mapped = 1
let g:eskk#large_dictionary = { 'path': '$XDG_CONFIG_HOME/skk-cli/SKK-JISYO.L', 'sorted': 1, 'encoding': 'euc-jp' }
let g:eskk#no_default_mappings = 1
let g:eskk#show_annotation = 0
let g:eskk#show_candidates_count = 1
let g:eskk#start_completion_length = 1
let g:eskk#tab_select_completion = 0

imap <C-\> <Plug>(eskk:toggle)

let g:which_key_map['\'] = 'toggle skk'
