call plug#begin(g:data_path . '/plugged')
Plug 'machakann/vim-highlightedyank'
Plug 'markonm/traces.vim'
Plug 'haya14busa/is.vim'
Plug 'thinca/vim-visualstar'

Plug 'liuchengxu/vim-which-key'
Plug 'rhysd/git-messenger.vim', { 'on': '<Plug>(git-messenger)' }
Plug 'simeji/winresizer'

Plug 'christoomey/vim-tmux-navigator',
  \ { 'on': [
  \   'TmuxNavigateLeft',
  \   'TmuxNavigateDown',
  \   'TmuxNavigateUp',
  \   'TmuxNavigateRight',
  \   'TmuxNavigatePrevious',
  \ ]}

Plug 'tmux-plugins/vim-tmux'

Plug 'junegunn/fzf.vim',
  Plug 'junegunn/fzf'
call plug#end()
