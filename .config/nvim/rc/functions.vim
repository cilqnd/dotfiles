command! -nargs=0 Memo call Memo()

function! Memo()
    let l:memo_dir = $HOME . '/memo' . strftime('/%Y/%m')

    if !isdirectory(l:memo_dir)
        call mkdir(l:memo_dir, 'p')
    endif

    let l:filename = input('set memo filename: ', l:memo_dir.strftime('/%Y-%m-%d-%H%M%S.md'))

    if l:filename != ''
        execute 'edit ' . l:filename
    endif
endfunction
