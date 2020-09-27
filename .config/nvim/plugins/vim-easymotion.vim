" let g:EasyMotion_disable_two_key_combo = 1
let g:EasyMotion_do_mapping = 0
" let g:EasyMotion_do_shade = 1
let g:EasyMotion_enter_jump_first = 1
" let g:EasyMotion_inc_highlight = 0
let g:EasyMotion_keys = ';HKLYUIOPNM,QWERTASDGZXCVBJF'
let g:EasyMotion_move_highlight = 0
let g:EasyMotion_prompt = '{n} >>> '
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

noremap [easymotion] <Nop>
map <Leader><Leader> [easymotion]

map [easymotion]f <Plug>(easymotion-fl)
map [easymotion]t <Plug>(easymotion-tl)
map [easymotion]F <Plug>(easymotion-Fl)
map [easymotion]T <Plug>(easymotion-Tl)

map [easymotion]l <Plug>(easymotion-lineforward)
map [easymotion]j <Plug>(easymotion-j)
map [easymotion]k <Plug>(easymotion-k)
map [easymotion]h <Plug>(easymotion-linebackward)

nmap [easymotion]s <Plug>(easymotion-s2)
xmap [easymotion]s <Plug>(easymotion-s2)
omap [easymotion]s <Plug>(easymotion-s2)

nmap [easymotion]/ <Plug>(easymotion-sn)
xmap [easymotion]/ <Plug>(easymotion-sn)
omap [easymotion]/ <Plug>(easymotion-tn)

map [easymotion]n <Plug>(easymotion-next)
map [easymotion]N <Plug>(easymotion-prev)
