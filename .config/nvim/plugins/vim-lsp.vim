nnoremap [lsp] <Nop>
nmap <Leader>l [lsp]

function! s:on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete

  if exists('+tagfunc') | setlocal tagfunc=lsp#tagfunc | endif

  nmap <buffer> [lsp]<f2> <Plug>(lsp-rename)
  nmap <buffer> [lsp]c    <Plug>(lsp-code-action)
  nmap <buffer> [lsp]h    <Plug>(lsp-hover)
  nmap <buffer> [lsp]r    <Plug>(lsp-references)
  nmap <buffer> [lsp]dc   <Plug>(lsp-declaration)
  nmap <buffer> [lsp]df   <Plug>(lsp-definition)
  nmap <buffer> [lsp]dd   <Plug>(lsp-document-diagnostics)
  nmap <buffer> [lsp]i    <Plug>(lsp-implementation)
  nmap <buffer> [lsp]t    <Plug>(lsp-type-definition)
  nmap <buffer> [lsp]n    <Plug>(lsp-next-diagnostic)
  nmap <buffer> [lsp]p    <Plug>(lsp-previous-diagnostic)
endfunction

augroup Lsp
  autocmd!
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

let g:lsp_diagnostics_echo_cursor = 1
let g:lsp_highlight_references_enabled = 0
let g:lsp_settings_filetype_javascript = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_javascriptreact = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_typescript = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_typescriptreact = ['typescript-language-server', 'eslint-language-server']
let g:lsp_signs_error = {'text': '💩'}
let g:lsp_signs_warning = {'text': '🤔'}
let g:lsp_signs_information = {'text': '📘'}
let g:lsp_signs_hint = {'text': '❓'}

let g:lsp_hover_conceal = 0
let g:lsp_virtual_text_enabled = 0
let g:lsp_diagnostics_float_cursor = 0
let g:lsp_text_edit_enabled = 0
let g:lsp_insert_text_enabled = 0
let g:lsp_signs_enabled = 1
let g:lsp_semantic_enable = 0

" let g:lsp_signs_priority_map = {
"       \'LspError': 11,
"       \'LspWarning': 7,
"       \'clangd_LspWarning': 11,
"       \'clangd_LspInformation': 11
"       \}
