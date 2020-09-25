let g:mapleader = "\<Space>"
let g:maplocalleader = "\<C-s>"

nnoremap Q <Nop>
nnoremap ZQ <Nop>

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

nnoremap n nzz
nnoremap N Nzz
nnoremap * *Nzz
nnoremap # #Nzz
nnoremap g* g*Nzz
nnoremap g# g#Nzz

nnoremap [q :cprevious<CR>zz
nnoremap ]q :cnext<CR>zz

nnoremap [l :lprevious<CR>zz
nnoremap ]l :lnext<CR>zz

nnoremap [b :bprevious<CR>
nnoremap ]b :bnext<CR>

nnoremap x "_x
vnoremap x "_x

nnoremap [vim] <Nop>
nmap <Leader>v [vim]

nnoremap <silent> [vim]s :source $MYVIMRC<CR>
