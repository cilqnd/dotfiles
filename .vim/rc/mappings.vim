inoremap jj <ESC>

tnoremap <C-s>n <C-w>:tabprevious<CR>
tnoremap <C-s>p <C-w>:tabnext<CR>

nnoremap ; :

nnoremap <silent> <Esc><Esc> :<C-u>nohlsearch<CR>

nnoremap <silent> <Leader>ev :<C-u>edit $MYVIMRC<CR>
nnoremap <silent> <Leader>ei :<C-u>edit $HOME/.inputrc<CR>
nnoremap <silent> <Leader>eb :<C-u>edit $HOME/.bashrc<CR><CR>
nnoremap <silent> <Leader>eg :<C-u>edit $HOME/gitconfig<CR>
nnoremap <silent> <Leader>egi :<C-u>edit $HOME/.gitignore<CR>
nnoremap <silent> <Leader>et :<C-u>edit $HOME/.tmux.conf<CR>
nnoremap <silent> <Leader>etig :<C-u>edit $HOME/.tigrc<CR>

nnoremap <silent> <Leader>rt :<C-u>!ctags -f $HOME/.ctags.d/tags `pwd`<CR><CR>
nnoremap <silent> <Leader>rv :<C-u>source $MYVIMRC<CR>:<C-u>nohlsearch<CR>
nnoremap <silent> <Leader>ri :<C-u>!bind -p $HOME/.inputrc<CR><CR>
nnoremap <silent> <Leader>rb :<C-u>!source $HOME/.bashrc<CR><CR>

nnoremap <silent> <Leader>w :<C-u>w<CR>
nnoremap <silent> <Leader>wq :<C-u>wq<CR>
nnoremap <silent> <Leader>q :<C-u>q<CR>

nnoremap <silent> <Leader>bash :terminal ++curwin ++close<CR>
nnoremap <silent> <Leader>sh :terminal ++close<CR>
nnoremap <silent> <Leader>vsh :vertical terminal ++close<CR>
nnoremap <silent> <Leader>tig :vertical terminal ++close tig --all<CR>

nnoremap <Leader>> <C-w>10>
nnoremap <Leader>< <C-w>10<
nnoremap <Leader>+ <C-w>10+
nnoremap <Leader>- <C-w>10-

nnoremap <Leader>ms :<C-u>mksession! $HOME/.vim/sessions/session.vim
nnoremap <Leader>ss :<C-u>source $HOME/.vim/sessions/session.vim

nnoremap <C-s>n gt
nnoremap <C-s>p gT

nnoremap <C-s>l :<C-u>setlocal cursorline! cursorcolumn!<CR>

nnoremap <silent> <Leader>l :<C-u>setlocal list!<CR>
