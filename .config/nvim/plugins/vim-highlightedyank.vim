if !IsPlugged('vim-highlightedyank')
  finish
endif

highlight HighlightedyankRegion cterm=reverse gui=reverse

let g:highlightedyank_highlight_duration = 500
