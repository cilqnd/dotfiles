let g:config_path = stdpath('config')
let g:plugins_path = g:config_path . '/plugins/'
let g:rc_path = g:config_path . '/rc/'
let g:data_path = stdpath('data')

let g:which_key_map =  {}

runtime! rc/autocmds.vim
runtime! rc/mappings.vim
runtime! rc/options.vim
runtime! rc/functions.vim

runtime! plugins/*.vim

runtime! rc/highlights.vim

set secure
