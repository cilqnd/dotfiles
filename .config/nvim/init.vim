let g:config_path = stdpath('config')
let g:plugins_path = g:config_path . '/plugins/'
let g:rc_path = g:config_path . '/rc/'

execute 'source ' . g:plugins_path . 'vim-plug.vim'

colorscheme iceberg

execute 'source ' . g:rc_path . 'functions.vim'
execute 'source ' . g:rc_path . 'mappings.vim'
execute 'source ' . g:rc_path . 'options.vim'

execute 'source ' . g:plugins_path . 'asyncomplete-buffer.vim'
execute 'source ' . g:plugins_path . 'blamer.vim'
execute 'source ' . g:plugins_path . 'fzf.vim'
execute 'source ' . g:plugins_path . 'lightline.vim'
execute 'source ' . g:plugins_path . 'ranger-explorer.vim'
execute 'source ' . g:plugins_path . 'textobj-wiw.vim'
execute 'source ' . g:plugins_path . 'tig-explorer.vim'
execute 'source ' . g:plugins_path . 'vim-better-whitespace.vim'
execute 'source ' . g:plugins_path . 'vim-easymotion.vim'
" execute 'source ' . g:plugins_path . 'vim-expand-region.vim'
execute 'source ' . g:plugins_path . 'vim-fugitive.vim'
execute 'source ' . g:plugins_path . 'vim-gitgutter.vim'
execute 'source ' . g:plugins_path . 'vim-lsp.vim'
execute 'source ' . g:plugins_path . 'vim-signature.vim'
execute 'source ' . g:plugins_path . 'vim-vsnip.vim'
execute 'source ' . g:plugins_path . 'winresizer.vim'

execute 'source ' . g:rc_path . 'highlights.vim'

set secure
