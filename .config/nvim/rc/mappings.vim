let g:mapleader = "\<Space>"

nnoremap ZQ <Nop>

if IsPlugged('eskk.vim')
  inoremap <expr> jj eskk#is_enabled() ? eskk#disable()."\<ESC>" : "\<ESC>"
  onoremap <expr> jj eskk#is_enabled() ? eskk#disable()."\<ESC>" : "\<ESC>"
else
  inoremap jj <ESC>
  onoremap jj <ESC>
endif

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

nnoremap G Gzz

nnoremap x "_x
vnoremap x "_x

cnoremap <C-x> <C-r>=expand('%:p')<CR>

" inoremap <expr> <C-j> ("\<C-n>")
" inoremap <expr> <C-k> ("\<C-p>")

" cnoremap <expr> <C-j> pumvisible() ? "\<C-n>" : "\<C-j>"
" cnoremap <expr> <C-k> pumvisible() ? "\<C-p>" : "\<C-k>"

nnoremap <silent> <Leader>vs :source $MYVIMRC<CR>

nnoremap <Leader>vj a<C-R>=strftime("%F %T %Z")<CR><ESC>
nnoremap <Leader>vu a<C-R>=system("date -u '+%F %T %Z' \| tr -d '\n'")<CR><ESC>

if IsPlugged('vim-which-key')
  let g:which_key_map.v = { 'name': '+vim' }
endif
