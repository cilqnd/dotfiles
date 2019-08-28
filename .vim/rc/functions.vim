" Grep {{{
function! Grep(args)
  execute 'silent! grep! ' . a:args . ' | redraw!'
endfunction

function! VimGrep(pattern, path)
  execute 'silent! vimgrep /' . a:pattern . '/j ' . a:path . ' | redraw!'
endfunction
" }}}

" Completion {{{
function! Omnifunc()
  if &l:omnifunc == ''
    setlocal omnifunc=syntaxcomplete#Complete
  endif
endfunction
" }}}

" Others {{{
function! Gitcd() abort
  let s:gitdir = system('git rev-parse --show-toplevel')
  execute 'lcd ' . s:gitdir
  execute 'pwd'
endfunction
" }}}

" vim: foldmethod=marker
