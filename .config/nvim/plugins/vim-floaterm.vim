nnoremap [term] <Nop>
nmap <LocalLeader> [term]

nnoremap <silent> [term]f :FloatermNew fzf<CR>
nnoremap <silent> [term]r :FloatermNew ranger<CR>
nnoremap <silent> [term]t :FloatermNew tig<CR>

let g:floaterm_title = '($1/$2)'
