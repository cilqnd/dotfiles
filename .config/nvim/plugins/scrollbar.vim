if !IsPlugged('scrollbar.nvim')
  finish
endif

augroup ScrollbarInit
  autocmd!
  autocmd CursorMoved,VimResized,QuitPre * silent! lua require('scrollbar').show()
  autocmd WinEnter,FocusGained           * silent! lua require('scrollbar').show()
  autocmd WinLeave,FocusLost             * silent! lua require('scrollbar').clear()
augroup end

let g:scrollbar_shape = {
  \ 'head': '▲',
  \ 'body': '█',
  \ 'tail': '▼',
  \ }

let g:scrollbar_highlight = {
  \ 'head': 'Operator',
  \ 'body': 'Operator',
  \ 'tail': 'Operator',
  \ }
