vim.g.mapleader = ' '
vim.g.maplocalleader = ','

local keymap = vim.api.nvim_set_keymap

keymap('n', '<C-L>', ':nohlsearch<CR><C-L>', { noremap = true, silent = true })

keymap('n', 'Q', '@q', { noremap = true })

keymap('n', 'ZQ', '<Nop>', { noremap = true })
keymap('n', 'ZZ', '<Nop>', { noremap = true })

keymap('n', [[<C-\><C-r>]], '<CMD>RnvimrToggle<CR>', { noremap = true })

keymap('n', [[<C-\><C-g>]], '<CMD>TigToggle<CR>', { noremap = true })

keymap('n', '<C-W>h', '<CMD>lua require("tmux").move_left()<CR>', { noremap = true })
keymap('n', '<C-W>j', '<CMD>lua require("tmux").move_bottom()<CR>', { noremap = true })
keymap('n', '<C-W>k', '<CMD>lua require("tmux").move_top()<CR>', { noremap = true })
keymap('n', '<C-W>l', '<CMD>lua require("tmux").move_right()<CR>', { noremap = true })

keymap('t', '<C-W>h', '<CMD>lua require("tmux").move_left()<CR>', { noremap = true })
keymap('t', '<C-W>j', '<CMD>lua require("tmux").move_bottom()<CR>', { noremap = true })
keymap('t', '<C-W>k', '<CMD>lua require("tmux").move_top()<CR>', { noremap = true })
keymap('t', '<C-W>l', '<CMD>lua require("tmux").move_right()<CR>', { noremap = true })

keymap('n', '<M-w>h', '<CMD>lua require("tmux").resize_left()<CR>', { noremap = true })
keymap('n', '<M-w>j', '<CMD>lua require("tmux").resize_bottom()<CR>', { noremap = true })
keymap('n', '<M-w>k', '<CMD>lua require("tmux").resize_top()<CR>', { noremap = true })
keymap('n', '<M-w>l', '<CMD>lua require("tmux").resize_right()<CR>', { noremap = true })

keymap('t', '<M-w>h', '<CMD>lua require("tmux").resize_left()<CR>', { noremap = true })
keymap('t', '<M-w>j', '<CMD>lua require("tmux").resize_bottom()<CR>', { noremap = true })
keymap('t', '<M-w>k', '<CMD>lua require("tmux").resize_top()<CR>', { noremap = true })
keymap('t', '<M-w>l', '<CMD>lua require("tmux").resize_right()<CR>', { noremap = true })

keymap('n', '*', [[<Plug>(asterisk-z*):<C-U>lua require('hlslens').start()<CR>]], {})
keymap('n', '#', [[<Plug>(asterisk-z#):<C-U>lua require('hlslens').start()<CR>]], {})
keymap('n', 'g*', [[<Plug>(asterisk-gz*):<C-U>lua require('hlslens').start()<CR>]], {})
keymap('n', 'g#', [[<Plug>(asterisk-gz#):<C-U>lua require('hlslens').start()<CR>]], {})

keymap('x', '*', [[<Plug>(asterisk-z*):<C-U>lua require('hlslens').start()<CR>]], {})
keymap('x', '#', [[<Plug>(asterisk-z#):<C-U>lua require('hlslens').start()<CR>]], {})
keymap('x', 'g*', [[<Plug>(asterisk-gz*):<C-U>lua require('hlslens').start()<CR>]], {})
keymap('x', 'g#', [[<Plug>(asterisk-gz#):<C-U>lua require('hlslens').start()<CR>]], {})

-- keymap('x', 'iu', ':lua require("treesitter-unit").select()<CR>', { noremap = true })
-- keymap('x', 'au', ':lua require("treesitter-unit").select(true)<CR>', { noremap = true })

keymap('x', 'ih', ':<C-U>lua require("gitsigns").select_hunk()<CR>', { noremap = true })

keymap('c', '<C-J>', [[<Plug>(skkeleton-toggle)]], {})
keymap('c', 'j', [[getcmdline()[getcmdpos()-2] ==# 'j' ? '<BS><C-c>' : 'j']], { noremap = true, expr = true })

keymap('c', '<C-A>', '<Home>', { noremap = true })
keymap('c', '<C-E>', '<End>', { noremap = true })
keymap('c', '<C-F>', '<Right>', { noremap = true })
keymap('c', '<C-B>', '<Left>', { noremap = true })
keymap('c', '<C-D>', '<Del>', { noremap = true })

-- keymap('o', 'iu', ':<C-U>lua require("treesitter-unit").select()<CR>', { noremap = true })
-- keymap('o', 'au', ':<C-U>lua require("treesitter-unit").select(true)<CR>', { noremap = true })

keymap('o', 'ih', ':<C-U>lua require("gitsigns").select_hunk()<CR>', { noremap = true })

keymap('i', '<C-J>', [[<Plug>(skkeleton-toggle)]], {})

keymap('t', '<ESC>', [[<C-\><C-n>]], { noremap = true })
keymap('t', [[<C-\><C-r>]], [[<C-\><C-n><CMD>RnvimrToggle<CR>]], { noremap = true })
keymap('t', [[<C-\><C-s>]], [[<C-\><C-n><CMD>RnvimrResize<CR>]], { noremap = true })

keymap('t', '<M-g>', '<CMD>TigToggle<CR>', { noremap = true })
keymap('t', [[<C-\><C-g>]], '<CMD>TigToggle<CR>', { noremap = true })

keymap('n', 'p', [[<Plug>(YankyPutAfter)]], {})
keymap('n', 'P', [[<Plug>(YankyPutBefore)]], {})
keymap('x', 'p', [[<Plug>(YankyPutAfter)]], {})
keymap('x', 'P', [[<Plug>(YankyPutBefore])]], {})
keymap('n', 'gp', [[<Plug>(YankyGPutAfter)]], {})
keymap('n', 'gP', [[<Plug>(YankyGPutBefore)]], {})
keymap('x', 'gp', [[<Plug>(YankyGPutAfter)]], {})
keymap('x', 'gP', [[<Plug>(YankyGPutBefore)]], {})
keymap('n', '<C-N>', [[<Plug>(YankyCycleForward)]], {})
keymap('n', '<C-P>', [[<Plug>(YankyCycleBackward)]], {})
keymap('n', 'y', [[<Plug>(YankyYank)]], {})
keymap('x', 'y', [[<Plug>(YankyYank)]], {})

-- keymap('n', 'm', '<CMD>lua require("marks").set()<CR>', { noremap = true })
-- keymap('n', 'm;', '<CMD>lua require("marks").toggle()<CR>', { noremap = true })
-- keymap('n', 'dm', '<CMD>lua require("marks").delete_line()<CR>', { noremap = true })
-- keymap('n', 'dm<Space>', '<CMD>lua require("marks").delete_buf()<CR>', { noremap = true })
