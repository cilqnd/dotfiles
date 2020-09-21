let g:ackprg = 'rg --vimgrep --no-heading --color=never --ignore-file=$XDG_CONFIG_HOME/git/.gitignore'

cnoreabbrev Ack Ack!

nnoremap [ack] <Nop>
nmap <Leader>a [ack]

nnoremap [ack] :Ack!<Space>
