if !IsPlugged('ack.vim')
  finish
endif

let g:ackprg = 'rg --vimgrep --no-heading --color=never --ignore-file=$XDG_CONFIG_HOME/git/.gitignore'

cnoreabbrev Ack Ack!

nnoremap <Leader>aa :Ack!<Space>
nnoremap <Leader>aw :Ack! <C-r><C-w><CR>
nnoremap <Leader>aW :Ack! <C-r><C-a><CR>
xnoremap <Leader>aw y:Ack! <C-r>"<CR>

let g:which_key_map.a = { 'name': '+ack' }
