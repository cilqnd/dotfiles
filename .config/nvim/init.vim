syntax enable
filetype plugin indent on
set nocompatible
colorscheme desert

" Encoding {{{
set encoding=utf-8
set fileencodings=utf-8
set fileformats=unix,mac,dos
scriptencoding utf-8
" }}}

" Search {{{
set hlsearch
set incsearch
set ignorecase
set smartcase
set wrapscan
" }}}

" Tab {{{
set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab
set smarttab
set autoindent
"set smartindent
" }}}

" Fold {{{
set nofoldenable
set foldmethod=indent
set foldlevel=0
"set foldlevel=1
"set foldnestmax=2
"set foldcolumn=2
" }}}

" Backup {{{
"set backup
"set writebackup
"set backupdir=$HOME/.vim/backup
"set directory=$HOME/.vim/swap
"set undofile
"set undodir=$HOME/.vim/undo
"set undolevels=1000
"set undoreload=10000
"set viminfo& viminfo+=n$HOME/.vim/viminfo
"set patchmode=.orig
" }}}

" Wildmenu {{{
set wildcharm=<C-z>
set wildmenu
set wildmode=full
set wildignorecase

" Git {{{
set wildignore& wildignore+=*/.git/*
" }}}
" Node {{{
set wildignore+=*/node_modules/*
" }}}
" Mac {{{
set wildignore+=.DS_Store
" }}}
" Vim {{{
set wildignore+=*/.vim/pack/*,*/.vim/undo/*,*/.vim/sessions/*
set wildignore+=viminfo,*~,*.tmp,*.un~,*.swp,*.swo,*.swn,*.orig,.netrwhist
" }}}
" Ctags {{{
set wildignore+=tags
" }}}

" }}}

" Bell {{{
set visualbell
"set errorbells
"set belloff=all
" }}}

" Completion {{{
set pumheight=10
"set pumwidth=15
set completeopt& completeopt+=menuone,longest,preview
" }}}

" Buffer {{{
set path=.,,**
set autoread
set autowrite
set hidden
set switchbuf=useopen
" }}}

" Session {{{
set sessionoptions& sessionoptions+=resize
" }}}

" Terminal {{{
set termwinkey=<C-w>
set termguicolors
" }}}

" Window {{{
set nonumber
set splitbelow
set splitright
set noequalalways
set fillchars& fillchars+=vert:\│,fold:-,diff:-
" }}}

" Match {{{
set showmatch
set matchtime=1
" }}}

" Design {{{
set wrap
set textwidth=0
set laststatus=2
set statusline=%!StatusLine('')
set showtabline=2
set showcmd
set cmdheight=2
set showmode
set modeline
set ruler
set listchars=tab:>-,trail:-,nbsp:%,extends:>,precedes:<,eol:<
set signcolumn=auto
set display=lastline,uhex
" }}}

" Short Message {{{
set shortmess& shortmess+=I
" }}}

" Scroll {{{
set nostartofline
"set scrolloff=999
" }}}

" Grep {{{
if executable('rg')
    set grepprg=rg\ --vimgrep\ --no-heading\ --hidden\ --ignore-file\ ~/.gitconfig.d/.gitignore\ --glob\ '!.git'
    set grepformat=%f:%l:%c:%m
endif
" }}}

" Ctags {{{
set tags=./tags,tags;
" }}}

" Diff {{{
set diffopt& diffopt+=algorithm:histogram,indent-heuristic
" }}}

" Timeout {{{
set timeout
set timeoutlen=2000
set ttimeoutlen=50
" }}}

" Others {{{
"set background=dark
set whichwrap=b,s,h,l,<,>,[,]
set ttyfast
set lazyredraw
set confirm
set backspace=2
"set clipboard& clipboard+=unnamed,autoselect
set history=100
set virtualedit& virtualedit+=block
set synmaxcol=256
set nojoinspaces
" }}}

" Netrw {{{
let g:netrw_banner = 0
let g:netrw_liststyle = 0
let g:netrw_preview = 1
let g:netrw_altfile = 1
" splitright, splitbelowを有効にしているため、preview時にnetrw_altv, netrw_altoを有効にすると逆になる？
let g:netrw_altv = 1
let g:netrw_alto = 1
let g:netrw_fastbrowse = 0
let g:netrw_hide = 1
let g:netrw_list_hide = netrw_gitignore#Hide($HOME . '/.gitconfig.d/.gitignore')
let g:netrw_sizestyle = 'H'
let g:netrw_menu = 0
"let g:netrw_winsize = 50
let g:netrw_special_syntax = 1
"let g:netrw_bufsettings = 'noma nomod nowrap ro nobl'
" }}}

" Leader {{{
let g:mapleader = "\<Space>"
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
"nnoremap <silent> <Leader>ve :<C-u>edit $VIM_CONF<CR>
"nnoremap <silent> <Leader>vs :<C-u>update<CR>:<C-u>source $MYVIMRC<CR>:<C-u>nohlsearch<CR>
nnoremap <silent> <Leader>vu :<C-u>update<CR>

" Replace {{{
nnoremap <Leader>vr :<C-u>Replace<Space>
nnoremap <Leader>vt :<C-u>RemoveTrailingWhiteSpace<CR>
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
nnoremap \ :<C-u>/ %<Home>lvimgrep /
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
"nnoremap <Leader>xf :call Fzf()<CR>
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

" highlight {{{
highlight CursorColumn     cterm=bold
highlight CursorLine       cterm=bold
highlight CursorLineNr     cterm=bold
highlight DiffAdd          cterm=NONE    ctermfg=NONE ctermbg=22      gui=NONE      guifg=NONE    guibg=#005f00
highlight DiffChange       cterm=NONE    ctermfg=NONE ctermbg=17      gui=NONE      guifg=NONE    guibg=#00005f
highlight DiffDelete       cterm=bold    ctermfg=197  ctermbg=52      gui=bold      guifg=#ff005f guibg=#5f0000
highlight DiffText         cterm=bold    ctermfg=NONE ctermbg=21      gui=bold      guifg=NONE    guibg=#0000ff
highlight EndOfBuffer      cterm=NONE    ctermfg=240  ctermbg=NONE    gui=NONE      guifg=#444444 guibg=NONE
highlight ExtraWhitespace                             ctermbg=DarkRed                             guibg=DarkRed
highlight Folded           cterm=NONE    ctermfg=242  ctermbg=234     gui=NONE      guifg=#6c6c6c guibg=NONE
highlight FoldColumn       cterm=NONE    ctermfg=242  ctermbg=234     gui=NONE      guifg=#6c6c6c guibg=#262626
highlight IdeographicSpace                            ctermbg=DarkRed                             guibg=DarkRed
highlight LineNr           cterm=NONE    ctermfg=242  ctermbg=234     gui=NONE      guifg=#6c6c6c guibg=#262626
highlight ModeMsg          cterm=NONE    ctermfg=235  ctermbg=108     gui=bold      guifg=#5FAFAF guibg=#262626
highlight Normal           cterm=NONE    ctermfg=NONE ctermbg=NONE    gui=NONE      guifg=NONE    guibg=NONE
highlight Pmenu            cterm=NONE    ctermfg=255  ctermbg=238                   guifg=#eeeeee guibg=#444444
highlight PmenuSel         cterm=NONE    ctermfg=15   ctermbg=63                    guifg=#ffffff guibg=#5f5fff
highlight Search                         ctermfg=15   ctermbg=135                   guifg=#ffffff guibg=#af5fff
highlight StatusLine       cterm=NONE    ctermfg=160  ctermbg=231     gui=underline guifg=#6C6C6C guibg=#262626
highlight StatusLineNC     cterm=NONE    ctermfg=160  ctermbg=231     gui=underline guifg=#444444 guibg=#262626
highlight StatusLineTerm   cterm=NONE    ctermfg=160  ctermbg=231     gui=underline guifg=#6C6C6C guibg=#262626
highlight StatusLineTermNC cterm=NONE    ctermfg=160  ctermbg=231     gui=underline guifg=#444444 guibg=#262626
highlight TabLine          cterm=NONE    ctermfg=101  ctermbg=238     gui=underline guifg=#6C6C6C guibg=#262626
highlight TabLineFill      cterm=NONE    ctermfg=238  ctermbg=238     gui=underline guifg=#6C6C6C guibg=#262626
highlight TabLineSel       cterm=NONE    ctermfg=235  ctermbg=101     gui=underline guifg=#BCBCBC guibg=#444444
highlight Terminal         cterm=NONE    ctermfg=NONE ctermbg=NONE    gui=NONE      guifg=NONE    guibg=#191919
highlight Title            cterm=NONE    ctermfg=231  ctermbg=NONE    gui=bold      guifg=#ffffff guibg=NONE
highlight VertSplit        cterm=NONE    ctermfg=238  ctermbg=238     gui=NONE      guifg=#444444 guibg=#262626
highlight Visual           cterm=reverse                                                          guibg=#303030
" }}}

" match {{{
call matchadd('ExtraWhitespace', '\s\+$')
call matchadd('IdeographicSpace', '　')
" }}}

" Grep {{{
function! Grep(args)
    execute 'silent! grep! ' . a:args . ' | redraw!'
endfunction

function! GrepLocalDir(args)
    execute 'silent! grep! ' . a:args . ' %:p:h | redraw!'
endfunction

function! MGrep()
    execute 'silent! grep! ' . @/ . ' | redraw!'
endfunction

function! StarGrep()
    execute 'silent! grep! ' . expand('<cword>') . ' | redraw!'
endfunction

function! VimGrep(pattern, path)
    execute 'silent! vimgrep /' . a:pattern . '/j ' . a:path
endfunction

" @/は*:let-register* *:let-@*
" Occurという名前はoccur.vim(https://www.vim.org/scripts/script.php?script_id=2262)から。
function! Occur()
    execute 'silent! vimgrep /' . @/ . '/j %'
endfunction

function! Moccur()
    cclose
    cexpr ''
    execute 'bufdo silent! vimgrepadd /' . @/ . '/j %'
    topleft cwindow
endfunction

function! StarOccur()
    cclose
    cexpr ''
    execute 'bufdo silent! vimgrepadd /' . expand('<cword>') . '/j %'
    topleft cwindow
endfunction
" }}}

" Buffer {{{
function! Buffers(...)
    let files = execute('filter /' . join(a:000, '') . '/ buffers')
    let files = files[1:]
    let files = split(files, '\n')

    let candidate = []
    for file in files
        let file = substitute(file, '^.*"\(.*\)".*$', '\1', '')
        if match(file, '.\+\.\a\+$') >= 0
            let candidate = add(candidate, file)
        endif
    endfor

    set errorformat=%f
    cexpr candidate
    topleft cwindow
    set errorformat&
    "wincmd p
    "execute 'normal! ^6'
endfunction
" }}}

" Quickfix {{{
function! ToggleQuickfix()
    let old_last_winnr = winnr('$')
    topleft cwindow
    if old_last_winnr == winnr('$')
        cclose
    endif
endfunction
" }}}

" Locationlist {{{
function! ToggleLocationlist()
    let old_last_winnr = winnr('$')
    rightbelow lwindow
    if old_last_winnr == winnr('$')
        lclose
    endif
endfunction
" }}}

" Search {{{
function! Find(type, ...)
    if executable('fd')
        let find_cmd = 'fd --type ' . a:type . ' --ignore-case --hidden --ignore-file ~/.gitconfig.d/.gitignore --exclude .git '
    else
        if a:type == 'file'
            let type = 'f'
        elseif a:type == 'directory'
            let type = 'd'
        endif
        let find_cmd = 'find . -type ' . type . ' -name '
    endif

    set errorformat=%f

    if a:0 >=1
        let cmd = find_cmd . join(a:000, '')
    else
        let cmd = find_cmd
    endif

    cexpr system(cmd)
    topleft cwindow
    set errorformat&
endfunction
" }}}

" Completion {{{
function! Omnifunc()
    if &l:omnifunc == ''
        setlocal omnifunc=syntaxcomplete#Complete
    endif
endfunction
" }}}

" Viminfo {{{
function! Oldfiles(...)
    let files = execute('filter /' . join(a:000, '') . '/ oldfiles')
    let files = files[1:]
    let files = split(files, '\n')

    let rel_path = fnamemodify(getcwd(), ':~')

    let candidate = []
    for file in files
        let file = split(file, ' ')[1]
        if stridx(file, rel_path) >= 0 && match(file, '.\+\.\a\+$') >= 0
            let candidate = add(candidate, file)
        endif
    endfor

    set errorformat=%f
    cexpr candidate
    topleft cwindow
    set errorformat&
    "wincmd p
endfunction
" }}}

" StatusLine {{{
function! StatusLine(mode_name) abort
    if a:mode_name == ''
        let line = ' B:%n F:%t %M %R%= C:%c L:%l/%L %p%% '
    elseif a:mode_name == 'INSERT'
        let line = ' INSERT B:%n F:%t %M %R%= C:%c L:%l/%L %p%% '
    elseif a:mode_name == 'QUICKFIX'
        let line = ' B:%n ' . a:mode_name . ' Hits:%l/%L %p%% M:%M %R '
    else
        let line = ' B:%n ' . a:mode_name . ' C:%c L:%l/%L %p%% M:%M %R '
    endif

    return line
endfunction
" }}}

" Replace {{{
function! Replace(pattern, string)
    execute '%substitute/' . a:pattern . '/' . a:string . '/ecgl'
endfunction
" }}}

" Diff {{{
function! DiffOrig()
    vertical new
    setlocal buftype=nofile
    setlocal noswapfile
    read ++edit #
    0d_
    diffthis
    wincmd p
    diffthis
endfunction
" }}}

" Ranger {{{
function! RangerExplorer()
    exec "silent !ranger --choosefile=/tmp/vim_ranger_current_file " . expand("%:p:h")
    if filereadable('/tmp/vim_ranger_current_file')
        exec 'edit ' . system('cat /tmp/vim_ranger_current_file')
        call system('rm /tmp/vim_ranger_current_file')
    endif
    "execute 'silent !ranger ' . expand('%:p:h')
    redraw!
endfunction
" }}}

" Fzf {{{
function! Fzf()
    "nnoremap <Leader>X :<C-u>silent !fzf-tmux<CR>
    "let file = execute('terminal ++close fzf-tmux')
    "let file = execute('!fzf-tmux')
    "echo file
    "echo 'file'
    " redraw!
endfunction
" }}}

" Others {{{
function! Gitcd() abort
    let s:gitdir = system('git rev-parse --show-toplevel')
    execute 'lcd ' . s:gitdir
    execute 'pwd'
endfunction

function! ImeOff()
    if has('mac')
        call system('osascript -e "tell application \"System Events\" to key code 102"')
    endif
endfunction

function! Memo()
    let l:memo_dir = $HOME . '/memo' . strftime('/%Y/%m')
    if !isdirectory(l:memo_dir)
        call mkdir(l:memo_dir, 'p')
    endif

    let l:filename = input('Set memo file extention: ', l:memo_dir.strftime('/%Y-%m-%d-%H%M%S.'))
    if l:filename != ''
        execute 'edit ' . l:filename
    endif
endfunction
" }}}

augroup AutoCmd
    autocmd!
augroup END

" Vim {{{
autocmd AutoCmd FileType help setlocal statusline=%!StatusLine('HELP')
autocmd AutoCmd FileType man setlocal statusline=%!StatusLine('MAN')

autocmd AutoCmd InsertEnter * setlocal statusline=%!StatusLine('INSERT')
autocmd AutoCmd InsertLeave * setlocal statusline&
" }}}

" Buffer {{{
command! -nargs=? -complete=file Buffers call Buffers(<f-args>)
" }}}

" Terminal {{{
" %!は:help statusline
"autocmd AutoCmd TerminalOpen * setlocal statusline=%!StatusLine('TERMINAL')
" }}}

" Quickfix {{{
autocmd AutoCmd FileType qf setlocal statusline=%!StatusLine('QUICKFIX')
autocmd AutoCmd QuickfixCmdPost grep,vimgrep,helpgrep topleft cwindow | redraw!
autocmd AutoCmd QuickfixCmdPost lgrep,lvimgrep,lhelpgrep rightbelow lwindow | redraw!
" }}}

" Grep {{{
command! -nargs=+ -complete=tag Grep call Grep(<q-args>)
command! -nargs=+ -complete=tag GrepLocalDir call GrepLocalDir(<q-args>)
command! -nargs=+ -complete=tag VimGrep call VimGrep(<f-args>)
" }}}

" Search {{{
command! -nargs=* -complete=file Files call Find('file', <f-args>)
command! -nargs=* -complete=file Dirs call Find('directory', <f-args>)
" }}}

" Completion {{{
autocmd AutoCmd FileType * call Omnifunc()
" }}}

" Viminfo {{{
command! -nargs=? -complete=file Oldfiles call Oldfiles(<f-args>)
" }}}

" Replace {{{
command! -nargs=+ -complete=tag Replace call Replace(<f-args>)
command! RemoveTrailingWhiteSpace call Replace('\s\+$', '')
" }}}

" Diff {{{
command! DiffOrig call DiffOrig()
" }}}

" Others {{{
command! Gitcd call Gitcd()
command! -nargs=0 Memo call Memo()
" }}}

" vim help {{{
"packadd vimdoc-ja
"set helplang=ja,en
" }}}

" Man {{{
runtime! ftplugin/man.vim
" }}}

" Others {{{
packadd matchit
" }}}

set secure

" vim: foldmethod=marker
