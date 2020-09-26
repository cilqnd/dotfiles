function! s:build_quickfix_list(lines)
  call setqflist(map(copy(a:lines), '{ "filename": v:val }'))
  copen
  cc
endfunction

function! s:find_git_root()
  return system('git rev-parse --show-toplevel 2> /dev/null')[:-2]
endfunction

let g:fzf_action = {
  \ 'ctrl-q': function('s:build_quickfix_list'),
  \ 'ctrl-t': 'tab split',
  \ 'ctrl-x': 'split',
  \ 'ctrl-v': 'vsplit' }

let g:fzf_buffers_jump = 1

let g:fzf_colors =
\ { 'fg':      ['fg', 'Normal'],
  \ 'bg':      ['bg', 'Normal'],
  \ 'hl':      ['fg', 'Exception'],
  \ 'fg+':     ['fg', 'CursorLine', 'CursorColumn', 'Normal'],
  \ 'bg+':     ['bg', 'CursorLine', 'CursorColumn'],
  \ 'hl+':     ['fg', 'Statement'],
  \ 'info':    ['fg', 'PreProc'],
  \ 'border':  ['fg', 'Ignore'],
  \ 'prompt':  ['fg', 'Conditional'],
  \ 'pointer': ['fg', 'Exception'],
  \ 'marker':  ['fg', 'Keyword'],
  \ 'spinner': ['fg', 'Label'],
  \ 'header':  ['fg', 'Comment'] }

let g:fzf_commands_expect = 'alt-enter'

if exists('$TMUX')
  let g:fzf_layout = { 'tmux': '-p50%,50%' }
else
  let g:fzf_layout = { 'window': { 'width': 0.5, 'height': 0.5 } }
endif

command! -bang -nargs=* -complete=dir Buffers
  \ call fzf#vim#buffers(
  \   <q-args>,
  \   fzf#vim#with_preview(
  \     {
  \       'options': '--preview-window=up:50%:wrap',
  \     },
  \   ),
  \   <bang>0)

command! -bang -nargs=? -complete=dir Files
  \ call fzf#vim#files(
  \   <q-args>,
  \   fzf#vim#with_preview(
  \     {
  \       'options': '--preview-window=up:50%:wrap',
  \     },
  \   ),
  \   <bang>0)

command! -bang -nargs=? -complete=dir ProjectFiles
  \ call fzf#vim#files(
  \   <q-args>,
  \   fzf#vim#with_preview(
  \     {
  \       'dir': s:find_git_root(),
  \       'options': '--prompt="ProjectFiles> " --preview-window=up:50%:wrap',
  \     },
  \   ),
  \   <bang>0)

command! -bang -nargs=* MRU
  \ call fzf#vim#history(
  \   fzf#vim#with_preview(
  \     {
  \       'options': '--prompt="MRU> " --preview-window=up:50%:wrap',
  \     },
  \   ),
  \   <bang>0)

command! -bang -nargs=* Rg
  \ call fzf#vim#grep(
  \   'rg --column --line-number --no-heading --ignore-file=$XDG_CONFIG_HOME/git/.gitignore '.shellescape(<q-args>),
  \    1,
  \   fzf#vim#with_preview(
  \     {
  \       'options': '--delimiter : --nth 4.. --preview-window=up:50%:wrap',
  \     },
  \   ),
  \   <bang>0)

command! -bang -nargs=* ProjectRg
  \ call fzf#vim#grep(
  \   'rg --column --line-number --no-heading --ignore-file=$XDG_CONFIG_HOME/git/.gitignore '.shellescape(<q-args>),
  \   1,
  \   fzf#vim#with_preview(
  \     {
  \       'options': '--delimiter : --nth 4.. --prompt="ProjectRg> " --preview-window=up:50%:wrap',
  \       'dir': s:find_git_root(),
  \     },
  \   ),
  \   <bang>0)

noremap [fzf] <Nop>
map <Leader>f [fzf]

nnoremap <silent> [fzf]b :Buffers<CR>
nnoremap <silent> [fzf]c :History:<CR>
nnoremap <silent> [fzf]C :Commands<CR>
nnoremap <silent> [fzf]f :Files<CR>
nnoremap <silent> [fzf]F :ProjectFiles<CR>
nnoremap <silent> [fzf]g :Rg<CR>
nnoremap <silent> [fzf]G :ProjectRg<CR>
nnoremap <silent> [fzf]h :MRU<CR>
nnoremap <silent> [fzf]l :Lines<CR>
nnoremap <silent> [fzf]m :Marks<CR>
nnoremap <silent> [fzf]s :History/<CR>
nnoremap <silent> [fzf]w :Rg <C-r><C-w><CR>
nnoremap <silent> [fzf]W :Rg <C-r><C-a><CR>
xnoremap <silent> [fzf]w y:Rg <C-r>"<CR>
