call plug#begin(g:data_path . '/plugged')
Plug 'machakann/vim-highlightedyank'
Plug 'markonm/traces.vim'
Plug 'Valloric/ListToggle'
Plug 'haya14busa/is.vim'
Plug 'thinca/vim-visualstar'

Plug 'liuchengxu/vim-which-key'
Plug 'rhysd/git-messenger.vim', { 'on': '<Plug>(git-messenger)' }
Plug 'simeji/winresizer'
Plug 'tyru/eskk.vim'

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

Plug 'rbgrouleff/bclose.vim'
  Plug 'francoiscabrol/ranger.vim',
    \ { 'on': [
    \   'RangerCurrentDirectory',
    \   'RangerCurrentFile',
    \   'RangerWorkingDirectory'
    \ ]}
  Plug 'iberianpig/tig-explorer.vim',
    \ { 'on': [
    \   'Tig',
    \   'TigOpenCurrentFile',
    \   'TigStatus'
    \ ]}
call plug#end()

