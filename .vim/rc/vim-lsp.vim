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

let g:asyncomplete_auto_completeopt = 1
let g:asyncomplete_auto_popup = 1 " 型を入力するときにすごく重い時があるためオフにしようか悩んでいる。
let g:asyncomplete_popup_delay = 30

let g:lsp_diagnostics_echo_cursor = 1
let g:lsp_diagnostics_echo_delay = 200
let g:lsp_diagnostics_enabled = 1
let g:lsp_diagnostics_float_cursor = 0
let g:lsp_diagnostics_float_delay = 200
let g:lsp_highlight_references_enabled = 0
"let g:lsp_log_file = expand('~/vim-lsp.log')
let g:lsp_log_verbose = 1
let g:lsp_semantic_enable = 1
let g:lsp_settings_filetype_javascript = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_javascriptreact = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_typescript = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_typescriptreact = ['typescript-language-server', 'eslint-language-server']
let g:lsp_signs_error = {'text': '💩'}
let g:lsp_signs_warning = {'text': '🤔'}
let g:lsp_signs_information = {'text': '📘'}
let g:lsp_signs_hint = {'text': '❓'}
let g:lsp_text_edit_enabled = 1
