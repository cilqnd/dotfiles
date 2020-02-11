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
Plug 'prabirshrestha/async.vim'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'prabirshrestha/vim-lsp'
Plug 'mattn/vim-lsp-settings'
call plug#end()
" }}}

" LSP {{{
function! s:on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete
  "setlocal signcolumn=yes
  "set foldmethod=expr
  "  \ foldexpr=lsp#ui#vim#folding#foldexpr()
  "  \ foldtext=lsp#ui#vim#folding#foldtext()
endfunction

augroup lsp_install
  autocmd!
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

nnoremap <silent> <Leader>ld :LspDefinition<CR>
nnoremap <silent> <Leader><f2> :LspRename<CR>
nnoremap <silent> <Leader>lt :LspTypeDefinition<CR>
nnoremap <silent> <Leader>lr :LspReferences<CR>
nnoremap <silent> <Leader>li :LspImplementation<CR>
nnoremap <silent> <Leader>lh :LspHover<CR>
nnoremap <silent> <Leader>ln :LspNextDiagnostic<CR>
nnoremap <silent> <Leader>lp :LspPreviousDiagnostic<CR>

let g:lsp_diagnostics_enabled = 1
let g:lsp_diagnostics_echo_cursor = 1
let g:lsp_text_edit_enabled = 1
let g:asyncomplete_auto_popup = 1
let g:asyncomplete_auto_completeopt = 1
let g:asyncomplete_popup_delay = 200

let g:lsp_log_verbose = 1
"let g:lsp_log_file = expand('~/vim-lsp.log')
"let g:asyncomplete_log_file = expand('~/asyncomplete.log')

"let g:lsp_settings = {
"\  'gopls': {
"\     'workspace_config': {
"\       'staticcheck': v:true,
"\       'completeUnimported': v:true,
"\       'caseSensitiveCompletion': v:true,
"\       'usePlaceholders': v:true,
"\       'completionDocumentation': v:true,
"\       'watchFileChanges': v:true,
"\       'hoverKind': 'SingleLine',
"\     }
"\  }
"\}

"highlight link LspErrorHighlight Error
"highlight LspErrorHighlight term=underline cterm=underline gui=underline
" }}}

" Others {{{
packadd matchit
" }}}

" vim: foldmethod=marker
