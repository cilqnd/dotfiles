UsePlugin 'marks.nvim'

lua <<EOF
require'marks'.setup {
  -- whether to map keybinds or not. default true
  default_mappings = true,
  -- which builtin marks to show. default {}
  -- builtin_marks = { ".", "<", ">", "^" },
  -- whether movements cycle back to the beginning/end of buffer. default true
  cyclic = true,
  -- whether the shada file is updated after modifying uppercase marks. default false
  force_write_shada = false,
  -- how often (in ms) to redraw signs/recompute mark positions. 
  -- higher values will have better performance but may cause visual lag, 
  -- while lower values may cause performance penalties. default 150.
  refresh_interval = 250,
  -- sign priorities for each type of mark - builtin marks, uppercase marks, lowercase
  -- marks, and bookmarks.
  -- can be either a table with all/none of the keys, or a single number, in which case
  -- the priority applies to all marks.
  -- default 10.
  sign_priority = { lower=10, upper=15, builtin=8, bookmark=20 },
  -- disables mark tracking for specific filetypes. default {}
  excluded_filetypes = {},
  -- marks.nvim allows you to configure up to 10 bookmark groups, each with its own
  -- sign/virttext. Bookmarks can be used to group together positions and quickly move
  -- across multiple buffers. default sign is '!@#$%^&*()' (from 0 to 9), and
  -- default virt_text is "".
  bookmark_0 = {
    sign = "",
    virt_text = "  "
  },
  bookmark_1 = {
    sign = "",
    virt_text = "  "
  },
  bookmark_2 = {
    sign = "",
    virt_text = "  "
  },
  bookmark_3 = {
    sign = "",
    virt_text = "  "
  },
  bookmark_4 = {
    sign = "",
    virt_text = "  "
  },
  bookmark_5 = {
    sign = "",
    virt_text = "  "
  },
  bookmark_6 = {
    sign = "",
    virt_text = "  "
  },
  bookmark_7 = {
    sign = "",
    virt_text = "  "
  },
  bookmark_8 = {
    sign = "",
    virt_text = "  "
  },
  bookmark_9 = {
    sign = "",
    virt_text = "  "
  },
  mappings = {}
}
EOF

nnoremap <silent> <Leader>mm <C-u>:MarksQFListBuf<CR>
nnoremap <silent> <Leader>ma <C-u>:MarksQFListAll<CR>
nnoremap <silent> <Leader>mg <C-u>:MarksQFListGlobal<CR>
nnoremap <silent> <Leader>mb <C-u>:BookmarksQFList 0<CR>
nnoremap <silent> <Leader>mB <C-u>:BookmarksQFListAll<CR>


let g:which_key_map.m = { 'name': '+marks' }
