" Leader {{{
let g:mapleader = "\<Space>"
let g:maplocalleader = ","

nnoremap [lsp] <Nop>
nmap <Leader>l [lsp]

"nnoremap [toggle] <Nop>
"nmap <Leader>o [toggle]
"
"nnoremap [vim] <Nop>
"nmap <Leader>v [vim]
"
"nnoremap [buffer] <Nop>
"nmap <Leader>b [buffer]
"
"nnoremap [grep] <Nop>
"nmap <Leader>g [grep]
"
"nnoremap [find] <Nop>
"nmap <Leader>f [find]
"
"nnoremap [quickfix] <Nop>
"nmap <Leader>q [quickfix]
"
"nnoremap [locationlist] <Nop>
"nmap <Leader>l [locationlist]
"
"nnoremap [search] <Nop>
"nmap <Leader>s [search]
"
"nnoremap [netrw] <Nop>
"nmap <Leader>n [netrw]
"
"nnoremap [tig] <Nop>
"nmap <Leader>t [tig]
"
"nnoremap [diff] <Nop>
"nmap <Leader>d [diff]
"
"nnoremap [docker] <Nop>
"nmap <Leader>d [docker]
"
"nnoremap [ranger] <Nop>
"nmap <Leader>r [ranger]
"
"nnoremap [fzf] <Nop>
"nmap <Leader>z [fzf]
"
"nnoremap [memo] <Nop>
"nmap <Leader>m [memo]
"
"nnoremap [jq] <Nop>
"nmap <Leader>j [jq]
" }}}

" Nop {{{
nnoremap Q <Nop>
nnoremap ZQ <Nop>
" }}}

" Escape {{{
inoremap jj <ESC>
onoremap jj <ESC>
"vnoremap <C-j><C-j> <ESC>
"tnoremap <C-j><C-j> <C-\><C-n>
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
"nnoremap <silent> <Leader>vT :<C-u>tabedit<CR>
nnoremap <silent> <Leader>vt :<C-u>tab split<CR>

" Replace {{{
nnoremap <Leader>vR :<C-u>Replace<Space>
nnoremap <Leader>vT :<C-u>RemoveTrailingWhiteSpace<CR>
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

nnoremap <Leader>vo :<C-u>Oldfiles<Space>

"execute "set <M-k>=\ek"
"execute "set <M-j>=\ej"
"execute "set <M-l>=\el"
"execute "set <M-h>=\eh"
"
"execute "set <M-K>=\eK"
"execute "set <M-J>=\eJ"
"execute "set <M-L>=\eL"
"execute "set <M-H>=\eH"
"
"nnoremap <M-k> <C-w>+
"nnoremap <M-j> <C-w>-
"nnoremap <M-l> <C-w><
"nnoremap <M-h> <C-w>>

nnoremap <Up> "zdd<Up>"zP
nnoremap <Down> "zdd"zp

vnoremap <Up> "zx<Up>"zP`[V`]
vnoremap <Down> "zx"zp`[V`]

nnoremap j gj
nnoremap k gk
vnoremap j gj
vnoremap k gk
nnoremap gj j
nnoremap gk k
vnoremap gj j
vnoremap gk k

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
nnoremap <Leader>cc :call system("rg --files \| ctags -L - -f .tags")<CR>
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
nnoremap <script> <silent> <Leader>llt :<C-u>call ToggleLocationlist()<CR>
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
nnoremap <silent> <Leader>nl :20Lexplore<CR>
nnoremap <silent> <Leader>ns :<C-u>Sexplore<CR>
nnoremap <silent> <Leader>nv :<C-u>Vexplore<CR>
nnoremap <silent> <Leader>nr :<C-u>Rexplore<CR>
" }}}

" Tig {{{
nnoremap <silent> <Leader>tt :<C-u>silent !tig<CR>:redraw!<CR>
nnoremap <silent> <Leader>tb :<C-u>silent !tig blame +<C-r>=line('.')<CR> %<CR>:redraw!<CR>
nnoremap <silent> <Leader>tl :<C-u>silent !tig %<CR>:redraw!<CR>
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
nnoremap <silent> <Leader>dd :<C-u>silent !lazydocker<CR>:redraw!<CR>
" }}}

" Ranger {{{
nnoremap <silent> <Leader>rr :call Ranger()<CR>
" }}}

" Fzf {{{
nnoremap <silent> <Leader>zf :call FzfFiles()<CR>
nnoremap <silent> <Leader>zg :call FzfGrep()<CR>
nnoremap <silent> <Leader>zc :call FzfCtags()<CR>
" }}}

" Memo {{{
nnoremap <Leader>mm :<C-u>Memo<CR>
" }}}

" jq {{{
nnoremap <Leader>JJ :call FormatJson()<CR>
" }}}

inoremap <expr> <C-j> ("\<C-n>")
inoremap <expr> <C-k> ("\<C-p>")

" Others {{{
"cnoremap <C-a> <HOME>
"cnoremap <C-e> <END>
"cnoremap <C-b> <LEFT>
"cnoremap <C-f> <RIGHT>
"cnoremap <C-h> <BS>
"cnoremap <C-d> <DEL>
" }}}

" vim: foldmethod=marker
