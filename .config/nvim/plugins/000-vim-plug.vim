call plug#begin(g:data_path . '/plugged')
" must?
Plug 'Valloric/ListToggle'
" must? moved
" Plug 'airblade/vim-gitgutter'

" Plug 'arcticicestudio/nord-vim'
" must? moved
" Plug 'shaunsingh/nord.nvim'

" must?
Plug 'bronson/vim-trailing-whitespace', { 'on': 'FixWhitespace' }
" must?
Plug 'christoomey/vim-tmux-navigator',
  \ { 'on': [
  \   'TmuxNavigateLeft',
  \   'TmuxNavigateDown',
  \   'TmuxNavigateUp',
  \   'TmuxNavigateRight',
  \   'TmuxNavigatePrevious',
  \ ]}
" Plug 'dyng/ctrlsf.vim',
"   \ { 'on': [
"   \   '<Plug>CtrlSFPrompt',
"   \   '<Plug>CtrlSFCwordExec',
"   \   '<Plug>CtrlSFPwordExec',
"   \   '<Plug>CtrlSFVwordExec',
"   \   'CtrlSFToggle'
"   \ ] }
" Plug 'easymotion/vim-easymotion',
"   \ { 'on': [
"   \   '<Plug>(easymotion-fl)',
"   \   '<Plug>(easymotion-tl)',
"   \   '<Plug>(easymotion-Fl)',
"   \   '<Plug>(easymotion-Tl)',
"   \   '<Plug>(easymotion-lineforward)',
"   \   '<Plug>(easymotion-j)',
"   \   '<Plug>(easymotion-k)',
"   \   '<Plug>(easymotion-linebackward)',
"   \   '<Plug>(easymotion-s2)',
"   \   '<Plug>(easymotion-s2)',
"   \   '<Plug>(easymotion-s2)',
"   \   '<Plug>(easymotion-sn)',
"   \   '<Plug>(easymotion-sn)',
"   \   '<Plug>(easymotion-tn)',
"   \   '<Plug>(easymotion-next)',
"   \   '<Plug>(easymotion-prev)',
"   \ ]}
" must?
" Plug 'itchyny/lightline.vim'
  " Plug 'tsuyoshicho/lightline-lsp'

" Plug 'junegunn/vim-easy-align', { 'on': '<Plug>(EasyAlign)' }
" Plug 'kshenoy/vim-signature'
" must?
Plug 'liuchengxu/vim-which-key'
Plug 'machakann/vim-highlightedyank'
Plug 'markonm/traces.vim'
" Plug 'mbbill/undotree',
"   \ { 'on': [
"   \   'UndotreeToggle',
"   \   'UndotreeFocus'
"   \ ]}
" Plug 'mileszs/ack.vim', { 'on': 'Ack' }
" Plug 'neoclide/coc.nvim', { 'branch': 'release' }
" Plug 'unblevable/quick-scope'
" must?
Plug 'rhysd/git-messenger.vim', { 'on': '<Plug>(git-messenger)' }
" must?
" Plug 'rrethy/vim-hexokinase', { 'do': 'make hexokinase' }
" must?
" Plug 'ryanoasis/vim-devicons'
" Plug 'sheerun/vim-polyglot'
" must?
Plug 'simeji/winresizer'

" Plug 'terryma/vim-expand-region'
" Plug 'thinca/vim-qfreplace'
" Plug 'thinca/vim-quickrun', { 'on': 'QuickRun' }
Plug 'thinca/vim-visualstar'
" must?
Plug 'tmux-plugins/vim-tmux'
Plug 'tommcdo/vim-exchange'
" must?
" Plug 'tpope/vim-commentary'
" Plug 'tpope/vim-fugitive'
" Plug 'tpope/vim-repeat'
" must?
" Plug 'tpope/vim-surround'

" must?
Plug 'tyru/eskk.vim'
Plug 'haya14busa/is.vim'

" Plug 'hrsh7th/vim-vsnip'
"   Plug 'hrsh7th/vim-vsnip-integ'

Plug 'junegunn/fzf.vim',
  Plug 'junegunn/fzf'

" Plug 'kana/vim-textobj-user'
"   Plug 'glts/vim-textobj-comment'
"   Plug 'kana/vim-textobj-entire'
"   Plug 'kana/vim-textobj-indent'
"   Plug 'kana/vim-textobj-line'
"   Plug 'mattn/vim-textobj-url'
"   Plug 'saihoooooooo/vim-textobj-space'
"   Plug 'sgur/vim-textobj-parameter'
"   Plug 'thinca/vim-textobj-between'

" Plug 'lambdalisue/fern.vim'
"   Plug 'lambdalisue/fern-git-status.vim'
"   Plug 'lambdalisue/fern-renderer-nerdfont.vim'
"   Plug 'lambdalisue/nerdfont.vim'

 " Plug 'prabirshrestha/asyncomplete.vim'
 "   Plug 'kitagry/asyncomplete-tabnine.vim', { 'do': './install.sh' }
 "   Plug 'prabirshrestha/async.vim'
 "   " Plug 'prabirshrestha/asyncomplete-buffer.vim'
 "   " Plug 'prabirshrestha/asyncomplete-emoji.vim'
 "   " Plug 'prabirshrestha/asyncomplete-file.vim'
 "   Plug 'prabirshrestha/asyncomplete-lsp.vim'
 "   Plug 'prabirshrestha/asyncomplete-tscompletejob.vim'
 "     Plug 'runoshun/tscompletejob'
 "   Plug 'wellle/tmux-complete.vim'

 " Plug 'prabirshrestha/vim-lsp'
 "   Plug 'mattn/vim-lsp-settings'
 "  Plug 'tsuyoshicho/vim-efm-langserver-settings'

Plug 'rbgrouleff/bclose.vim'
  " must or https://github.com/kevinhwang91/rnvimr
  Plug 'francoiscabrol/ranger.vim',
    \ { 'on': [
    \   'RangerCurrentDirectory',
    \   'RangerCurrentFile',
    \   'RangerWorkingDirectory'
    \ ]}
  " must
  Plug 'iberianpig/tig-explorer.vim',
    \ { 'on': [
    \   'Tig',
    \   'TigOpenCurrentFile',
    \   'TigStatus'
    \ ]}

" moved
" Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
" Plug 'romgrk/nvim-treesitter-context'
" Plug 'nvim-treesitter/nvim-treesitter-textobjects'
" Plug 'ulwlu/elly.vim'
" Plug 'voldikss/vim-floaterm', { 'on': 'FloatermNew' }
"   Plug 'voldikss/fzf-floaterm'
"
" moved
" Plug 'lewis6991/spellsitter.nvim'
" moved
" Plug 'xiyaowong/nvim-transparent'
" moved Plug 'chentau/marks.nvim'

" Plug 'nvim-lua/plenary.nvim'
" Plug 'sindrets/diffview.nvim'
" Plug 'kyazdani42/nvim-web-devicons'
" Plug 'norcalli/nvim-colorizer.lua'
" Plug 'mfussenegger/nvim-ts-hint-textobject'
"
" Plug 'petertriho/nvim-scrollbar'
" Plug 'karb94/neoscroll.nvim'
call plug#end()

