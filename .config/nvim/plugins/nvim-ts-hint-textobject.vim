UsePlugin 'nvim-ts-hint-textobject'

nnoremap <silent> <Leader>h :lua require('tsht').nodes()<CR>
omap     <silent> <Leader>h :<C-U>lua require('tsht').nodes()<CR>
vnoremap <silent> <Leader>h :lua require('tsht').nodes()<CR>
