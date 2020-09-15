function! s:find_git_root()
  return system('git rev-parse --show-toplevel 2> /dev/null')[:-2]
endfunction

command! -bang -nargs=? -complete=dir ProjectFiles call fzf#vim#files(<q-args>, fzf#vim#with_preview({'dir': s:find_git_root()}), <bang>0)

command! -bang -nargs=* ProjectRg
  \ call fzf#vim#grep(
  \   'rg --ignore-file $XDG_CONFIG_HOME/git/.gitignore --glob "!.git" --hidden --column --line-number --no-heading --color=always --smart-case '.shellescape(<q-args>),
  \   1, fzf#vim#with_preview({'dir': s:find_git_root()}), <bang>0)

command! -bang -nargs=* Rg
  \ call fzf#vim#grep(
  \   'rg --ignore-file $XDG_CONFIG_HOME/git/.gitignore --glob "!.git" --hidden --column --line-number --no-heading --color=always --smart-case '.shellescape(<q-args>),
  \   1, fzf#vim#with_preview(), <bang>0)

nnoremap [fzf] <Nop>
nmap <Leader>f [fzf]

nnoremap <silent> [fzf]a :Ag<CR>
nnoremap <silent> [fzf]b :Buffers<CR>
nnoremap <silent> [fzf]c :History:<CR>
nnoremap <silent> [fzf]f :Files<CR>
nnoremap <silent> [fzf]F :ProjectFiles<CR>
nnoremap <silent> [fzf]g :GFiles<CR>
nnoremap <silent> [fzf]h :History<CR>
nnoremap <silent> [fzf]m :Marks<CR>
nnoremap <silent> [fzf]r :Rg<CR>
nnoremap <silent> [fzf]R :ProjectRg<CR>
nnoremap <silent> [fzf]s :History/<CR>
