UsePlugin 'vim-lsp'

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

  let g:which_key_map.l = { 'name': '+lsp' }
endfunction

augroup Lsp
  autocmd!
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
  autocmd BufWritePre *.ts,*.tsx call execute('LspDocumentFormatSync --server=efm-langserver')
augroup END

highlight LspErrorHighlight cterm=undercurl gui=undercurl
highlight LspErrorText ctermbg=NONE guibg=NONE
highlight LspInfoHighlight cterm=undercurl gui=undercurl
highlight LspWarningHighlight cterm=undercurl gui=undercurl

let g:lsp_settings = {
\ 'efm-langserver': { 'disabled': v:false }
\}

" augroup LspEFM
"   au!
"   autocmd User lsp_setup call lsp#register_server({
"       \ 'name': 'efm-langserver',
"       \ 'cmd': {server_info->['efm-langserver', '-c=/path/to/your/config.yaml']},
"       \ 'allowlist': ['vim', 'eruby', 'markdown', 'yaml'],
"       \ })
" augroup END

let g:lsp_diagnostics_echo_cursor = 1
let g:lsp_diagnostics_float_cursor = 0
let g:lsp_diagnostics_highlights_delay = 10
let g:lsp_diagnostics_signs_delay = 10
let g:lsp_diagnostics_virtual_text_enabled = 0
" let g:lsp_diagnostics_virtual_text_delay = 10
" let g:lsp_diagnostics_virtual_text_insert_mode_enabled = 1
" let g:lsp_diagnostics_virtual_text_prefix = "> "
let g:lsp_document_code_action_signs_enabled = 0
let g:lsp_document_highlight_delay = 10

let g:lsp_diagnostics_signs_priority_map = {
\ 'LspError': 11,
\ 'LspHint': 5,
\ 'LspInfo': 6,
\ 'LspWarning': 7,
\ }
