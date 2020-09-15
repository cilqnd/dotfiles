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
