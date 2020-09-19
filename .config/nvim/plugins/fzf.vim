function! s:find_git_root()
  return system('git rev-parse --show-toplevel 2> /dev/null')[:-2]
endfunction

command! -bang -nargs=? -complete=dir ProjectFiles call fzf#vim#files(<q-args>, fzf#vim#with_preview({'dir': s:find_git_root()}), <bang>0)

command! -bang -nargs=* ProjectRg
  \ call fzf#vim#grep(
  \   'rg --ignore-file $XDG_CONFIG_HOME/git/.gitignore --glob "!.git" --hidden --column --line-number --no-heading --color=always --smart-case '.shellescape(<q-args>),
  \   1, fzf#vim#with_preview({'dir': s:find_git_root()}), <bang>0)

" command! -bang -nargs=* Rg
"   \ call fzf#vim#grep(
"   \   'rg --ignore-file $XDG_CONFIG_HOME/git/.gitignore --glob "!.git" --hidden --column --line-number --no-heading --color=always --smart-case '.shellescape(<q-args>),
"   \   1, fzf#vim#with_preview(), <bang>0)

nnoremap <silent> <Leader>b :Buffers<CR>
nnoremap <silent> <Leader>c :History:<CR>
nnoremap <silent> <Leader>f :GFiles<CR>
nnoremap <silent> <Leader>g :Ag<CR>
nnoremap <silent> <Leader>h :History<CR>
nnoremap <silent> <Leader>m :Marks<CR>
nnoremap <silent> <Leader>s :History/<CR>
