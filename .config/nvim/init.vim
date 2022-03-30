let g:config_path = stdpath('config')
let g:plugins_path = g:config_path . '/plugins/'
let g:data_path = stdpath('data')

let g:which_key_map =  {}

runtime! rc/autocmds.vim
runtime! rc/mappings.vim
runtime! rc/options.vim
runtime! rc/functions.vim

runtime! plugins/*.vim

lua <<EOF
require('init')
EOF

runtime! rc/highlights.vim

set secure
