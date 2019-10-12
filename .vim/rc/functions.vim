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
    execute 'silent! noautocmd vimgrep /' . a:pattern . '/j ' . a:path
endfunction

" @/は*:let-register* *:let-@*
" Occurという名前はoccur.vim(https://www.vim.org/scripts/script.php?script_id=2262)から。
function! Occur()
    execute 'silent! noautocmd vimgrep /' . @/ . '/j %'
endfunction

function! Moccur()
    cclose
    cexpr ''
    execute 'bufdo silent! noautocmd vimgrepadd /' . @/ . '/j %'
    topleft cwindow
endfunction

function! StarOccur()
    cclose
    cexpr ''
    execute 'bufdo silent! noautocmd vimgrepadd /' . expand('<cword>') . '/j %'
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
function! Ranger()
    function! s:ranger_exit_cb(job, status)
        if filereadable('/tmp/vim_ranger_current_file')
            execute 'edit ' . system('cat /tmp/vim_ranger_current_file')
            call system('rm /tmp/vim_ranger_current_file')
        endif
"        redraw!
    endfunction

    function! s:ranger_close_cb(channel)
    endfunction

    let s:current_buf = bufnr('')
    let cmd = 'ranger --choosefile=/tmp/vim_ranger_current_file '. expand("%:p:h")
    let s:bufnr = term_start([&shell, &shellcmdflag, cmd], {'term_name': 'ranger', 'term_finish': 'close', 'curwin': 1, 'exit_cb': function('s:ranger_exit_cb'), 'close_cb': function('s:ranger_close_cb')})
"    call term_wait(s:bufnr, 20)
endfunction
" }}}

" Fzf {{{{{{
function! s:fzf_files_exit_cb(job, status)
    if filereadable('/tmp/vim_fzf_files')
        for file in split(system('cat /tmp/vim_fzf_files'), '\n')
            execute 'edit ' . file
        endfor
        call system('rm /tmp/vim_fzf_files')
    endif
    redraw!
endfunction

function! FzfFiles()
    let fzf_bind = $FZF_BIND
    let fzf_preview_file_command = $FZF_PREVIEW_FILE_COMMAND
    let cmd = 'fzf --height=100 --multi --exit-0 --select-1 --bind ' . fzf_bind . ' --preview "' . fzf_preview_file_command . ' {}" > /tmp/vim_fzf_files'
    let s:bufnr = term_start([&shell, &shellcmdflag, cmd], {'term_name': 'fzf files', 'term_finish': 'close', 'curwin': 1, 'exit_cb': function('s:fzf_files_exit_cb')})
endfunction

function! FzfGrep()
    let fzf_grep_command = 'ag --color --color-path="0;38;5;015" --color-line-number="0;38;5;255" --color-match="0;38;5;069" --hidden --parallel --noheading --ignore-dir .git .'
    let fzf_preview_option = 'echo {} | set $(awk -F: "{ print \$1,\$2 }") | bat --color=always --style=header,grid,numbers,changes --line-range ${2}: --highlight-line ${2} ${1}'
    let cmd = fzf_grep_command." | fzf --height=100 --multi --delimiter : --nth 2.. --exit-0 --select-1 --bind ".$FZF_BIND." --preview '".fzf_preview_option."' | awk -F: '{print $1, $2}'"

    execute 'silent !' . cmd . ' > /tmp/vim_fzf_grep'

    if filereadable('/tmp/vim_fzf_grep')
        for target_file in split(system('cat /tmp/vim_fzf_grep'), '\n')
            let target_data = split(target_file, ' ')
            let file_name = target_data[0]
            let file_line_number = target_data[1]
            execute 'edit +' . file_line_number . ' ' . file_name
        endfor
        call system('rm /tmp/vim_fzf_grep')
    endif
    redraw!
endfunction

function! FzfCtags()
    if filereadable('tags')
        let awk_begin = 'BEGIN { FS="\t" } \!/^\!/ {print toupper($4)"\t"$1"\t"$2"\t"$3}'
        let cmd = "awk '" . awk_begin . "' tags | fzf --height=100 --nth=1,2 --exit-0 --select-1 --bind " . $FZF_BIND

        execute 'silent !' . cmd . ' > /tmp/vim_fzf_ctags'

        if filereadable('/tmp/vim_fzf_ctags')
            let file = system('cut -f3 /tmp/vim_fzf_ctags')
            let tag = system('cut -f2 /tmp/vim_fzf_ctags')
            execute 'edit +silent\ tag\ ' . tag . ' ' . file
            call system('rm /tmp/vim_fzf_ctags')
        endif
    endif
    redraw!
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

function! ToggleComment() range
    let commentstring = &commentstring
    let pos = match(commentstring, '%s')
    let start = commentstring[:pos-1]
    let end =  commentstring[pos+2:]

    if strlen(end) > 0
        let firstline_text = getline(a:firstline)

        if match(firstline_text, escape('^' . start, '/*')) >= 0
            call setline(a:firstline, substitute(firstline_text, escape('^' . start, '/*'), '', ''))
        else
            call setline(a:firstline, substitute(firstline_text, '^', start, ''))
        endif

        let lastline_text = getline(a:lastline)

        if match(lastline_text, end . '$') >= 0
            call setline(a:lastline, substitute(lastline_text, end . '$', '', ''))
        else
            call setline(a:lastline, substitute(lastline_text, '$', end, ''))
        endif
    else
        for n in range(a:firstline, a:lastline)
            let line = getline(n)

            if match(line, '^' . start) >= 0
                call setline(n, substitute(line, '^' . start, '', ''))
            else
                call setline(n, substitute(line, '^', start, ''))
            endif
        endfor
    endif
endfunction

" }}}

" vim: foldmethod=marker
