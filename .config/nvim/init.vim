let g:config_path = stdpath('config')
let g:plugins_path = g:config_path . '/plugins/'
let g:rc_path = g:config_path . '/rc/'
let g:data_path = stdpath('data')

let g:which_key_map =  {}

function! IsPlugged(name)
  return exists('g:plugs') && has_key(g:plugs, a:name) && isdirectory(g:plugs[a:name].dir) ? 1 : 0
endfunction

runtime! rc/autocmds.vim
runtime! rc/mappings.vim
runtime! rc/options.vim
runtime! rc/functions.vim

runtime! plugins/*.vim

runtime! rc/highlights.vim

set secure
