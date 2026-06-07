local opt = vim.opt

vim.g.mapleader = " "

-- 色設定
opt.termguicolors = true

-- カーソル設定（ターミナルモードでも bar にする）
opt.guicursor:append("i:ver25-blinkon500-blinkoff500")
opt.guicursor:append("t:ver25-blinkon500-blinkoff500")

-- タブ設定
opt.expandtab = true
opt.shiftwidth = 2
opt.softtabstop = 0
opt.tabstop = 2

-- インデント設定
opt.autoindent = true
opt.cindent = true
opt.smartindent = true

-- 同じファイルを別で開いている時に自動で読み込まないように
opt.autoread = false
-- クリップボードを OS と共有できるように
opt.clipboard = "unnamedplus"
-- 保存しないで閉じる時に確認するように
opt.confirm = true
-- undo できるように
opt.undofile = true

-- ルーラー設定
opt.number = true
opt.numberwidth = 1
opt.signcolumn = "yes:1"

opt.splitbelow = true
opt.splitright = true

-- 検索設定
opt.ignorecase = true
opt.smartcase = true

opt.autochdir = false

-- grep のコマンド設定
if vim.fn.executable("rg") == 1 then
	opt.grepprg = "rg --vimgrep --ignore-case"
	opt.grepformat = "%f:%l:%c:%m"
end

-- バインドのtimeout設定
opt.timeoutlen = 300

-- statusline 非表示
-- opt.laststatus = 0
-- opt.showmode = false
-- opt.ruler = false
-- cmdline 非表示
-- opt.cmdheight = 0
-- opt.showcmd = false
-- タブ非表示
-- opt.showtabline = 0
