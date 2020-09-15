let g:mapleader = "\<Space>"
let g:maplocalleader = ","

inoremap jj <ESC>
onoremap jj <ESC>
cnoremap <expr> j getcmdline()[getcmdpos()-2] ==# 'j' ? "\<BS>\<C-c>" : 'j'

inoremap j<Space> j
onoremap j<Space> j

nnoremap : ;
nnoremap ; :
nnoremap q; q:
vnoremap : ;
vnoremap ; :
vnoremap q; q:
tnoremap <ESC> <C-\><C-n>

nnoremap <silent> <C-l> :<C-u>nohlsearch<CR><C-l>

nnoremap [vim] <Nop>
nmap <Leader>v [vim]

nnoremap <silent> [vim]m :call Memo()<CR>
nnoremap <silent> [vim]s :source $MYVIMRC<CR>
nnoremap <silent> [vim]t :terminal<CR>
