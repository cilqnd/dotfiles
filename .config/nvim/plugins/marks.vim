UsePlugin 'marks.nvim'

nnoremap <silent> <Leader>ml <C-u>:MarksListBuf<CR>
nnoremap <silent> <Leader>mL <C-u>:MarksListAll<CR>
" nnoremap <silent> <Leader>ml <C-u>:MarksListGlobal<CR>
nnoremap <silent> <Leader>bl <C-u>:BookmarksList 0<CR>
nnoremap <silent> <Leader>bL <C-u>:BookmarksListAll<CR>


let g:which_key_map.m = { 'name': '+marks' }
