vim.cmd[[
function! s:skkeleton_init() abort
  call skkeleton#config({
    \ 'completionRankFile': '~/.skkeleton-rank.json',
    \ 'eggLikeNewline': v:true,
    \ 'globalJisyo': '~/Dev/dict/SKK-JISYO.L',
    \ 'markerHenkan': '-',
    \ 'markerHenkanSelect': '+',
    \ })

  call skkeleton#register_kanatable('rom', {
    \ 'jj': 'escape',
    \ 'z\<Space>': ['\u3000', ''],
    \ 'z-': ['—', ''],
    \ 'z/': ['・', ''],
    \ '!': ['！', ''],
    \ '$': ['＄', ''],
    \ '&': ['＆', ''],
    \ '(': ['（', ''],
    \ ')': ['）', ''],
    \ '*': ['＊', ''],
    \ '+': ['＋', ''],
    \ '/': ['／', ''],
    \ '<': ['＜', ''],
    \ '=': ['＝', ''],
    \ '>': ['＞', ''],
    \ '@': ['＠', ''],
    \ '\': ['＼', ''],
    \ '{': ['｛', ''],
    \ '|': ['｜', ''],
    \ '}': ['｝', ''],
    \ '~': ['〜', ''],
    \ })
endfunction

augroup skkeleton-initialize-pre
  autocmd!
  autocmd User skkeleton-initialize-pre call s:skkeleton_init()
augroup END

augroup skkeleton-mode-changed
  autocmd!
  autocmd User skkeleton-mode-changed redrawstatus
augroup END

imap <C-j> <Plug>(skkeleton-toggle)
cmap <C-j> <Plug>(skkeleton-toggle)

" augroup skkeleton-coc
"   autocmd!
"   autocmd User skkeleton-enable-pre let b:coc_suggest_disable = v:true
"   autocmd User skkeleton-disable-pre let b:coc_suggest_disable = v:false
" augroup END
]]
