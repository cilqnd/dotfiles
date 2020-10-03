let g:config_path = stdpath('config')
let g:plugins_path = g:config_path . '/plugins/'
let g:rc_path = g:config_path . '/rc/'

let g:data_path = stdpath('data')

function! s:is_plugged(name)
  return exists('g:plugs') && has_key(g:plugs, a:name) && isdirectory(g:plugs[a:name].dir) ? 1 : 0
endfunction

execute 'source ' . g:plugins_path . 'vim-plug.vim'

if s:is_plugged('nord-vim')
  colorscheme nord
endif

let g:which_key_map =  {}

execute 'source ' . g:rc_path . 'autocmds.vim'
execute 'source ' . g:rc_path . 'mappings.vim'
execute 'source ' . g:rc_path . 'options.vim'
execute 'source ' . g:rc_path . 'functions.vim'

if s:is_plugged('ack.vim')
  execute 'source ' . g:plugins_path . 'ack.vim'
endif


if s:is_plugged('asyncomplete.vim')
  execute 'source ' . g:plugins_path . 'asyncomplete.vim'
endif

if s:is_plugged('asyncomplete-buffer.vim')
  execute 'source ' . g:plugins_path . 'asyncomplete-buffer.vim'
endif

if s:is_plugged('asyncomplete-emoji.vim')
  execute 'source ' . g:plugins_path . 'asyncomplete-emoji.vim'
endif

if s:is_plugged('asyncomplete-file.vim')
  execute 'source ' . g:plugins_path . 'asyncomplete-file.vim'
endif

if s:is_plugged('bclose.vim')
  execute 'source ' . g:plugins_path . 'bclose.vim'
endif

if s:is_plugged('clever-f.vim')
  execute 'source ' . g:plugins_path . 'clever-f.vim'
endif

if s:is_plugged('ctrlsf.vim')
  execute 'source ' . g:plugins_path . 'ctrlsf.vim'
endif

if s:is_plugged('fzf')
  execute 'source ' . g:plugins_path . 'fzf.vim'
endif

if s:is_plugged('git-messenger.vim')
  execute 'source ' . g:plugins_path . 'git-messenger.vim'
endif

if s:is_plugged('lightline.vim')
  execute 'source ' . g:plugins_path . 'lightline.vim'
endif

if s:is_plugged('ListToggle')
  execute 'source ' . g:plugins_path . 'ListToggle.vim'
endif

if s:is_plugged('ranger-explorer.vim')
  execute 'source ' . g:plugins_path . 'ranger-explorer.vim'
endif

if s:is_plugged('tig-explorer.vim')
  execute 'source ' . g:plugins_path . 'tig-explorer.vim'
endif

if s:is_plugged('tmux-complete.vim')
  execute 'source ' . g:plugins_path . 'tmux-complete.vim'
endif

if s:is_plugged('vim-easymotion')
  execute 'source ' . g:plugins_path . 'vim-easymotion.vim'
endif

if s:is_plugged('vim-easy-align')
  execute 'source ' . g:plugins_path . 'vim-easy-align.vim'
endif

if s:is_plugged('vim-floaterm')
  execute 'source ' . g:plugins_path . 'vim-floaterm.vim'
endif

if s:is_plugged('vim-fugitive')
  execute 'source ' . g:plugins_path . 'vim-fugitive.vim'
endif

if s:is_plugged('vim-gitgutter')
  execute 'source ' . g:plugins_path . 'vim-gitgutter.vim'
endif

if s:is_plugged('vim-hexokinase')
  execute 'source ' . g:plugins_path . 'vim-hexokinase.vim'
endif

if s:is_plugged('vim-highlightedyank')
  execute 'source ' . g:plugins_path . 'vim-highlightedyank.vim'
endif

if s:is_plugged('vim-lsp')
  execute 'source ' . g:plugins_path . 'vim-lsp.vim'
endif

if s:is_plugged('vim-quickrun')
  execute 'source ' . g:plugins_path . 'vim-quickrun.vim'
endif

if s:is_plugged('vim-signature')
  execute 'source ' . g:plugins_path . 'vim-signature.vim'
endif

if s:is_plugged('vim-trailing-whitespace')
  execute 'source ' . g:plugins_path . 'vim-trailing-whitespace.vim'
endif

if s:is_plugged('vim-vsnip')
  execute 'source ' . g:plugins_path . 'vim-vsnip.vim'
endif

if s:is_plugged('vim-which-key')
  execute 'source ' . g:plugins_path . 'vim-which-key.vim'
endif

if s:is_plugged('winresizer')
  execute 'source ' . g:plugins_path . 'winresizer.vim'
endif

execute 'source ' . g:rc_path . 'highlights.vim'

if s:is_plugged('vim-which-key')
  call which_key#register('<Space>', "g:which_key_map")
endif

set secure
