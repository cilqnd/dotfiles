" let g:mapleader = "\<Space>"

" nnoremap ZQ <Nop>
" nnoremap ZZ <Nop>

" inoremap jj <ESC>
" onoremap jj <ESC>

" cnoremap <expr> j getcmdline()[getcmdpos()-2] ==# 'j' ? '\<BS>\<C-c>' : 'j'

" inoremap j<Space> j
" onoremap j<Space> j

" nnoremap : ;
" nnoremap ; :
" nnoremap q; q:
" xnoremap : ;
" xnoremap ; :
" xnoremap q; q:

" tnoremap <ESC> <C-\><C-n>
"
" nnoremap <silent> <C-l> :<C-u>nohlsearch<CR><C-l>
"
" nnoremap Q @q

" nnoremap n nzz
" nnoremap N Nzz
" nnoremap * *Nzz
" nnoremap # #Nzz
" nnoremap g* g*Nzz
" nnoremap g# g#Nzz

" nnoremap [q :cprevious<CR>zz
" nnoremap ]q :cnext<CR>zz
"
" nnoremap [l :lprevious<CR>zz
" nnoremap ]l :lnext<CR>zz

" nnoremap [b :bprevious<CR>
" nnoremap ]b :bnext<CR>

" nnoremap [t :tabprevious<CR>
" nnoremap ]t :tabnext<CR>

" nnoremap G Gzz
" nnoremap <C-o> <C-o>zz
" nnoremap <C-i> <C-i>zz

" nnoremap x "_x
" nnoremap s "_s

" nnoremap Y y$

" cnoremap <C-x> <C-r>=expand('%:p')<CR>

" cnoremap <C-a> <Home>
" cnoremap <C-e> <End>
" cnoremap <C-f> <Right>
" cnoremap <C-b> <Left>
" cnoremap <C-d> <Del>

" inoremap <expr> <C-j> ("\<C-n>")
" inoremap <expr> <C-k> ("\<C-p>")

" cnoremap <expr> <C-j> pumvisible() ? "\<C-n>" : "\<C-j>"
" cnoremap <expr> <C-k> pumvisible() ? "\<C-p>" : "\<C-k>"

" nnoremap <silent> <Leader>vs :source $MYVIMRC<CR>

" nnoremap <Leader>vj a<C-R>=strftime("%F %T %Z")<CR><ESC>
" nnoremap <Leader>vu a<C-R>=system("date -u '+%F %T %Z' \| tr -d '\n'")<CR><ESC>
"
" let g:which_key_map.v = { 'name': '+vim' }
