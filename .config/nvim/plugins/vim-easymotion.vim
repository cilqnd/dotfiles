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

highlight EasyMotionTarget ctermbg=NONE ctermfg=green
highlight EasyMotionShade  ctermbg=NONE ctermfg=blue
highlight EasyMotionTarget2First ctermbg=NONE ctermfg=red
highlight EasyMotionTarget2Second ctermbg=NONE ctermfg=lightred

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
