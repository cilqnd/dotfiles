local opt = vim.opt

-- 色設定
opt.termguicolors = true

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
opt.clipboard:append('unnamed')
-- 保存しないで閉じる時に確認するように
opt.confirm = true
-- undo できるように
opt.undofile = true

-- ルーラー設定
opt.number = true
opt.numberwidth = 1
opt.signcolumn = 'yes:1'

opt.splitbelow = true
opt.splitright = true

-- 検索設定
opt.ignorecase = true
opt.smartcase = true

opt.autochdir = false

-- カーソル設定
-- opt.guicursor = 'i:block'

-- diagnostic 設定
vim.diagnostic.config({
    virtual_text = true,
    float = { border = 'rounded', prefix = ' ', source = 'always' }
})

-- lsp のホバースタイル
vim.lsp.handlers['textDocument/hover'] = vim.lsp.with(vim.lsp.handlers.hover, { border = 'rounded' })
vim.lsp.handlers['textDocument/signatureHelp'] = vim.lsp.with(vim.lsp.handlers.signature_help, { border = 'rounded' })

-- grep のコマンド設定
if vim.fn.executable('rg') == 1 then
  opt.grepprg = 'rg --vimgrep --ignore-case'
  opt.grepformat = '%f:%l:%c:%m'
end

-- netrw
vim.api.nvim_exec([[
  " let g:netrw_winsize = 20
  " let g:netrw_browse_split = 4
  " let g:netrw_preview = 1
  " let g:netrw_alto = 0
  " let g:netrw_altv = 0

  " let g:netrw_liststyle= 1
  let g:netrw_fastbrowse = 0
  let g:netrw_sort_options = 'i'
  let g:netrw_sizestyle = 'H'
  let g:netrw_banner = 1
  let g:netrw_keepdir = 0
  let g:netrw_list_hide = '\(^\|\s\s\)\zs\.\S\+'
  let g:netrw_timefmt = '%Y/%m/%d(%a) %H:%M:%S'
  " let g:netrw_sort_by= 'time'
  " let g:netrw_sort_by= 'exten'
  " let g:netrw_sort_direction= 'reverse'
  let g:netrw_localcopycmd = 'cp'
  let g:netrw_localcopycmdopt = ' -R'
  let g:netrw_localcopydircmd = 'cp'
  let g:netrw_localcopydircmdopt = ' -R'
  " let g:netrw_localmovecmd= 'mv'
  " let b:netrw_islocal = 0
]], false)
