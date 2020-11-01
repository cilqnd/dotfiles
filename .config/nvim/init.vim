let g:config_path = stdpath('config')
let g:plugins_path = g:config_path . '/plugins/'
let g:rc_path = g:config_path . '/rc/'
let g:data_path = stdpath('data')

function! IsPlugged(name)
  return exists('g:plugs') && has_key(g:plugs, a:name) && isdirectory(g:plugs[a:name].dir) ? 1 : 0
endfunction

execute 'source ' . g:plugins_path . 'vim-plug.vim'

if IsPlugged('nord-vim')
  colorscheme nord
endif

if IsPlugged('vim-which-key')
  let g:which_key_map =  {}
endif

execute 'source ' . g:rc_path . 'autocmds.vim'
execute 'source ' . g:rc_path . 'mappings.vim'
execute 'source ' . g:rc_path . 'options.vim'
execute 'source ' . g:rc_path . 'functions.vim'

execute 'source ' . g:plugins_path . 'ack.vim'
execute 'source ' . g:plugins_path . 'asyncomplete.vim'
execute 'source ' . g:plugins_path . 'asyncomplete-buffer.vim'
execute 'source ' . g:plugins_path . 'asyncomplete-emoji.vim'
execute 'source ' . g:plugins_path . 'asyncomplete-file.vim'
execute 'source ' . g:plugins_path . 'asyncomplete-skk.vim'
execute 'source ' . g:plugins_path . 'asyncomplete-tabnine.vim'
execute 'source ' . g:plugins_path . 'bclose.vim'
execute 'source ' . g:plugins_path . 'clever-f.vim'
execute 'source ' . g:plugins_path . 'ctrlsf.vim'
execute 'source ' . g:plugins_path . 'eskk.vim'
execute 'source ' . g:plugins_path . 'fzf.vim'
execute 'source ' . g:plugins_path . 'git-messenger.vim'
execute 'source ' . g:plugins_path . 'lightline.vim'
execute 'source ' . g:plugins_path . 'ListToggle.vim'
execute 'source ' . g:plugins_path . 'minimap.vim'
execute 'source ' . g:plugins_path . 'nerdtree.vim'
execute 'source ' . g:plugins_path . 'ranger-explorer.vim'
execute 'source ' . g:plugins_path . 'scrollbar.vim'
execute 'source ' . g:plugins_path . 'tig-explorer.vim'
execute 'source ' . g:plugins_path . 'tmux-complete.vim'
execute 'source ' . g:plugins_path . 'undotree.vim'
execute 'source ' . g:plugins_path . 'vim-easymotion.vim'
execute 'source ' . g:plugins_path . 'vim-easy-align.vim'
execute 'source ' . g:plugins_path . 'vim-floaterm.vim'
execute 'source ' . g:plugins_path . 'vim-fugitive.vim'
execute 'source ' . g:plugins_path . 'vim-gitgutter.vim'
execute 'source ' . g:plugins_path . 'vim-hexokinase.vim'
execute 'source ' . g:plugins_path . 'vim-highlightedyank.vim'
execute 'source ' . g:plugins_path . 'vim-lsp.vim'
execute 'source ' . g:plugins_path . 'vim-lsp-settings.vim'
execute 'source ' . g:plugins_path . 'vim-quickrun.vim'
execute 'source ' . g:plugins_path . 'vim-signature.vim'
execute 'source ' . g:plugins_path . 'vim-trailing-whitespace.vim'
execute 'source ' . g:plugins_path . 'vim-vsnip.vim'
execute 'source ' . g:plugins_path . 'vim-which-key.vim'
execute 'source ' . g:plugins_path . 'winresizer.vim'
execute 'source ' . g:plugins_path . 'vim-tmux-navigator.vim'

execute 'source ' . g:rc_path . 'highlights.vim'

set secure
