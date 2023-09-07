local M = {}

function M.setup()
  vim.cmd[[
    imap <C-j> <Plug>(skkeleton-toggle)
    cmap <C-j> <Plug>(skkeleton-toggle)

    function! s:skkeleton_init() abort
      call skkeleton#config({
        \ 'acceptIllegalResult': v:false,
        \ 'completionRankFile': '~/.cache/.skkeleton-rank.json',
        \ 'eggLikeNewline': v:true,
        \ 'globalJisyo': '~/Dev/dict/SKK-JISYO.L',
        \ 'immediatelyCancel': v:false,
        \ 'keepState': v:true,
        \ 'registerConvertResult': v:true,
        \ 'showCandidatesCount': 1,
        \ 'usePopup': v:true,
        \ 'userJisyo': '~/.cache/.skk-user-jisyo',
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
  ]]
end

return M
