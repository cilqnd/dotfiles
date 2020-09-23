let data_path = stdpath('data')

" let autoload_plug_path = data_path . '/site/autoload/plug.vim'

" if !filereadable(autoload_plug_path)
"   silent execute '!curl -fL --create-dirs -o ' . autoload_plug_path .
"     \ ' https://raw.github.com/junegunn/vim-plug/master/plug.vim'
"   autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
" endif

" unlet autoload_plug_path

call plug#begin(data_path . '/plugged')
" essential plugins
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'iberianpig/ranger-explorer.vim'
Plug 'iberianpig/tig-explorer.vim'
Plug 'rbgrouleff/bclose.vim'

" lsp
Plug 'mattn/vim-lsp-settings'
Plug 'prabirshrestha/async.vim'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-buffer.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'prabirshrestha/vim-lsp'

" syntax highlight
Plug 'sheerun/vim-polyglot'

" colorscheme
Plug 'arcticicestudio/nord-vim'
Plug 'cocopon/iceberg.vim'
Plug 'tmux-plugins/vim-tmux'

" status and tabline
Plug 'itchyny/lightline.vim'

" snippet
Plug 'hrsh7th/vim-vsnip'
Plug 'hrsh7th/vim-vsnip-integ'

" mark
Plug 'kshenoy/vim-signature'

" git
Plug 'airblade/vim-gitgutter'
Plug 'rhysd/git-messenger.vim'
Plug 'tpope/vim-fugitive'

" edit
" Plug 'jiangmiao/auto-pairs'
Plug 'junegunn/vim-easy-align'
Plug 'markonm/traces.vim'
Plug 'terryma/vim-expand-region'
Plug 'thinca/vim-qfreplace'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-surround'

" vim-textobj
Plug 'anyakichi/vim-textobj-xbrackets'
Plug 'glts/vim-textobj-comment'
Plug 'kana/vim-textobj-entire'
Plug 'kana/vim-textobj-indent'
Plug 'kana/vim-textobj-jabraces'
Plug 'kana/vim-textobj-line'
" Plug 'kana/vim-textobj-underscore'
Plug 'kana/vim-textobj-user'
Plug 'mattn/vim-textobj-url'
Plug 'osyo-manga/vim-textobj-blockwise'
" Plug 'rhysd/vim-textobj-wiw'
Plug 'saihoooooooo/vim-textobj-space'
Plug 'sgur/vim-textobj-parameter'
Plug 'thinca/vim-textobj-between'

" move
Plug 'easymotion/vim-easymotion'
Plug 'simeji/winresizer'

" others
Plug 'machakann/vim-highlightedyank'
Plug 'mileszs/ack.vim'
Plug 'thinca/vim-quickrun'
Plug 'thinca/vim-visualstar'
Plug 'bronson/vim-trailing-whitespace'
Plug 'tpope/vim-repeat'
Plug 'voldikss/fzf-floaterm'
Plug 'voldikss/vim-floaterm'
call plug#end()
