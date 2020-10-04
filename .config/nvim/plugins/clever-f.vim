if !IsPlugged('clever-f.vim')
  finish
endif

let g:clever_f_across_no_line = 1
let g:clever_f_chars_match_any_signs = ';'
let g:clever_f_mark_direct = 1
let g:clever_f_fix_key_direction = 1
let g:clever_f_hide_cursor_on_cmdline = 0
let g:clever_f_ignore_case = 1
let g:clever_f_repeat_last_char_inputs = ["\<CR>"]
let g:clever_f_smart_case = 1
let g:clever_f_use_migemo = 1

highlight ClevereDefaultLabel ctermfg=1 guifg=#BF616A
highlight CleverFCursor ctermfg=1 guifg=#BF616A
highlight CleverFChar ctermfg=1 guifg=#BF616A
highlight CleverFDirect ctermfg=1 guifg=#BF616A

function! s:clever_f_reset()
  call clever_f#reset()
  redraw
endfunction

command! CleverFReset call s:clever_f_reset()

nnoremap <Leader>; :CleverFReset<CR>
xnoremap <Leader>; :CleverFReset<CR>

let g:which_key_map[';'] = 'clever-f reset'
