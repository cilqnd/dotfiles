" Grep {{{
function! Grep(args)
  execute 'silent! grep! ' . a:args . ' | redraw!'
endfunction

function! VimGrep(pattern, path)
  execute 'silent! vimgrep /' . a:pattern . '/j ' . a:path . ' | redraw!'
endfunction
" }}}

" vim: foldmethod=marker
