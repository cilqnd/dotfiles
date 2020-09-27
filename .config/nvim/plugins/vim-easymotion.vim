" let g:EasyMotion_disable_two_key_combo = 1
let g:EasyMotion_do_mapping = 0
" let g:EasyMotion_do_shade = 1
let g:EasyMotion_enter_jump_first = 1
" let g:EasyMotion_inc_highlight = 0
let g:EasyMotion_keys = ';HKLYUIOPNM,QWERTASDGZXCVBJF'
let g:EasyMotion_move_highlight = 0
" let g:EasyMotion_prompt = '{n} >>> '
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

map <LocalLeader>f <Plug>(easymotion-fl)
map <LocalLeader>t <Plug>(easymotion-tl)
map <LocalLeader>F <Plug>(easymotion-Fl)
map <LocalLeader>T <Plug>(easymotion-Tl)

map <LocalLeader>l <Plug>(easymotion-lineforward)
map <LocalLeader>j <Plug>(easymotion-j)
map <LocalLeader>k <Plug>(easymotion-k)
map <LocalLeader>h <Plug>(easymotion-linebackward)

nmap <LocalLeader>s <Plug>(easymotion-s2)
xmap <LocalLeader>s <Plug>(easymotion-s2)
omap <LocalLeader>s <Plug>(easymotion-s2)

nmap <LocalLeader>/ <Plug>(easymotion-sn)
xmap <LocalLeader>/ <Plug>(easymotion-sn)
omap <LocalLeader>/ <Plug>(easymotion-tn)

map <LocalLeader>n <Plug>(easymotion-next)
map <LocalLeader>N <Plug>(easymotion-prev)
