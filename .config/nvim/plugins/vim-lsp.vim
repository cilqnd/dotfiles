autocmd! CompleteDone * if pumvisible() == 0 | pclose | endif

function! s:check_back_space() abort
    let col = col('.') - 1
    return !col || getline('.')[col - 1]  =~ '\s'
endfunction

nnoremap [lsp] <Nop>
nmap <Leader>l [lsp]

function! s:on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete

  if exists('+tagfunc') | setlocal tagfunc=lsp#tagfunc | endif

  nmap <buffer> [lsp]c <Plug>(lsp-code-action)
  nmap <buffer> [lsp]d <Plug>(lsp-definition)
  nmap <buffer> [lsp]D <Plug>(lsp-document-diagnostics)
  nmap <buffer> [lsp]h <Plug>(lsp-hover)
  nmap <buffer> [lsp]n <Plug>(lsp-next-diagnostic)
  nmap <buffer> [lsp]p <Plug>(lsp-previous-diagnostic)
  nmap <buffer> [lsp]r <Plug>(lsp-references)
  inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
  inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
  inoremap <expr> <CR>    pumvisible() ? "\<C-y>" : "\<CR>"

  inoremap <silent><expr> <Tab>
    \ pumvisible() ? "\<C-n>" :
    \ <SID>check_back_space() ? "\<Tab>" :
    \ asyncomplete#force_refresh()

  inoremap <expr><S-Tab> pumvisible() ? "\<C-p>" : "\<C-h>"
endfunction

augroup Lsp
  autocmd!
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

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
