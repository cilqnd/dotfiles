call plug#begin(g:data_path . '/plugged')
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'iberianpig/ranger-explorer.vim'
Plug 'iberianpig/tig-explorer.vim'
Plug 'rbgrouleff/bclose.vim'

Plug 'mattn/vim-lsp-settings'
Plug 'prabirshrestha/async.vim'
Plug 'prabirshrestha/asyncomplete.vim'
" Plug 'prabirshrestha/asyncomplete-buffer.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'prabirshrestha/vim-lsp'

Plug 'sheerun/vim-polyglot'

Plug 'arcticicestudio/nord-vim'
Plug 'cocopon/iceberg.vim'
Plug 'tmux-plugins/vim-tmux'

Plug 'itchyny/lightline.vim'

Plug 'hrsh7th/vim-vsnip'
Plug 'hrsh7th/vim-vsnip-integ'

Plug 'kshenoy/vim-signature'

Plug 'airblade/vim-gitgutter'
Plug 'rhysd/git-messenger.vim'
Plug 'tpope/vim-fugitive'

Plug 'junegunn/vim-easy-align'
Plug 'markonm/traces.vim'
Plug 'terryma/vim-expand-region'
Plug 'thinca/vim-qfreplace'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-surround'

Plug 'anyakichi/vim-textobj-xbrackets'
Plug 'glts/vim-textobj-comment'
Plug 'kana/vim-textobj-entire'
Plug 'kana/vim-textobj-indent'
Plug 'kana/vim-textobj-jabraces'
Plug 'kana/vim-textobj-line'
Plug 'kana/vim-textobj-user'
Plug 'mattn/vim-textobj-url'
Plug 'osyo-manga/vim-textobj-blockwise'
Plug 'saihoooooooo/vim-textobj-space'
Plug 'sgur/vim-textobj-parameter'
Plug 'thinca/vim-textobj-between'

Plug 'easymotion/vim-easymotion'
Plug 'rhysd/clever-f.vim'
Plug 'simeji/winresizer'

Plug 'machakann/vim-highlightedyank'
Plug 'mileszs/ack.vim'
Plug 'thinca/vim-quickrun'
Plug 'thinca/vim-visualstar'
Plug 'bronson/vim-trailing-whitespace'
Plug 'liuchengxu/vim-which-key'
Plug 'tpope/vim-repeat'
Plug 'voldikss/fzf-floaterm'
Plug 'voldikss/vim-floaterm'
call plug#end()
