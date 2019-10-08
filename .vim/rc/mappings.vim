" Leader {{{
let g:mapleader = "\<Space>"
let g:maplocalleader = ","
" }}}

" Nop {{{
nnoremap Q <Nop>
nnoremap ZQ <Nop>
" }}}

" Escape {{{
inoremap jj <ESC>
onoremap jj <ESC>
vnoremap <C-j><C-j> <ESC>
tnoremap <C-j><C-j> <C-\><C-n>
cnoremap <expr> j getcmdline()[getcmdpos()-2] ==# 'j' ? "\<BS>\<C-c>" : 'j'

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
nnoremap <silent> <Leader>oa :<C-u>setlocal autochdir! autochdir?<CR>
nnoremap <silent> <Leader>oc :<C-u>setlocal cursorcolumn! cursorcolumn?<CR>
nnoremap <silent> <Leader>of :<C-u>setlocal foldenable! foldenable?<CR>
nnoremap <silent> <Leader>oi :<C-u>setlocal ignorecase! ignorecase? smartcase! smartcase?<CR>
nnoremap <silent> <Leader>ol :<C-u>setlocal cursorline! cursorline?<CR>
nnoremap <silent> <Leader>oL :<C-u>setlocal list! list?<CR>
nnoremap <silent> <Leader>on :<C-u>setlocal number! number?<CR>
nnoremap <silent> <Leader>op :<C-u>setlocal paste! paste?<CR>
nnoremap <silent> <Leader>or :<C-u>setlocal relativenumber! relativenumber?<CR>
nnoremap <silent> <Leader>os :<C-u>setlocal spell! spell?<CR>
nnoremap <silent> <Leader>ow :<C-u>setlocal wrapscan! wrapscan?<CR>
" }}}

" Vim {{{
nnoremap <silent> <Leader>ve :<C-u>edit $VIM_CONF<CR>
nnoremap <silent> <Leader>vs :<C-u>update<CR>:<C-u>source $MYVIMRC<CR>:<C-u>nohlsearch<CR>
nnoremap <silent> <Leader>vu :<C-u>update<CR>

" Replace {{{
nnoremap <Leader>vr :<C-u>Replace<Space>
nnoremap <Leader>vt :<C-u>RemoveTrailingWhiteSpace<CR>
" }}}

" Comment {{{
nnoremap <silent> <LocalLeader>c :call ToggleComment()<CR>
vnoremap <silent> <LocalLeader>c :call ToggleComment()<CR>
" }}}

nnoremap Y y$

nnoremap x "_x
nnoremap s "_s

nnoremap + <C-a>
nnoremap - <C-x>

nnoremap <silent> <C-l> :<C-u>nohlsearch<CR><C-l>

nnoremap <C-M-j> "zdd"zp
nnoremap <C-M-k> "zdd<Up>"zP

nnoremap <Leader>vo :<C-u>Oldfiles<Space>

nnoremap <M-j> <C-w>+
nnoremap <M-k> <C-w>-
nnoremap <M-h> <C-w><
nnoremap <M-l> <C-w>>

vnoremap <C-M-j> "zx"zp`[V`]
vnoremap <C-M-k> "zx<Up>"zP`[V`]

vnoremap / "zy/<C-r>z<CR>N
" }}}

" Completion {{{
cnoremap <C-x> <C-r>=expand('%:p:h')<CR>/
cnoremap <C-z> <C-r>=expand('%:p:r')<CR>
" }}}

" Buffer {{{
nnoremap <Leader>bq :<C-u>Buffers<Space>
nnoremap <Leader>bl :<C-u>buffers<CR>:<C-u>buffer<Space>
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
nnoremap <Leader>bn :next <C-R>=fnameescape(expand('%:p:h')) . '/**'<CR>

nnoremap <silent> <C-k> :<C-u>bprevious<CR>
nnoremap <silent> [b :<C-u>bfirst<CR>
nnoremap <silent> <C-j> :<C-u>bnext<CR>
nnoremap <silent> ]b :<C-u>blast<CR>
" }}}

