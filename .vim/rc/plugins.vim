" vim help {{{
packadd vimdoc-ja
set helplang=ja,en
" }}}

" Man {{{
runtime! ftplugin/man.vim
" }}}

" Plug {{{
if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin('~/.vim/plugged')
" LSP {{{
Plug 'prabirshrestha/async.vim'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'prabirshrestha/vim-lsp'
" }}}

" syntax highlight {{{
Plug 'styled-components/vim-styled-components', { 'branch': 'main' }
" }}}
call plug#end()
" }}}

" LSP {{{
function! s:on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete

  nnoremap <buffer> <Leader>l<f2> :<C-u>LspRename<CR>
  nnoremap <buffer> <Leader>lc    :<C-u>LspCodeAction<CR>
  nnoremap <buffer> <Leader>lh    :<C-u>LspHover<CR>
  nnoremap <buffer> <Leader>lr    :<C-u>LspReferences<CR>
  nnoremap <buffer> <Leader>ldc   :<C-u>LspDeclaration<CR>
  nnoremap <buffer> <Leader>ldf   :<C-u>LspDefinition<CR>
  nnoremap <buffer> <Leader>ldd   :<C-u>LspDocumentDiagnostics<CR>
  nnoremap <buffer> <Leader>li    :<C-u>LspImplementation<CR>
  nnoremap <buffer> <Leader>lt    :<C-u>LspTypeDefinition<CR>
  nnoremap <buffer> <Leader>ln    :<C-u>LspNextDiagnostic<CR>
  nnoremap <buffer> <Leader>lp    :<C-u>LspPreviousDiagnostic<CR>
  "nnoremap <buffer> <Leader>lpdc  :<C-u>LspPeekDeclaration<CR>
  "nnoremap <buffer> <Leader>lpdf  :<C-u>LspPeekDefinition<CR>
  "nnoremap <buffer> <Leader>lpi   :<C-u>LspPeekImplementation<CR>
  "nnoremap <buffer> <Leader>lptd  :<C-u>LspPeekTypeDefinition<CR>
endfunction

augroup lsp_install
  autocmd!
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

let g:asyncomplete_auto_completeopt = 1
let g:asyncomplete_auto_popup = 0 " たまにすごく重い時がある。無効にしよう。
let g:asyncomplete_popup_delay = 200

let g:lsp_diagnostics_echo_cursor = 1
let g:lsp_diagnostics_echo_delay = 200
let g:lsp_diagnostics_enabled = 1
let g:lsp_diagnostics_float_cursor = 0
let g:lsp_diagnostics_float_delay = 200
let g:lsp_highlight_references_enabled = 0
"let g:lsp_log_file = expand('~/vim-lsp.log')
let g:lsp_log_verbose = 1
let g:lsp_semantic_enable = 0
let g:lsp_text_edit_enabled = 0

" Typescript {{{
if executable('typescript-language-server')
    au User lsp_setup call lsp#register_server({
        \ 'name': 'typescript-language-server',
        \ 'cmd': {server_info->[&shell, &shellcmdflag, 'typescript-language-server --stdio']},
        \ 'root_uri':{server_info->lsp#utils#path_to_uri(lsp#utils#find_nearest_parent_file_directory(lsp#utils#get_buffer_path(), 'tsconfig.json'))},
        \ 'whitelist': ['typescript', 'typescript.tsx'],
        \ })
endif
" }}}

" Golang {{{
if executable('gopls')
    au User lsp_setup call lsp#register_server({
        \ 'name': 'gopls',
        \ 'cmd': {server_info->['gopls']},
        \ 'workspace_config': {
        \   'staticcheck': v:true,
        \   'completeUnimported': v:true,
        \   'caseSensitiveCompletion': v:true,
        \   'usePlaceholders': v:true,
        \   'completionDocumentation': v:true,
        \   'watchFileChanges': v:true,
        \   'hoverKind': 'SingleLine',
        \ },
        \ 'whitelist': ['go'],
        \ })
    autocmd BufWritePre *.go LspDocumentFormatSync
endif
" }}}

" Python {{{
if executable('pyls')
    au User lsp_setup call lsp#register_server({
        \ 'name': 'pyls',
        \ 'cmd': {server_info->['pyls']},
        \ 'whitelist': ['python'],
        \ })
endif
" }}}

" Rust {{{
if executable('rls')
    au User lsp_setup call lsp#register_server({
        \ 'name': 'rls',
        \ 'cmd': {server_info->['rustup', 'run', 'stable', 'rls']},
        \ 'workspace_config': {'rust': {'clippy_preference': 'on'}},
        \ 'whitelist': ['rust'],
        \ })
endif
" }}}

" Others {{{
packadd matchit
" }}}

" vim: foldmethod=marker
