UsePlugin 'marks.nvim'

nnoremap <silent> <Leader>ml <C-u>:MarksQFListBuf<CR>
nnoremap <silent> <Leader>mL <C-u>:MarksQFListAll<CR>
nnoremap <silent> <Leader>bl <C-u>:BookmarksQFList 0<CR>
nnoremap <silent> <Leader>bL <C-u>:BookmarksQFListAll<CR>


let g:which_key_map.m = { 'name': '+marks' }
