local darker_black = '#2a2f3a'
local black = '#2a2f3a'
local black2 = '#3B4252'
local red = '#BF616A'
local pink = '#B48EAD'
local green = '#A3BE8C'
local yellow = '#EBCB8B'
local white = '#D8DEE9'

-- custom
vim.cmd('autocmd ColorScheme * highlight Reverse gui=reverse guifg=NONE guibg=NONE')

-- default
vim.cmd('autocmd ColorScheme * highlight link Cursor Reverse')
-- vim.cmd('autocmd ColorScheme * highlight link IncSearch Reverse)
vim.cmd('autocmd ColorScheme * highlight NormalFloat guifg=' .. white .. ' guibg=' .. darker_black)

-- telescope
vim.cmd('autocmd ColorScheme * highlight TelescopeNormal guibg=' .. darker_black)
vim.cmd('autocmd ColorScheme * highlight TelescopeSelection guibg=' .. black2)

vim.cmd('autocmd ColorScheme * highlight TelescopePromptNormal guifg=' .. white .. ' guibg=' .. black2)
vim.cmd('autocmd ColorScheme * highlight TelescopePromptPrefix guifg=' .. red .. ' guibg=' .. black2)
vim.cmd('autocmd ColorScheme * highlight TelescopePromptCounter guifg=' .. white)

vim.cmd('autocmd ColorScheme * highlight TelescopeBorder guifg=' .. darker_black .. ' guibg=' .. darker_black)
vim.cmd('autocmd ColorScheme * highlight TelescopePromptBorder guifg=' .. black2 .. ' guibg=' .. black2)
vim.cmd('autocmd ColorScheme * highlight TelescopeResultsBorder guifg=' .. darker_black .. ' guibg=' .. darker_black)
vim.cmd('autocmd ColorScheme * highlight TelescopePreviewBorder guifg=' .. darker_black .. ' guibg=' .. darker_black)

vim.cmd('autocmd ColorScheme * highlight TelescopePreviewTitle guifg=' .. black .. ' guibg=' .. green)
vim.cmd('autocmd ColorScheme * highlight TelescopePromptTitle guifg='  .. black .. ' guibg=' .. red)
vim.cmd('autocmd ColorScheme * highlight TelescopeResultsTitle guifg=' .. darker_black .. ' guibg=' .. darker_black)
vim.cmd('autocmd ColorScheme * highlight TelescopeMatching gui=bold,italic guifg=' .. pink)

-- nvim-bqf
vim.cmd('autocmd ColorScheme * highlight link BqfPreviewFloat NormalFloat')
vim.cmd('autocmd ColorScheme * highlight link BqfPreviewBorder NormalFloat')

-- bufferline
vim.cmd('autocmd ColorScheme * highlight BufferLineSeparator guifg=' .. black .. ' guibg=' .. black)
vim.cmd('autocmd ColorScheme * highlight BufferLineSeparatorVisible guifg=' .. black .. ' guibg=' .. black)
vim.cmd('autocmd ColorScheme * highlight BufferLineSeparatorSelected guifg=' .. black .. ' guibg=' .. black)

-- quick-scope
vim.cmd('autocmd ColorScheme * highlight QuickScopePrimary gui=bold,italic guifg=' .. red)
vim.cmd('autocmd ColorScheme * highlight QuickScopeSecondary gui=bold,italic,underline guifg=' .. yellow)

-- harpoon
vim.cmd('autocmd ColorScheme * highlight link HarpoonWindow NormalFloat')
vim.cmd('autocmd ColorScheme * highlight link HarpoonBorder NormalFloat')

-- whichkey
-- vim.cmd('autocmd ColorScheme * highlight link WhichKeyFloat NormalFloat')
vim.cmd('autocmd ColorScheme * highlight WhichKeyFloat guibg=' .. darker_black)

-- marks
vim.cmd('autocmd ColorScheme * highlight link MarkSignNumHL Identifier')

-- yanky
vim.cmd('autocmd ColorScheme * highlight link YankyPut Reverse')
vim.cmd('autocmd ColorScheme * highlight link YankyYanked Reverse')
