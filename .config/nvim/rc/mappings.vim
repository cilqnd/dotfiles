let g:mapleader = "\<Space>"
" let g:maplocalleader = "\<Space>\<Space>"

nnoremap ZQ <Nop>

inoremap jj <ESC>
onoremap jj <ESC>
cnoremap <expr> j getcmdline()[getcmdpos()-2] ==# 'j' ? "\<BS>\<C-c>" : 'j'

inoremap j<Space> j
onoremap j<Space> j

nnoremap : ;
nnoremap ; :
" nnoremap q; q:
vnoremap : ;
vnoremap ; :
" vnoremap q; q:

tnoremap <ESC> <C-\><C-n>

nnoremap <silent> <C-l> :<C-u>nohlsearch<CR><C-l>

nnoremap Q @q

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

nnoremap [t :tabprevious<CR>
nnoremap ]t :tabnext<CR>

" nnoremap <Tab>   <C-w>w
" nnoremap <S-Tab> <C-w>W

nnoremap x "_x
vnoremap x "_x

cnoremap <C-x> <C-r>=expand('%:p')<CR>

" inoremap <expr> <C-j> pumvisible() ? "\<C-n>" : "\<C-j>"
" inoremap <expr> <C-k> pumvisible() ? "\<C-p>" : "\<C-k>"

inoremap <expr> <C-j> ("\<C-n>")
inoremap <expr> <C-k> ("\<C-p>")

nnoremap <silent> <Leader>s :source $MYVIMRC<CR>
let g:which_key_map.s = 'source vimrc'

nnoremap <silent> <Leader>w :write<CR>
let g:which_key_map.w = 'save current buffer'

nnoremap <silent> <Leader>C :cclose <BAR> lclose<CR>
let g:which_key_map.C = 'close quickfix window or location list'

let g:which_key_map.v = { 'name' : '+vim' }
