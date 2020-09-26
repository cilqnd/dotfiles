let g:ackprg = 'rg --vimgrep --no-heading --color=never --ignore-file=$XDG_CONFIG_HOME/git/.gitignore'

cnoreabbrev Ack Ack!

noremap [ack] <Nop>
map <Leader>a [ack]

nnoremap [ack]a :Ack!<Space>
nnoremap [ack]w :Ack! <C-r><C-w><CR>
nnoremap [ack]W :Ack! <C-r><C-a><CR>
xnoremap [ack]w y:Ack! <C-r>"<CR>
