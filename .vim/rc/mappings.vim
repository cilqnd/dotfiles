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
nnoremap <silent> <Leader>tr :<C-u>setlocal relativenumber! relativenumber?<CR>
nnoremap <silent> <Leader>tl :<C-u>setlocal cursorline! cursorline?<CR>
nnoremap <silent> <Leader>tc :<C-u>setlocal cursorcolumn! cursorcolumn?<CR>
nnoremap <silent> <Leader>tf :<C-u>setlocal foldenable! foldenable?<CR>
nnoremap <silent> <Leader>tn :<C-u>setlocal number! number?<CR>
nnoremap <silent> <Leader>ta :<C-u>setlocal autochdir! autochdir?<CR>
nnoremap <silent> <Leader>ti :<C-u>setlocal ignorecase! ignorecase? smartcase! smartcase?<CR>
nnoremap <silent> <Leader>tw :<C-u>setlocal wrapscan! wrapscan?<CR>
nnoremap <silent> <Leader><Leader>tl :<C-u>setlocal list! list?<CR>
nnoremap <silent> <Leader><Leader>ts :<C-u>setlocal spell! spell?<CR>
" }}}

" Vim {{{
nnoremap <silent> <Leader>ve :<C-u>edit $VIM_CONF<CR>
nnoremap <silent> <Leader>vs :<C-u>source $MYVIMRC<CR>:<C-u>nohlsearch<CR>

" Viminfo {{{
nnoremap <Leader>vo :<C-u>Oldfiles<Space>
" }}}

" }}}

" Completion {{{
cnoremap <C-x> <C-r>=expand('%:p:h')<CR>/
" }}}

" Buffer {{{
nnoremap gb :<C-u>buffers<CR>:<C-u>buffer<Space>

nnoremap <Leader>bf :<C-u>find *
nnoremap <Leader>bF :<C-u>find <C-R>=fnameescape(expand('%:p:h')) . '/*'<CR>
nnoremap <Leader>bs :<C-u>sfind *
nnoremap <Leader>bS :<C-u>sfind <C-R>=fnameescape(expand('%:p:h')) . '/*'<CR>
nnoremap <Leader>bv :<C-u>vertical sfind *
nnoremap <Leader>bV :<C-u>vertical sfind <C-R>=fnameescape(expand('%:p:h')) . '/*'<CR>
nnoremap <Leader>bt :<C-u>tabfind *
nnoremap <Leader>bT :<C-u>tabfind <C-R>=fnameescape(expand('%:p:h')) . '/*'<CR>

nnoremap <Leader>bb :<C-u>buffer <C-z><S-Tab>
nnoremap <Leader>bB :<C-u>sbuffer <C-z><S-Tab>

nnoremap <silent> <C-k> :<C-u>bprevious<CR>
nnoremap <silent> [b :<C-u>bfirst<CR>
nnoremap <silent> <C-j> :<C-u>bnext<CR>
nnoremap <silent> ]b :<C-u>blast<CR>

nnoremap <Leader>bn :next <C-R>=fnameescape(expand('%:p:h')) . '/**'<CR>
" }}}

" Ctags {{{
nnoremap <Leader>j :tjump /
" }}}

" Grep {{{
nnoremap <Leader>gg :<C-u>Grep<Space>
nnoremap <Leader>gG :<C-u>VimGrep<Space>

nnoremap <Leader>go :<C-u>Occur<CR>
nnoremap <Leader>gm :<C-u>Moccur<CR>
nnoremap <Leader>g* :<C-u>StarOccur<CR>
" }}}

" Find {{{
nnoremap <Leader>ff :<C-u>Files<Space>
nnoremap <Leader>fd :<C-u>Dirs<Space>
" }}}

" Diff {{{
vnoremap <silent> [d :<C-u>DiffOrig<CR>
nnoremap <silent> ]d :diffoff!<CR>:wincmd p<CR>:close<CR>
" }}}

" Quickfix {{{
nnoremap <silent> <C-p> :<C-u>cprevious<CR>
nnoremap <silent> [q :<C-u>cfirst<CR> 
nnoremap <silent> <C-n> :<C-u>cnext<CR>
nnoremap <silent> ]q :<C-u>clast<CR>

nnoremap <script> <silent> <Leader>qt :<C-u>call ToggleQuickfix()<CR>
" }}}

" Location list {{{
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

" Replace {{{
nnoremap <Leader>rr :<C-u>Replace<Space>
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
