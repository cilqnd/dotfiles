call plug#begin(g:data_path . '/plugged')
Plug 'Valloric/ListToggle'
Plug 'airblade/vim-gitgutter'
Plug 'arcticicestudio/nord-vim'
Plug 'bronson/vim-trailing-whitespace'
Plug 'christoomey/vim-tmux-navigator'
Plug 'dyng/ctrlsf.vim'
Plug 'easymotion/vim-easymotion'
Plug 'itchyny/lightline.vim'
Plug 'junegunn/vim-easy-align'
Plug 'kshenoy/vim-signature'
Plug 'liuchengxu/vim-which-key'
Plug 'machakann/vim-highlightedyank'
Plug 'markonm/traces.vim'
Plug 'mbbill/undotree'
Plug 'mileszs/ack.vim'
Plug 'rhysd/clever-f.vim'
Plug 'rhysd/git-messenger.vim'
Plug 'rrethy/vim-hexokinase', { 'do': 'make hexokinase' }
Plug 'ryanoasis/vim-devicons'
Plug 'sheerun/vim-polyglot'
Plug 'simeji/winresizer'
Plug 'terryma/vim-expand-region'
Plug 'thinca/vim-qfreplace'
Plug 'thinca/vim-quickrun'
Plug 'thinca/vim-visualstar'
Plug 'tmux-plugins/vim-tmux'
Plug 'tommcdo/vim-exchange'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-surround'
Plug 'tyru/eskk.vim'

Plug 'hrsh7th/vim-vsnip' |
  Plug 'hrsh7th/vim-vsnip-integ'

Plug 'junegunn/fzf.vim' |
  Plug 'junegunn/fzf'

Plug 'kana/vim-textobj-user'
  Plug 'anyakichi/vim-textobj-xbrackets'
  Plug 'glts/vim-textobj-comment'
  Plug 'kana/vim-textobj-entire'
  Plug 'kana/vim-textobj-indent'
  Plug 'kana/vim-textobj-jabraces'
  Plug 'kana/vim-textobj-line'
  Plug 'mattn/vim-textobj-url'
  Plug 'saihoooooooo/vim-textobj-space'
  Plug 'sgur/vim-textobj-parameter'
  Plug 'thinca/vim-textobj-between'

Plug 'lambdalisue/fern.vim' |
  Plug 'lambdalisue/fern-git-status.vim'
  Plug 'lambdalisue/fern-renderer-nerdfont.vim'
  Plug 'lambdalisue/nerdfont.vim'

Plug 'prabirshrestha/asyncomplete.vim' |
  Plug 'kitagry/asyncomplete-tabnine.vim', { 'do': './install.sh' }
  Plug 'prabirshrestha/async.vim'
  Plug 'prabirshrestha/asyncomplete-buffer.vim'
  Plug 'prabirshrestha/asyncomplete-emoji.vim'
  Plug 'prabirshrestha/asyncomplete-file.vim'
  Plug 'prabirshrestha/asyncomplete-lsp.vim'
  Plug 'wellle/tmux-complete.vim'

Plug 'prabirshrestha/vim-lsp' |
  Plug 'mattn/vim-lsp-settings'

Plug 'rbgrouleff/bclose.vim' |
  Plug 'francoiscabrol/ranger.vim'
  Plug 'iberianpig/tig-explorer.vim'

Plug 'voldikss/vim-floaterm' |
  Plug 'voldikss/fzf-floaterm'
call plug#end()
