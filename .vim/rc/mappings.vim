" Must {{{
" Escape {{{
inoremap jj <ESC>
cnoremap <expr> j getcmdline()[getcmdpos()-2] ==# 'j' ? "\<BS>\<C-c>" : 'j'
vnoremap <C-j><C-j> <ESC>
"tnoremap <C-j><C-j> <C-\><C-n>
"tnoremap <C-j><C-j> <C-w>N
onoremap jj <ESC>
inoremap j<Space> j
onoremap j<Space> j
" }}}

" Swap Colon {{{
nnoremap : ;
nnoremap ; :
nnoremap q; q:
vnoremap : ;
vnoremap ; :
vnoremap q; q:
" }}}

" Toggle {{{
"nnoremap <silent> <Leader>r :<C-u>setlocal relativenumber! relativenumber?<CR>
"nnoremap <silent> <Leader>l :<C-u>setlocal cursorline! cursorline?<CR>
"nnoremap <silent> <Leader>c :<C-u>setlocal cursorcolumn! cursorcolumn?<CR>
"nnoremap <silent> <Leader>f :<C-u>setlocal foldenable! foldenable?<CR>
"nnoremap <silent> <Leader>n :<C-u>setlocal number! number?<CR>
"nnoremap <silent> <Leader>a :<C-u>setlocal autochdir! autochdir?<CR>
"nnoremap <silent> <Leader>i :<C-u>setlocal ignorecase! ignorecase?<CR>
"nnoremap <silent> <Leader>s :<C-u>setlocal smartcase! smartcase?<CR>
"nnoremap <silent> <Leadert>s :<C-u>setlocal spell! spell?<CR>
"nnoremap <silent> <Leadert>ws :<C-u>setlocal wrapscan! wrapscan?<CR>
" }}}

" Vimrc {{{
"nnoremap <silent> <Leader>ev :<C-u>tabedit $VIM_CONF<CR>
"nnoremap <silent> <Leader>sv :<C-u>source $MYVIMRC<CR>:<C-u>nohlsearch<CR>
nnoremap <silent> <C-s>e :<C-u>tabedit $VIM_CONF<CR>
nnoremap <silent> <C-s>s :<C-u>source $MYVIMRC<CR>:<C-u>nohlsearch<CR>
" }}}

" Completion {{{
cnoremap <C-x> <C-r>=expand('%:p:h')<CR>/
"cnoremap <C-z> <C-r>=expand('%:p:r')<CR>
" }}}

" Buffer {{{
"nnoremap <silent> <CR> :<C-u>update<CR>
"nnoremap <silent> <Leader>w :<C-u>update<CR>
"nnoremap <silent> <Leader>q :<C-u>q<CR>

nnoremap gb :<C-u>buffers<CR>:<C-u>buffer<Space>

nnoremap <Leader>f :<C-u>find *
nnoremap <leader>F :<C-u>find <C-R>=fnameescape(expand('%:p:h')) . '/.*'<CR>
nnoremap <Leader>s :<C-u>sfind *
nnoremap <leader>S :<C-u>sfind <C-R>=fnameescape(expand('%:p:h')) . '/*'<CR>
nnoremap <Leader>v :<C-u>vert sfind *
nnoremap <leader>V :<C-u>vert sfind <C-R>=fnameescapeexpand('%:p:h')) . '/*'<CR>
nnoremap <Leader>t :<C-u>tabfind *
nnoremap <leader>T :<C-u>tabfind <C-R>=fnameescape(expand('%:p:h')) . '/*'<CR>

nnoremap <leader>b :<C-u>buffer <C-z><S-Tab>
nnoremap <leader>B :<C-u>sbuffer <C-z><S-Tab>

nnoremap <silent> <C-j> :<C-u>bnext<CR>
nnoremap <silent> <C-k> :<C-u>bprevious<CR>

nnoremap <leader>j :tjump /

nnoremap <Leader>n :next <C-R>=fnameescape(expand('%:p:h')) . '/**'<CR>

" }}}

" Man {{{
"nnoremap <leader>m :Man<Space>
"nnoremap <leader>vm :vertical Man<Space>
" }}}

" Vim help {{{
"nnoremap <leader>h :help<Space>
"nnoremap <leader>vh :vertical help<Space>
" }}}

" Others {{{
"vnoremap v $h
nnoremap Y y$
nnoremap <silent> <ESC><ESC> :<C-u>nohlsearch<CR>
" }}}
" }}}

"inoremap <C-a> <HOME>
"inoremap <C-e> <END>
"inoremap <C-b> <LEFT>
"inoremap <C-f> <RIGHT>
"inoremap <C-h> <BS>
"inoremap <C-d> <DEL>
"inoremap <C-m> <CR>

" edit
"nnoremap <silent> <Leader>ed :<C-u>edit $DOTPATH<CR>
"nnoremap <silent> <Leader>ev :<C-u>edit $VIM_CONF<CR>

" source
"nnoremap <silent> <Leader>sov :<C-u>source $MYVIMRC<CR>:<C-u>nohlsearch<CR>
"nnoremap <silent> <Leader>sos :<C-u>source $HOME/.vim/sessions/session.vim<CR>

" ctags
"nnoremap <silent> <Leader>ctags :<C-u>!ctags -f $HOME/.ctags.d/tags `pwd`<CR><CR>

" shell
"nnoremap <silent> <Leader>shc :tab terminal ++curwin ++close<CR>
"nnoremap <silent> <Leader>shv :vertical terminal ++close<CR>
"nnoremap <silent> <Leader>shh :terminal ++close<CR>
"nnoremap <silent> <Leader>sht :tab terminal ++close<CR>

" tig
"nnoremap <silent> <Leader>tig :tab terminal ++close tig<CR>
"nnoremap <silent> <Leader>tlg :tab terminal ++close tig log -p %<CR>
"nnoremap <silent> <Leader>tbl :tab terminal ++close tig blame %<CR>

" buffers
"nnoremap <silent> <C-j> :<C-u>bnext<CR>
"nnoremap <silent> <C-k> :<C-u>bprevious<CR>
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

"nnoremap <silent> <Leader>w :<C-u>w<CR>
"nnoremap <silent> <Leader>wq :<C-u>wq<CR>
"nnoremap <silent> <Leader>q :<C-u>q<CR>

"nnoremap <silent> <Leader>ms :<C-u>mksession! $HOME/.vim/sessions/session.vim<CR>

"nnoremap * *N

" toggle
"nnoremap <Leader>tcc :<C-u>setlocal cursorcolumn! cursorcolumn?<CR>
"nnoremap <Leader>tcl :<C-u>setlocal cursorline! cursorline?<CR>
"nnoremap <Leader>tl :<C-u>setlocal list! list?<CR>
"nnoremap <Leader>tn :<C-u>setlocal number! number?<CR>
"nnoremap <Leader>tac :<C-u>setlocal autochdir! autochdir?<CR>

"cnoremap <C-a> <HOME>
"cnoremap <C-e> <END>
"cnoremap <C-b> <LEFT>
"cnoremap <C-f> <RIGHT>
"cnoremap <C-h> <BS>
"cnoremap <C-d> <DEL>
 
" vim: foldmethod=marker
