let g:config_path = stdpath('config')
let g:plugins_path = g:config_path . '/plugins/'
let g:data_path = stdpath('data')

let g:which_key_map =  {}

" runtime! rc/mappings.vim
" runtime! rc/options.vim
" runtime! rc/functions.vim

lua << EOF
require('config')
require('plugins').setup()
EOF

runtime! plugins/*.vim

set secure
