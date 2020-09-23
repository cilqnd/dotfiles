let g:EasyMotion_do_mapping = 0

let g:EasyMotion_enter_jump_first = 1
let g:EasyMotion_keys = ';HKLYUIOPNM,QWERTASDGZXCVBJF'
let g:EasyMotion_smartcase = 1
let g:EasyMotion_space_jump_first = 1
let g:EasyMotion_startofline = 0
let g:EasyMotion_use_smartsign_us = 1
let g:EasyMotion_use_upper = 1

map f <Plug>(easymotion-fl)
map t <Plug>(easymotion-tl)
map F <Plug>(easymotion-Fl)
map T <Plug>(easymotion-Tl)

map <LocalLeader>j <Plug>(easymotion-j)
map <LocalLeader>k <Plug>(easymotion-k)

nmap <LocalLeader> <Plug>(easymotion-s2)
xmap <LocalLeader> <Plug>(easymotion-s2)
omap <LocalLeader> <Plug>(easymotion-s2)

nmap g/ <Plug>(easymotion-sn)
xmap g/ <Plug>(easymotion-sn)
omap g/ <Plug>(easymotion-tn)
