" Grep {{{
function! Grep(args)
  execute 'silent! grep! ' . a:args . ' | redraw!'
endfunction

function! VimGrep(pattern, path)
  execute 'silent! vimgrep /' . a:pattern . '/j ' . a:path . ' | redraw!'
endfunction
" }}}

" Completion {{{
function Omnifunc()
  if &l:omnifunc == ''
    setlocal omnifunc=syntaxcomplete#Complete
  endif
endfunction
" }}}

" vim: foldmethod=marker
