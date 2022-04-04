-- vim.g.nord_borders = true
vim.g.nord_borders = false
vim.g.nord_contrast = false
vim.g.nord_cursorline_transparent = false
vim.g.nord_disable_background = false
vim.g.nord_enable_sidebar_background = false
vim.g.nord_italic = false

local nord = require('nord')
nord.set()

vim.cmd[[colorscheme nord]]
