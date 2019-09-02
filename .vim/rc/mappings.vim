" Nop {{{
nnoremap Q <Nop>
" }}}

" Escape {{{
inoremap jj <ESC>
cnoremap <expr> j getcmdline()[getcmdpos()-2] ==# 'j' ? "\<BS>\<C-c>" : 'j'
vnoremap <C-j><C-j> <ESC>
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

tnoremap <C-w>: <C-w>;
tnoremap <C-w>; <C-w>:
tnoremap <C-w>q; <C-w>:<C-f>
" }}}

" Toggle {{{
nnoremap <silent> <C-s>r :<C-u>setlocal relativenumber! relativenumber?<CR>
nnoremap <silent> <C-s>l :<C-u>setlocal cursorline! cursorline?<CR>
nnoremap <silent> <C-s>c :<C-u>setlocal cursorcolumn! cursorcolumn?<CR>
nnoremap <silent> <C-s>f :<C-u>setlocal foldenable! foldenable?<CR>
nnoremap <silent> <C-s>n :<C-u>setlocal number! number?<CR>
nnoremap <silent> <C-s>a :<C-u>setlocal autochdir! autochdir?<CR>
nnoremap <silent> <C-s>i :<C-u>setlocal ignorecase! ignorecase? smartcase! smartcase?<CR>
nnoremap <silent> <C-s>w :<C-u>setlocal wrapscan! wrapscan?<CR>

"nnoremap <silent> <C-s>l :<C-u>setlocal list! list?<CR>
"nnoremap <silent> <C-s>s :<C-u>setlocal spell! spell?<CR>
" }}}

" Vimrc {{{
nnoremap <silent> <C-s>e :<C-u>tabedit $VIM_CONF<CR>
nnoremap <silent> <C-s>s :<C-u>source $MYVIMRC<CR>:<C-u>nohlsearch<CR>
" }}}

" Completion {{{
cnoremap <C-x> <C-r>=expand('%:p:h')<CR>/
" }}}

" Buffer {{{
nnoremap gb :<C-u>buffers<CR>:<C-u>buffer<Space>

nnoremap <Leader>f :<C-u>find *
nnoremap <Leader>F :<C-u>find <C-R>=fnameescape(expand('%:p:h')) . '/*'<CR>
nnoremap <Leader>s :<C-u>sfind *
nnoremap <Leader>S :<C-u>sfind <C-R>=fnameescape(expand('%:p:h')) . '/*'<CR>
nnoremap <Leader>v :<C-u>vertical sfind *
nnoremap <Leader>V :<C-u>vertical sfind <C-R>=fnameescape(expand('%:p:h')) . '/*'<CR>
nnoremap <Leader>t :<C-u>tabfind *
nnoremap <Leader>T :<C-u>tabfind <C-R>=fnameescape(expand('%:p:h')) . '/*'<CR>

nnoremap <Leader>b :<C-u>buffer <C-z><S-Tab>
nnoremap <Leader>B :<C-u>sbuffer <C-z><S-Tab>

nnoremap <silent> [b :<C-u>bprevious<CR>
nnoremap <silent> [B :<C-u>bfirst<CR>
nnoremap <silent> ]b :<C-u>bnext<CR>
nnoremap <silent> ]B :<C-u>blast<CR>

nnoremap <Leader>j :tjump /

nnoremap <Leader>n :next <C-R>=fnameescape(expand('%:p:h')) . '/**'<CR>
" }}}

" Grep {{{
nnoremap <Leader>g :<C-u>Grep<Space>
nnoremap <Leader>G :<C-u>VimGrep<Space>

nnoremap <Leader>oc :<C-u>Occur<CR>
nnoremap <Leader>mo :<C-u>Moccur<CR>
nnoremap <Leader>* :<C-u>StarOccur<CR>
" }}}

" Search {{{
nnoremap <Leader><Leader>f :<C-u>Files<Space>
nnoremap <Leader><Leader>d :<C-u>Dirs<Space>
" }}}

" Diff {{{
nnoremap [d :<C-u>DiffOrig<CR>
nnoremap ]d :diffoff!<CR>:wincmd p<CR>:close<CR>
" }}}

" QuickFix {{{
nnoremap <silent> [q :<C-u>cprevious<CR>
nnoremap <silent> [Q :<C-u>cfirst<CR> 
nnoremap <silent> ]q :<C-u>cnext<CR>
nnoremap <silent> ]Q :<C-u>clast<CR>
" }}}

" LocationList {{{
nnoremap <silent> [gq :<C-u>lprevious<CR>
nnoremap <silent> [gQ :<C-u>lfirst<CR> 
nnoremap <silent> ]gq :<C-u>lnext<CR>
nnoremap <silent> ]gQ :<C-u>llast<CR>
" }}}

" Others {{{
nnoremap Y y$
nnoremap <silent> <ESC><ESC> :<C-u>nohlsearch<CR>
" }}}

" Search {{{
nnoremap n nzz
nnoremap N Nzz
nnoremap * *Nzz
nnoremap # #Nzz
nnoremap g* g*Nzz
nnoremap g# g#Nzz
" }}}

" Viminfo {{{
nnoremap <Leader>of :<C-u>Oldfiles<Space>
" }}}

" Replace {{{
nnoremap <Leader>r :<C-u>Replace<Space>
" }}}

" Others {{{
"cnoremap <C-a> <HOME>
"cnoremap <C-e> <END>
"cnoremap <C-b> <LEFT>
"cnoremap <C-f> <RIGHT>
"cnoremap <C-h> <BS>
"cnoremap <C-d> <DEL>
" }}}
 
" vim: foldmethod=marker
