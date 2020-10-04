if !IsPlugged('vim-lsp')
  finish
endif

function! s:on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete

  nmap <buffer> <Leader>lc <Plug>(lsp-code-action)
  xmap <buffer> <Leader>lc <Plug>(lsp-code-action)
  nmap <buffer> gd         <Plug>(lsp-definition)
  nmap <buffer> <Leader>ld <Plug>(lsp-document-diagnostics)
  nmap <buffer> <Leader>lf <Plug>(lsp-document-format)
  xmap <buffer> <Leader>lf <Plug>(lsp-document-range-format)
  nmap <buffer> K          <Plug>(lsp-hover)
  nmap <buffer> ]g         <Plug>(lsp-next-diagnostic)
  nmap <buffer> [g         <Plug>(lsp-previous-diagnostic)
  nmap <buffer> gr         <Plug>(lsp-references)
  nmap <buffer> <Leader>lr <plug>(lsp-rename)
  nmap <buffer> <Leader>ls <Plug>(lsp-document-symbol)
  nmap <buffer> <Leader>lS <Plug>(lsp-workspace-symbol)

  let g:which_key_map.l = { 'name' : '+lsp' }
endfunction

augroup Lsp
  autocmd!
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

highlight LspErrorHighlight cterm=undercurl gui=undercurl
highlight LspErrorText ctermbg=NONE guibg=NONE
highlight LspInfoHighlight cterm=undercurl gui=undercurl
highlight LspWarningHighlight cterm=undercurl gui=undercurl

let g:lsp_settings_filetype_javascript = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_javascriptreact = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_typescript = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_typescriptreact = ['typescript-language-server', 'eslint-language-server']
" let g:lsp_signs_error = {'text': '💩'}
" let g:lsp_signs_warning = {'text': '🤔'}
" let g:lsp_signs_information = {'text': '📘'}
" let g:lsp_signs_hint = {'text': '❓'}
let g:lsp_signs_error = {'text': 'x'}
let g:lsp_signs_warning = {'text': '!'}
let g:lsp_signs_information = {'text': 'I'}
let g:lsp_signs_hint = {'text': '?'}

let g:lsp_diagnostics_echo_cursor = 1
let g:lsp_diagnostics_float_cursor = 0
let g:lsp_highlight_references_enabled = 0
let g:lsp_highlights_enabled = 1
let g:lsp_hover_conceal = 0
let g:lsp_insert_text_enabled = 0
let g:lsp_semantic_enable = 0
let g:lsp_signs_enabled = 1
let g:lsp_text_edit_enabled = 0
let g:lsp_textprop_enabled = 0
let g:lsp_virtual_text_enabled = 0

let g:lsp_signs_priority_map = {
  \ 'LspError': 11,
  \ 'LspHint': 5,
  \ 'LspInfo': 6,
  \ 'LspWarning': 7,
  \ }
