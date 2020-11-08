function! IsPlugged(name) abort
  return exists('g:plugs') && has_key(g:plugs, a:name) && isdirectory(g:plugs[a:name].dir) ? 1 : 0
endfunction

command! -nargs=1 UsePlugin if !IsPlugged(<args>) | finish | endif

function! FindGitRoot()
  return system('git rev-parse --show-toplevel 2> /dev/null')[:-2]
endfunction
