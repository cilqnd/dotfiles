local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- 間違ってても閉じないように
keymap('n', 'ZQ', '<Nop>', opts)
keymap('n', 'ZZ', '<Nop>', opts)

-- buffer 移動
keymap('n', '[b', '<CMD>bprevious<CR>', opts)
keymap('n', ']b', '<CMD>bnext<CR>', opts)

-- quickfix 移動
keymap('n', '[Q', '<CMD>cfirst<CR>', opts)
keymap('n', ']Q', '<CMD>clast<CR>', opts)
-- locationlist 移動
keymap('n', '[L', '<CMD>lfirst<CR>', opts)
keymap('n', ']L', '<CMD>llast<CR>', opts)

-- diagnostic
keymap('n', '<Leader>dq', vim.diagnostic.setqflist, opts)
keymap('n', '<Leader>dl', vim.diagnostic.setloclist, opts)
keymap('n', '<Leader>e', function() vim.diagnostic.open_float({ border = 'rounded', prefix = ' ', source = 'always' }) end, opts)
keymap('n', '[d', vim.diagnostic.goto_prev, opts)
keymap('n', ']d', vim.diagnostic.goto_next, opts)
-- lsp
keymap('n', '<Leader>f', function() vim.lsp.buf.format({ async = true }) end, opts)

-- tab 移動
keymap('n', '[t', '<CMD>tabprevious<CR>', opts)
keymap('n', ']t', '<CMD>tabnext<CR>', opts)
keymap('n', '<Leader>1', '1gt', opts)
keymap('n', '<Leader>2', '2gt', opts)
keymap('n', '<Leader>3', '3gt', opts)
keymap('n', '<Leader>4', '4gt', opts)
keymap('n', '<Leader>5', '5gt', opts)
keymap('n', '<Leader>6', '6gt', opts)
keymap('n', '<Leader>7', '7gt', opts)
keymap('n', '<Leader>8', '8gt', opts)
keymap('n', '<Leader>9', '9gt', opts)
keymap('n', '<Leader>0', '0gt', opts)

-- コメントトグル
-- keymap('n', 'gc', ':normal gcc<CR>', opts)
-- keymap('x', 'gc', ':normal gcc<CR>', opts)

-- netrw
-- keymap('n', '<Leader>ee', '<CMD>Explore<CR>', opts)
-- keymap('n', '<Leader>ev', '<CMD>Vexplore<CR>', opts)
-- keymap('n', '<Leader>es', '<CMD>Sexplore<CR>', opts)
-- keymap('n', '<Leader>el', '<CMD>Lexplore<CR>', opts)
-- keymap('n', '<Leader>et', '<CMD>Texplore<CR>', opts)

-- keymap('n', '<Leader>dd', '<CMD>Lexplore %:p:h<CR>', opts)
-- keymap('n', '<Leader>dc', '<CMD>Lexplore<CR>', opts)
-- keymap('n', '<Leader>ee', '<CMD>execute "Lexplore" fnameescape(expand("%:p:h"))<CR>', opts)
-- keymap('n', '<Leader>ee', '<CMD>Lexplore .<CR>', opts)
-- keymap('n', '<Leader>er', '<CMD>Lexplore<CR>', opts)
-- keymap('n', '<Leader>n', '<CMD>call ToggleNetrw()<CR>', opts)
keymap('n', '<Leader>dd', '<CMD>Explore<CR>', opts)
keymap('n', '<Leader>dr', '<CMD>Rexplore<CR>', opts)

vim.cmd[[
  " if &columns < 90
  "   " If the screen is small, occupy half
  "   let g:netrw_winsize = 50
  " else
  "   " else take 30%
  "   let g:netrw_winsize = 20
  " endif

  " let g:NetrwIsOpen=0
  " function! ToggleNetrw()
  "   if g:NetrwIsOpen
  "     let i = bufnr("$")
  "     while (i >= 1)
  "       if (getbufvar(i, "&filetype") == "netrw")
  "         silent exe "bwipeout " . i
  "       endif
  "       let i-=1
  "     endwhile
  "     let g:NetrwIsOpen=0
  "   else
  "     let g:NetrwIsOpen=1
  "     silent Vexplore
  "     " silent Explore
  "   endif
  " endfunction

  " let g:NetrwIsOpen=0
  " function! ToggleNetrw()
  "   if g:NetrwIsOpen
  "     silent Rexplore
  "     let g:NetrwIsOpen=0
  "   else
  "     silent Explore
  "     let g:NetrwIsOpen=1
  "   endif
  " endfunction

  function! NetrwMapping()
    nmap <buffer> H u
    nmap <buffer> h -^
    nmap <buffer> l <CR>
    nmap <buffer> . gh
    nmap <buffer> P <C-w>z

    " nmap <buffer> L <CR>:Lexplore<CR>
    " nmap <buffer> <Leader>ee :Lexplore<CR>
    nmap <buffer> <Leader>dd :Rexplore<CR>

    nmap <buffer> <TAB> mf
    nmap <buffer> <S-TAB> mF
    nmap <buffer> <Leader><TAB> mu

    nmap <buffer> ff %:w<CR>:Rexplore<CR>
    " nmap <buffer> ff %:w<CR>:buffer #<CR>
    nmap <buffer> fe R
    nmap <buffer> fc mc
    nmap <buffer> fC mtmc
    nmap <buffer> fx mm
    nmap <buffer> fX mtmm
    nmap <buffer> f; mx

    nmap <buffer> fl :echo join(netrw#Expose("netrwmarkfilelist"), "\n")<CR>
    nmap <buffer> fq :echo 'Target:' . netrw#Expose("netrwmftgt")<CR>
    nmap <buffer> fd mtfq

    nmap <buffer> bb mb
    nmap <buffer> bd mB
    nmap <buffer> bl gb

    nmap <buffer> FF :call NetrwRemoveRecursive()<CR>
  endfunction

  augroup netrw_mapping
    autocmd!
    autocmd filetype netrw call NetrwMapping()
  augroup END

  " augroup AutoDeleteNetrwHiddenBuffers
  "   autocmd!
  "   autocmd fileType netrw setlocal bufhidden=wipe
  " augroup end

  function! NetrwRemoveRecursive()
    if &filetype ==# 'netrw'
      cnoremap <buffer> <CR> rm -r<CR>
      normal mu
      normal mf
      
      try
        normal mx
      catch
        echo "Canceled"
      endtry

      cunmap <buffer> <CR>
    endif
  endfunction
]]

-- カレントバッファ以外閉じる
keymap('n', '<Leader>b', '<CMD>%bdelete | edit # | normal `"<CR>', opts)

-- visual mode でもリピートできるように
keymap('v', '.', ':normal.<CR>', opts)

vim.cmd[[
cnoremap <C-A> <Home>
cnoremap <C-F> <Right>
cnoremap <C-B> <Left>
" cnoremap <C-N> <Down>
" cnoremap <C-P> <Up>
" cnoremap <Esc>b <S-Left>
" cnoremap <Esc>f <S-Right>
]]
-- command line mode で emacs like keybinding
-- 何故か適用されなかった。
-- keymap('c', '<C-A>', '<Home>', opts)
-- keymap('c', '<C-B>', '<Left>', opts)
-- keymap('c', '<C-F>', '<Right>', opts)
-- keymap('c', '<C-E>', '<End>', opts)
-- keymap('c', '<C-N>', '<Down>', opts)
-- keymap('c', '<C-P>', '<Up>', opts)
-- keymap('c', '<Esc><C-B>', '<S-Left>', opts)
-- keymap('c', '<Esc><C-F>', '<S-Right>', opts)
