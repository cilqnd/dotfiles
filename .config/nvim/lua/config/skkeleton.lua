local M = {}

function M.setup()
  vim.cmd[[
  call skkeleton#register_keymap('henkan', '<C-e>', 'cancel')
  call skkeleton#register_keymap('henkan', '<Tab>', 'henkanForward')
  call skkeleton#register_keymap('henkan', '<S-Tab>', 'henkanBackward')

  function! s:skkeleton_init() abort
    call skkeleton#config({
      \ 'acceptIllegalResult': v:false,
      \ 'completionRankFile': '~/.skkeleton-rank.json',
      \ 'eggLikeNewline': v:true,
      \ 'globalJisyo': '~/Dev/skk-dict/SKK-JISYO.FULL',
      \ 'immediatelyCancel': v:false,
      \ 'keepState': v:true,
      \ 'registerConvertResult': v:true,
      \ 'showCandidatesCount': 1,
      \ 'usePopup': v:true,
      \ 'userJisyo': '~/.skk-user-jisyo',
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

  augroup skkeleton-cmp
    autocmd!
    autocmd User skkeleton-enable-pre lua SetAutoCmp(false)
    autocmd User skkeleton-disable-pre lua SetAutoCmp(true)
  augroup END
  ]]
end

return M
