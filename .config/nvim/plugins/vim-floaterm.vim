if !IsPlugged('vim-floaterm')
  finish
endif

let g:floaterm_title = '($1/$2)'

let g:floaterm_keymap_toggle = '<F1>'
let g:floaterm_keymap_next   = '<F2>'
let g:floaterm_keymap_prev   = '<F3>'
let g:floaterm_keymap_new    = '<F4>'

let g:floaterm_borderchars = ['─', '│', '─', '│', '┌', '┐', '┘', '└']
let g:floaterm_gitcommit = 'floaterm'
let g:floaterm_autoinsert = 1
" let g:floaterm_width = 0.5
" let g:floaterm_height = 0.5
let g:floaterm_wintitle = 0
let g:floaterm_winblend = 0
let g:floaterm_autoclose = 1

nnoremap <silent> <Leader>Fr :FloatermNew ranger<CR>
nnoremap <silent> <Leader>FR :execute 'FloatermNew ranger ' . FindGitRoot()<CR>

let g:which_key_map.F = { 'name' : '+floaterm' }
