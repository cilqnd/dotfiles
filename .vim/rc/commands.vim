" Vim {{{
"augroup VimStartup
"  autocmd!
"  autocmd VimEnter * if expand("%") == "" | e . | endif
"augroup END
" }}}

" Buffer {{{
" https://github.com/daisuzu/dotvim/blob/master/.vimrc#L798
command! -bar ToScratch setlocal buftype=nofile bufhidden=hide noswapfile
command! -bar ToScratchForFiles ToScratch | setlocal iskeyword+=.

command! -bar -nargs=? ModsNew <mods> edit | if <q-args> ==# 'Files:.' | edit `='[Files:' . fnamemodify(getcwd(), ':p:h') . ']'` | elseif len(<q-args>) | edit [<args>] | endif

let s:files_cmd = 'fd --type file --ignore-case --hidden --ignore-file ~/.gitconfig.d/.gitignore --follow --exclude .git --full-path '

command! -bar -nargs=1 -complete=dir Files <mods> ModsNew Files:<args> | ToScratchForFiles | execute 'r! ' . s:files_cmd . '"<args>"'

command! FilesBuffer <mods> Files %:p:h
command! FilesCurrent <mods> Files .
command! MRU <mods> ModsNew MRU | ToScratchForFiles | call setline(1, filter(v:oldfiles, 'filereadable(expand(v:val))'))

command! -nargs=1 -complete=command L <mods> ModsNew <args> | ToScratchForFiles | call setline(1, split(execute(<q-args>), '\n'))

command! ScriptNames <mods> L scriptnames
command! Buffers <mods> L buffers
command! Changes <mods> L changes
command! Marks <mods> L marks
command! Jumps <mods> L jumps
" }}}

" Grep {{{
autocmd QuickfixCmdPost vimgrep,grep copen

command -nargs=+ -complete=file -bar Grep silent! grep! <args> | redraw!
command -nargs=+ -complete=file -bar VGrep vimgrep /<args>/j | redraw!

"command! UseGitgrep setlocal grepprg=git\ grep\ -n\ --no-color
"set grepprg=grep\ -nH
"set grepformat=%f:%l:%c:%m,%f:%l:%m
"command! -nargs=+ Sgrep silent grep! <args>
"command! Occur execute 'vimgrep /' . @/ . '/ %'
"command! StarOccur execute 'vimgrep /' . expand('<cword>') . '/ %'
"nnoremap <Space>sg :<C-u>Sgrep <cword> %<CR>

"augroup MyVimrcCmd
"  autocmd!
"  autocmd QuickfixCmdPre make,grep,grepadd,vimgrep,vimgrepadd,helpgrep copen
"augroup END
" }}}

" vim: foldmethod=marker
