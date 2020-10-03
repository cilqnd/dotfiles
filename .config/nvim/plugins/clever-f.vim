let g:clever_f_across_no_line = 1
let g:clever_f_chars_match_any_signs = ';'
let g:clever_f_mark_direct = 1
let g:clever_f_fix_key_direction = 1
let g:clever_f_hide_cursor_on_cmdline = 0
let g:clever_f_ignore_case = 1
let g:clever_f_repeat_last_char_inputs = ["\<CR>"]
let g:clever_f_smart_case = 1
let g:clever_f_use_migemo = 1

highlight ClevereDefaultLabel cterm=bold ctermfg=1 gui=bold guifg=#BF616A
highlight CleverFCursor cterm=bold ctermfg=1 gui=bold guifg=#BF616A
highlight CleverFChar cterm=bold ctermfg=1 gui=bold guifg=#BF616A
highlight CleverFDirect cterm=bold ctermfg=1 gui=bold guifg=#BF616A

nmap <Leader>c <Plug>(clever-f-reset):redraw<CR>
xmap <Leader>c <Plug>(clever-f-reset):redraw<CR>

let g:which_key_map.c = 'clever-f reset'
