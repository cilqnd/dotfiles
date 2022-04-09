vim.cmd[[
let g:rnvimr_edit_cmd = 'drop'
let g:rnvimr_hide_gitignore = 0
let g:rnvimr_enable_bw = 1
let g:rnvimr_enable_ex = 1
" let g:rnvimr_enable_picker = 1
let g:rnvimr_draw_border = 0
let g:rnvimr_enable_bw = 1
let g:rnvimr_shadow_winblend = 100

nnoremap <silent> <M-o> :RnvimrToggle<CR>
tnoremap <silent> <M-o> <C-\><C-n>:RnvimrToggle<CR>
tnoremap <silent> <M-i> <C-\><C-n>:RnvimrResize<CR>

let g:rnvimr_action = {
\ '<C-t>': 'NvimEdit tabedit',
\ '<C-x>': 'NvimEdit split',
\ '<C-v>': 'NvimEdit vsplit',
\ 'gw': 'JumpNvimCwd',
\ 'yw': 'EmitRangerCwd'
\ }
]]
