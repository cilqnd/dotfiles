UsePlugin 'fzf'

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
  \ 'ctrl-v': 'vsplit',
  \ }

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
  let g:fzf_layout = { 'tmux': '$FZF_TMUX_OPTS' }
else
  let g:fzf_layout = { 'window': { 'width': 0.8, 'height': 0.8 } }
endif

command! -bang -nargs=* -complete=dir Buffers
  \ call fzf#vim#buffers(
  \   <q-args>,
  \   fzf#vim#with_preview(
  \     {
  \       'options': '--preview-window=$FZF_PREVIEW_WINDOW',
  \     },
  \   ),
  \   <bang>0)

command! -bang -nargs=? -complete=dir Files
  \ call fzf#vim#files(
  \   <q-args>,
  \   fzf#vim#with_preview(
  \     {
  \       'options': '--preview-window=$FZF_PREVIEW_WINDOW',
  \     },
  \   ),
  \   <bang>0)

command! -bang -nargs=? -complete=dir ProjectFiles
  \ call fzf#vim#files(
  \   <q-args>,
  \   fzf#vim#with_preview(
  \     {
  \       'dir': s:find_git_root(),
  \       'options': '--prompt="ProjectFiles> " --preview-window=$FZF_PREVIEW_WINDOW',
  \     },
  \   ),
  \   <bang>0)

command! -bang -nargs=* MRU
  \ call fzf#vim#history(
  \   fzf#vim#with_preview(
  \     {
  \       'options': '--prompt="MRU> " --preview-window=$FZF_PREVIEW_WINDOW',
  \     },
  \   ),
  \   <bang>0)

command! -bang -nargs=* Rg
  \ call fzf#vim#grep(
  \   'rg --line-number --no-heading --trim --ignore-file=$XDG_CONFIG_HOME/git/.gitignore '.shellescape(<q-args>),
  \   1,
  \   {
  \     'options': '--delimiter=":" --nth 3.. --preview="bat --highlight-line {2} {1}" --preview-window=$FZF_PREVIEW_WINDOW:+{2}-10',
  \   },
  \   <bang>0)

command! -bang -nargs=* ProjectRg
  \ call fzf#vim#grep(
  \   'rg --line-number --no-heading --trim --ignore-file=$XDG_CONFIG_HOME/git/.gitignore '.shellescape(<q-args>),
  \   1,
  \   {
  \     'options': '--delimiter=":" --nth 3.. --preview="bat --highlight-line {2} {1}" --preview-window=$FZF_PREVIEW_WINDOW:+{2}-10',
  \     'dir': s:find_git_root(),
  \   },
  \   <bang>0)

nnoremap <silent> <Leader>fb :Buffers<CR>
nnoremap <silent> <Leader>fc :BCommits<CR>
nnoremap <silent> <Leader>fC :Commits<CR>
" nnoremap <silent> <Leader>fc :History:<CR>
" nnoremap <silent> <Leader>fC :Commands<CR>
nnoremap <silent> <Leader>ff :Files<CR>
nnoremap <silent> <Leader>fF :ProjectFiles<CR>
nnoremap <silent> <Leader>fg :Rg<CR>
nnoremap <silent> <Leader>fG :ProjectRg<CR>
" nnoremap <silent> <Leader>fh :MRU<CR>
" nnoremap <silent> <Leader>fH :Helptags<CR>
" nnoremap <silent> <Leader>fl :Lines<CR>
" nnoremap <silent> <Leader>fL :BLines<CR>
" nnoremap <silent> <Leader>fm :Marks<CR>
" nnoremap <silent> <Leader>fM :Maps<CR>
" nnoremap <silent> <Leader>fs :History/<CR>
nnoremap <silent> <Leader>fw :Rg <C-r><C-w><CR>
xnoremap <silent> <Leader>fw y:Rg <C-r>"<CR>
nnoremap <silent> <Leader>fW :Rg <C-r><C-a><CR>

let g:which_key_map.f = { 'name': '+fzf' }