" Ctags {{{
nnoremap <Leader>cc :call system("rg --files \| ctags -L -")<CR>
nnoremap <Leader>cj :tjump /
" }}}

" Grep {{{
nnoremap <Leader>gg :<C-u>Grep<Space>
nnoremap <Leader>gl :<C-u>GrepLocalDir<Space>
nnoremap <Leader>gm :<C-u>call MGrep()<CR>
nnoremap <Leader>g8 :<C-u>call StarGrep()<CR>
nnoremap <Leader>gG :<C-u>VimGrep<Space>
nnoremap \ :<C-u>/ %<Home>noautocmd lvimgrep /
nnoremap <Leader>go :<C-u>call Occur()<CR>
nnoremap <Leader>gM :<C-u>call Moccur()<CR>
nnoremap <Leader>g* :<C-u>call StarOccur()<CR>
" }}}

" Find {{{
nnoremap <Leader>ff :<C-u>Files<Space>
nnoremap <Leader>fd :<C-u>Dirs<Space>
" }}}

" Quickfix {{{
nnoremap <silent> <C-p> :<C-u>cprevious<CR>
nnoremap <silent> [q :<C-u>cfirst<CR>
nnoremap <silent> <C-n> :<C-u>cnext<CR>
nnoremap <silent> ]q :<C-u>clast<CR>
nnoremap <script> <silent> <Leader>qt :<C-u>call ToggleQuickfix()<CR>
" }}}

" Locationlist {{{
nnoremap <silent> <C-M-p> :<C-u>lprevious<CR>
nnoremap <silent> [Q :<C-u>lfirst<CR>
nnoremap <silent> <C-M-n> :<C-u>lnext<CR>
nnoremap <silent> ]Q :<C-u>llast<CR>
nnoremap <script> <silent> <Leader>ll :<C-u>call ToggleLocationlist()<CR>
" }}}

" Search {{{
nnoremap n nzz
nnoremap N Nzz
nnoremap * *Nzz
nnoremap # #Nzz
nnoremap g* g*Nzz
nnoremap g# g#Nzz
" }}}

" Netrw {{{
nnoremap <silent> <Leader>ne :<C-u>Explore<CR>
nnoremap <silent> <Leader>nl :<C-u>Lexplore<CR>
nnoremap <silent> <Leader>ns :<C-u>Sexplore<CR>
nnoremap <silent> <Leader>nv :<C-u>Vexplore<CR>
nnoremap <silent> <Leader>nr :<C-u>Rexplore<CR>
"nnoremap <silent> <Leader>nl :<C-u>Lexplore <C-r>=expand('%:p:h')<CR><CR>
" }}}

" Tig {{{
nnoremap <silent> <Leader>tt :<C-u>!tig --all<CR>:redraw!<CR>
nnoremap <silent> <Leader>tb :<C-u>!tig blame +<C-r>=line('.')<CR> %<CR>:redraw!<CR>
nnoremap <silent> <Leader>tl :<C-u>!tig %<CR>:redraw!<CR>
nnoremap <Leader>ts :<C-u>" %<HOME>silent !tig -S"
" }}}

" Diff {{{
nnoremap <silent> [d :<C-u>!git difftool %<CR>:redraw!<CR>
if &diff
    nnoremap <silent> ]d :<C-u>cquit<CR>
endif

nnoremap <silent> [D :<C-u>DiffOrig<CR>
nnoremap <silent> ]D :<C-u>diffoff!<CR>:wincmd p<CR>:close<CR>
" }}}

" Docker {{{
nnoremap <Leader>dd :<C-u>tab terminal ++close lazydocker<CR>
" }}}

" Ranger {{{
nnoremap <Leader>rr :call RangerExplorer()<CR>
" }}}

" Fzf {{{
nnoremap <Leader>zf :call FzfFiles()<CR>
nnoremap <Leader>zg :call FzfGrep()<CR>
nnoremap <Leader>zc :call FzfCtags()<CR>
" }}}

" Memo {{{
nnoremap <Leader>mm :<C-u>Memo<CR>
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
