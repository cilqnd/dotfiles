if !IsPlugged('vim-easymotion')
  finish
endif

let g:EasyMotion_do_mapping = 0
let g:EasyMotion_enter_jump_first = 1
let g:EasyMotion_keys = ';HKLYUIOPNM,QWERTASDGZXCVBJF'
let g:EasyMotion_move_highlight = 0
let g:EasyMotion_smartcase = 1
let g:EasyMotion_space_jump_first = 1
let g:EasyMotion_startofline = 0
let g:EasyMotion_use_migemo = 1
let g:EasyMotion_use_smartsign_us = 1
let g:EasyMotion_use_upper = 1

highlight EasyMotionTarget ctermfg=1 guifg=#BF616A
highlight EasyMotionShade ctermfg=8 guifg=#4C566A
highlight EasyMotionTarget2First ctermfg=11 guifg=#D08770
highlight EasyMotionTarget2Second ctermfg=5 guifg=#B48EAD
highlight EasyMotionIncSearchDefault cterm=bold ctermfg=2 gui=bold guifg=#A3BE8C

map <Leader><Space>f <Plug>(easymotion-fl)
map <Leader><Space>t <Plug>(easymotion-tl)
map <Leader><Space>F <Plug>(easymotion-Fl)
map <Leader><Space>T <Plug>(easymotion-Tl)

map <Leader><Space>l <Plug>(easymotion-lineforward)
map <Leader><Space>j <Plug>(easymotion-j)
map <Leader><Space>k <Plug>(easymotion-k)
map <Leader><Space>h <Plug>(easymotion-linebackward)

nmap <Leader><Space>s <Plug>(easymotion-s2)
xmap <Leader><Space>s <Plug>(easymotion-s2)
omap <Leader><Space>s <Plug>(easymotion-s2)

nmap <Leader><Space>/ <Plug>(easymotion-sn)
xmap <Leader><Space>/ <Plug>(easymotion-sn)
omap <Leader><Space>/ <Plug>(easymotion-tn)

map <Leader><Space>n <Plug>(easymotion-next)
map <Leader><Space>N <Plug>(easymotion-prev)

let g:which_key_map[' '] = { 'name' : '+easymotion' }
