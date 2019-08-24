inoremap jj <ESC>

inoremap <C-a> <HOME>
inoremap <C-e> <END>
inoremap <C-b> <LEFT>
inoremap <C-f> <RIGHT>
inoremap <C-h> <BS>
inoremap <C-d> <DEL>
inoremap <C-m> <CR>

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

" set
nnoremap <silent> <Leader>sec :<C-u>setlocal cursorline! cursorcolumn!<CR>
nnoremap <silent> <Leader>sel :<C-u>setlocal list!<CR>

" others
nnoremap ; :

nnoremap <silent> <Esc><Esc> :<C-u>nohlsearch<CR>

nnoremap <silent> <Leader>w :<C-u>w<CR>
nnoremap <silent> <Leader>wq :<C-u>wq<CR>
nnoremap <silent> <Leader>q :<C-u>q<CR>

nnoremap <silent> <Leader>ms :<C-u>mksession! $HOME/.vim/sessions/session.vim<CR>

nnoremap <Leader>> <C-w>5>
nnoremap <Leader>< <C-w>5<
nnoremap <Leader>+ <C-w>5+
nnoremap <Leader>- <C-w>5-

"cnoremap <C-a> <HOME>
"cnoremap <C-e> <END>
"cnoremap <C-b> <LEFT>
"cnoremap <C-f> <RIGHT>
"cnoremap <C-h> <BS>
"cnoremap <C-d> <DEL>

"tnoremap <silent> kk <C-\><C-n>
