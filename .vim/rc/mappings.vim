"inoremap jj <ESC>

inoremap <C-a> <HOME>
inoremap <C-e> <END>
inoremap <C-b> <LEFT>
inoremap <C-f> <RIGHT>
inoremap <C-h> <BS>
inoremap <C-d> <DEL>
inoremap <C-m> <CR>

tnoremap <C-s>n <C-w>:tabprevious<CR>
tnoremap <C-s>p <C-w>:tabnext<CR>

nnoremap ; :

nnoremap <silent> <Esc><Esc> :<C-u>nohlsearch<CR>

nnoremap <silent> <Leader>ed :<C-u>e $DOTPATH<CR>
nnoremap <silent> <Leader>ev :<C-u>e $VIM_CONF<CR>

nnoremap <silent> <Leader>rt :<C-u>!ctags -f $HOME/.ctags.d/tags `pwd`<CR><CR>
nnoremap <silent> <Leader>rv :<C-u>source $MYVIMRC<CR>:<C-u>nohlsearch<CR>

nnoremap <silent> <Leader>w :<C-u>w<CR>
nnoremap <silent> <Leader>wq :<C-u>wq<CR>
nnoremap <silent> <Leader>q :<C-u>q<CR>

nnoremap <silent> <Leader>bash :terminal ++curwin ++close<CR>
nnoremap <silent> <Leader>sh :terminal ++close<CR>
nnoremap <silent> <Leader>vsh :vertical terminal ++close<CR>
nnoremap <silent> <Leader>tig :vertical terminal ++close tig --all<CR>
nnoremap <silent> <Leader>lg :vertical terminal ++close tig log -p %<CR>
nnoremap <silent> <Leader>bl :vertical terminal ++close tig blame %<CR>

nnoremap <Leader>> <C-w>5>
nnoremap <Leader>< <C-w>5<
nnoremap <Leader>+ <C-w>5+
nnoremap <Leader>- <C-w>5-

nnoremap <silent> <Leader>ms :<C-u>mksession! $HOME/.vim/sessions/session.vim<CR>
nnoremap <silent> <Leader>ss :<C-u>source $HOME/.vim/sessions/session.vim<CR>

nnoremap <C-s>n gt
nnoremap <C-s>p gT

nnoremap <silent> <C-s><C-l> :<C-u>setlocal cursorline! cursorcolumn!<CR>

nnoremap <silent> <C-s>l :<C-u>setlocal list!<CR>

cnoremap <C-a> <HOME>
cnoremap <C-e> <END>
cnoremap <C-b> <LEFT>
cnoremap <C-f> <RIGHT>
cnoremap <C-h> <BS>
cnoremap <C-d> <DEL>

"tnoremap <silent> kk <C-\><C-n>
