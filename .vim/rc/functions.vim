" Grep {{{
function! Grep(args)
  execute 'silent! grep! ' . a:args . ' | redraw!'
endfunction

function! VimGrep(pattern, path)
  execute 'silent! vimgrep /' . a:pattern . '/j ' . a:path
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
  if a:0 >= 1
    execute 'browse filter /' . a:1 . '/ oldfiles'
  else
    execute 'browse oldfiles'
  endif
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
" }}}

" vim: foldmethod=marker
