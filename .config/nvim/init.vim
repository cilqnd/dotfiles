syntax enable
filetype plugin indent on
set nocompatible
colorscheme desert

let $VIM_CONF = $XDG_CONFIG_HOME . '/nvim/rc'

" Source vim files {{{
source $VIM_CONF/options.vim
source $VIM_CONF/mappings.vim
source $VIM_CONF/commands.vim
source $VIM_CONF/highlight.vim
source $VIM_CONF/plugins.vim
source $VIM_CONF/functions.vim

source $VIM_CONF/vim-plug.vim
source $VIM_CONF/vim-lsp.vim
source $VIM_CONF/vim-vsnip.vim
source $VIM_CONF/vim-obsession.vim
" }}}

set secure

" vim: foldmethod=marker
