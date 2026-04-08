-- NOTE: キー指定での遅延読み込みで対応できるように、lazy が認識できるように事前に設定しておく必要がある。
vim.g.mapleader = ' '

require('config.lazy')
require('color')
