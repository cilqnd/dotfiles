let $plugins_path = stdpath('config') . '/plugins'
let $rc_path = stdpath('config') . '/rc'

source $plugins_path/vim-plug.vim

colorscheme iceberg

source $rc_path/functions.vim
source $rc_path/mappings.vim
source $rc_path/options.vim

source $plugins_path/asyncomplete-buffer.vim
source $plugins_path/fzf.vim
source $plugins_path/lightline.vim
source $plugins_path/ranger-explorer.vim
source $plugins_path/tig-explorer.vim
source $plugins_path/vim-fugitive.vim
source $plugins_path/vim-gitgutter.vim
source $plugins_path/vim-lsp.vim
"source $plugins_path/vim-showmarks.vim
source $plugins_path/vim-vsnip.vim

source $rc_path/highlights.vim

set secure
