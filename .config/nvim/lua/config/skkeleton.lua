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
        \ 'globalDictionaries': ['~/Dev/dict/SKK-JISYO.L'],
        \ 'immediatelyCancel': v:false,
        \ 'immediatelyDictionaryRW': v:true,
        \ 'immediatelyOkuriConvert': v:true,
        \ 'keepState': v:true,
        \ 'keepMode': v:true,
        \ 'registerConvertResult': v:true,
        \ 'showCandidatesCount': 1,
        \ 'userDictionary': '~/.cache/.skk-user-jisyo',
        \ })
    endfunction

    " augroup skkeleton-cursor
    "   autocmd!
    "   autocmd User skkeleton-enable-pre highlight Cursor gui=NONE guibg=#80403f guifg=fg
    "   autocmd User skkeleton-disable-pre highlight Cursor gui=NONE guibg=#606060 guifg=fg
    " augroup END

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
