inoremap jj <ESC>

"inoremap <C-a> <HOME>
"inoremap <C-e> <END>
"inoremap <C-b> <LEFT>
"inoremap <C-f> <RIGHT>
"inoremap <C-h> <BS>
"inoremap <C-d> <DEL>
"inoremap <C-m> <CR>

" edit
nnoremap <silent> <Leader>ed :<C-u>edit $DOTPATH<CR>
nnoremap <silent> <Leader>ev :<C-u>edit $VIM_CONF<CR>

" source
nnoremap <silent> <Leader>sov :<C-u>source $MYVIMRC<CR>:<C-u>nohlsearch<CR>
nnoremap <silent> <Leader>sos :<C-u>source $HOME/.vim/sessions/session.vim<CR>

" ctags
nnoremap <silent> <Leader>ctags :<C-u>!ctags -f $HOME/.ctags.d/tags `pwd`<CR><CR>

" shell
nnoremap <silent> <Leader>shc :tab terminal ++curwin ++close<CR>
nnoremap <silent> <Leader>shv :vertical terminal ++close<CR>
nnoremap <silent> <Leader>shh :terminal ++close<CR>
nnoremap <silent> <Leader>sht :tab terminal ++close<CR>

" tig
nnoremap <silent> <Leader>tig :tab terminal ++close tig<CR>
nnoremap <silent> <Leader>tlg :tab terminal ++close tig log -p %<CR>
nnoremap <silent> <Leader>tbl :tab terminal ++close tig blame %<CR>

" buffers
nnoremap <silent> <C-j> :<C-u>bnext<CR>
nnoremap <silent> <C-k> :<C-u>bprevious<CR>
"nnoremap <silent> <Leader>bu :<C-u>buffers<CR>
"nnoremap <silent> <Leader>bn :<C-u>bnext<CR>
"nnoremap <silent> <Leader>bp :<C-u>bprevious<CR>
"nnoremap <silent> <Leader>bf :<C-u>bfirst<CR>
"nnoremap <silent> <Leader>bl :<C-u>blast<CR>
"nnoremap <silent> <Leader>bm :<C-u>bmodified<CR>
"nnoremap <silent> <Leader>ba :<C-u>ball<CR>
"nnoremap <silent> <Leader>bd :<C-u>bdelete<CR>

" changes
"nnoremap <silent> <Leader>c :<C-u>changes<CR>

" jumps
"nnoremap <silent> <Leader>j :<C-u>jumps<CR>

" marks
"nnoremap <silent> <Leader>m :<C-u>marks<CR>

" others
nnoremap ; :
"nnoremap : ;

nnoremap <silent> <Esc><Esc> :<C-u>nohlsearch<CR>

"nnoremap <silent> <Leader>w :<C-u>w<CR>
"nnoremap <silent> <Leader>wq :<C-u>wq<CR>
"nnoremap <silent> <Leader>q :<C-u>q<CR>

nnoremap <silent> <Leader>ms :<C-u>mksession! $HOME/.vim/sessions/session.vim<CR>

"nnoremap * *N

" toggle
"nnoremap <Leader>tcc :<C-u>setlocal cursorcolumn! cursorcolumn?<CR>
"nnoremap <Leader>tcl :<C-u>setlocal cursorline! cursorline?<CR>
"nnoremap <Leader>tl :<C-u>setlocal list! list?<CR>
"nnoremap <Leader>tn :<C-u>setlocal number! number?<CR>
"nnoremap <Leader>tac :<C-u>setlocal autochdir! autochdir?<CR>

"cnoremap <C-a> <HOME>
"cnoremap <C-e> <END>
"cnoremap <C-b> n<LEFT>
"cnoremap <C-f> <RIGHT>
"cnoremap <C-h> <BS>
"cnoremap <C-d> <DEL>

"tnoremap <silent> kk <C-\><C-n>
