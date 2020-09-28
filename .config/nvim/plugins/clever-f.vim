let g:clever_f_across_no_line = 1
let g:clever_f_chars_match_any_signs = ';'
let g:clever_f_mark_direct = 1
" let g:clever_f_mark_direct_color = 'Error'
let g:clever_f_fix_key_direction = 1
let g:clever_f_hide_cursor_on_cmdline = 0
let g:clever_f_ignore_case = 1
" let g:clever_f_mark_char_color = 'Error'
" let g:clever_f_mark_cursor_color = 'Error'
let g:clever_f_repeat_last_char_inputs = ["\<CR>"]
let g:clever_f_smart_case = 1
let g:clever_f_use_migemo = 1

noremap [clever-f] <Nop>
map <Leader>c [clever-f]

nmap [clever-f] <Plug>(clever-f-reset):redraw<CR>
xmap [clever-f] <Plug>(clever-f-reset):redraw<CR>
