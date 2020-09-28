function! s:on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete

  if exists('+tagfunc') | setlocal tagfunc=lsp#tagfunc | endif

  nmap <buffer> <Leader>lc <Plug>(lsp-code-action)
  nmap <buffer> <Leader>ld <Plug>(lsp-definition)
  nmap <buffer> <Leader>lD <Plug>(lsp-document-diagnostics)
  nmap <buffer> <Leader>lh <Plug>(lsp-hover)
  nmap <buffer> <Leader>ln <Plug>(lsp-next-diagnostic)
  nmap <buffer> <Leader>lp <Plug>(lsp-previous-diagnostic)
  nmap <buffer> <Leader>lr <Plug>(lsp-references)

  let g:which_key_map.l = { 'name' : '+lsp' }
endfunction

augroup Lsp
  autocmd!
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

highlight LspErrorHighlight cterm=undercurl
highlight LspErrorText ctermbg=NONE
highlight LspInfoHighlight cterm=undercurl
highlight LspWarningHighlight cterm=undercurl

" LSPDiagnosticsWarning xxx ctermfg=3 guifg=#EBCB8B
" LSPDiagnosticsError xxx ctermfg=1 guifg=#BF616A
" LSPDiagnosticsInformation xxx ctermfg=6 guifg=#88C0D0
" LSPDiagnosticsHint xxx ctermfg=12 guifg=#5E81AC

" Error          xxx ctermfg=15 ctermbg=1 guifg=#D8DEE9 guibg=#BF616A

" LspWarningText xxx links to Todo
" LspInformationText xxx links to Normal
" LspHintText    xxx links to Normal
" LspErrorLine   xxx cleared
" LspWarningLine xxx cleared
" LspInformationLine xxx cleared
" LspHintLine    xxx cleared
" LspInformationHighlight xxx links to Normal
" LspHintHighlight xxx links to Normal
" LspUnknownScope xxx cleared
" SignatureMarkerText xxx ctermfg=10
" LspErrorVirtual xxx links to LspErrorText
" LspWarningVirtual xxx links to LspWarningText
" LspInformationVirtual xxx links to LspInformationText
" LspHintVirtual xxx links to LspHintText

let g:lsp_settings_filetype_javascript = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_javascriptreact = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_typescript = ['typescript-language-server', 'eslint-language-server']
let g:lsp_settings_filetype_typescriptreact = ['typescript-language-server', 'eslint-language-server']
let g:lsp_signs_error = {'text': '💩'}
let g:lsp_signs_warning = {'text': '🤔'}
let g:lsp_signs_information = {'text': '📘'}
let g:lsp_signs_hint = {'text': '❓'}

let g:lsp_diagnostics_echo_cursor = 0
let g:lsp_diagnostics_float_cursor = 1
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
