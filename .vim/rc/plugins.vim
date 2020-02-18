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
Plug 'mattn/vim-lsp-settings'
" }}}

" syntax highlight {{{
Plug 'sheerun/vim-polyglot'
Plug 'styled-components/vim-styled-components', { 'branch': 'main' }
" }}}
call plug#end()
" }}}

" LSP {{{
function! s:on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete

  nmap <buffer> <Leader>l<f2> <plug>(lsp-rename)
  nmap <buffer> <Leader>lc <plug>(lsp-code-action)
  nmap <buffer> <Leader>lh <plug>(lsp-hover)
  nmap <buffer> <Leader>lr <plug>(lsp-references)
  nmap <buffer> <Leader>ldc <plug>(lsp-declaration)
  nmap <buffer> <Leader>ldf <plug>(lsp-definition)
  nmap <buffer> <Leader>li <plug>(lsp-implementation)
  nmap <buffer> <Leader>ltd <plug>(lsp-type-definition)
  nmap <buffer> <Leader>lpdc <plug>(lsp-peek-declaration)
  nmap <buffer> <Leader>lpdf <plug>(lsp-peek-definition)
  nmap <buffer> <Leader>lpi <plug>(lsp-peek-implementation)
  nmap <buffer> <Leader>lptd <plug>(lsp-peek-type-definition)
  nmap <buffer> <Leader>ln <plug>(lsp-next-diagnostic)
  nmap <buffer> <Leader>lp <plug>(lsp-previous-diagnostic)
  nmap <buffer> <Leader>lf <plug>(lsp-preview-focus)
endfunction

augroup lsp_install
  autocmd!
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

let g:lsp_diagnostics_enabled = 1
let g:lsp_diagnostics_echo_cursor = 1
let g:lsp_text_edit_enabled = 1

let g:asyncomplete_auto_popup = 1
let g:asyncomplete_auto_completeopt = 1
let g:asyncomplete_popup_delay = 200

"let g:lsp_log_file = expand('~/vim-lsp.log')
let g:lsp_log_verbose = 1

"if executable('typescript-language-server')
"  augroup vimlsp_settings_typescript_language_server
"    au!
"    au User lsp_setup call lsp#register_server({
"        \ 'name': 'typescript-language-server',
"        \ 'cmd': {server_info->[&shell, &shellcmdflag, 'typescript-language-server --stdio']},
"        \ 'initialization_options': {"diagnostics": "true"},
"        \ 'root_uri':{server_info->lsp#utils#path_to_uri(lsp#utils#find_nearest_parent_file_directory(lsp#utils#get_buffer_path(), 'tsconfig.json'))},
"        \ 'whitelist': ['typescript', 'typescript.tsx'],
"        \ })
"  augroup END
"endif

let g:lsp_settings = {
\  'gopls': {
\     'workspace_config': {
\       'staticcheck': v:true,
\       'completeUnimported': v:true,
\       'caseSensitiveCompletion': v:true,
\       'usePlaceholders': v:true,
\       'completionDocumentation': v:true,
\       'watchFileChanges': v:true,
\       'hoverKind': 'SingleLine',
\     }
\  }
\}

" }}}

" Others {{{
packadd matchit
" }}}

" vim: foldmethod=marker
